import 'package:flutter_test/flutter_test.dart';
import 'package:oyun_dort_resim_bir_kelime/oyun_dort_resim_bir_kelime.dart';
import 'package:studio_core/core/level_plan.dart';

void main() {
  test('33 dilde ad ve anlatım', () {
    expect(dortResimConfig.title.length, 33);
    expect(dortResimConfig.tagline.length, 33);
    for (final s in dortResimConfig.tutorial) {
      expect(s.text.length, 33);
    }
    expect(dortResimConfig.gameId, dortResimId);
    expect(dortResimRules.gameId, dortResimId);
    expect(dortResimRules.levelCount, 100000);
  });

  test('bölümler kurulur ve doğrulanır', timeout: const Timeout(Duration(minutes: 10)), () {
    final planner = LevelPlanner(gameId: dortResimId, optionalMechanics: dortResimRules.optionalMechanics);
    for (final l in ['tr', 'en', 'ar', 'ja', 'zh']) {
      dortResimRules.lang = l;
      for (final lv in [1, 77, 1500, 33333, 99999]) {
        expect(dortResimRules.build(planner.spec(lv)).validation.ok, isTrue, reason: '$l bölüm $lv');
      }
    }
  });
}
