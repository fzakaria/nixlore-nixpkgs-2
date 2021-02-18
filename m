From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] sage: disable intermittent test and fix threejs breakage
Date: Thu, 18 Feb 2021 14:55:18 +0000
Message-ID: <113603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113603
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR contains two changes:

1) Following the suggestion in https://github.com/NixOS/nixpkgs/pull/107663#issuecomment-755433414, I have disabled a test which occasionally causes a segfault. The segfault happens upstream too, see https://trac.sagemath.org/ticket/30945.

2) Starting with Three.js r125, the minified file does not contain the string `REVISION="125"` directly (it contains `n="125",...,REVISION=n`), breaking Sage's fragile way of obtaining revision data. I did not import a patch from upstream because Sage has since migrated to [its own fork of Three.js](https://github.com/sagemath/threejs-sage) in https://trac.sagemath.org/ticket/30915.

Sage migrated to a Three.js fork because they needed to add some extra exports, see https://trac.sagemath.org/ticket/30620 or the fork's README. This probably means that Sage 9.2 already has some incompatibilities with upstream Three.js >= r121, which does not export `OrbitControls`, `Line2`, `LineGeometry`, `LineMaterial`, `LineSegments2` and `LineSegmentsGeometry` (the `examples` folder does not end up in the final `three.js`/`three.min.js` files now). Three.js r121 is in nixpkgs since September (c1834f41029950b41e2e87ad3abb2819deaaee83), so I think unbreaking Sage first makes sense. (Edit: Looking at the relevant Three.js PRs, I see that this was deprecated in r124, not r121. Sorry for the inaccuracy.)

In the future, we have to decide if we want to use Sage's fork or if we want to patch upstream to include the extra exports. I prefer the second option to be honest. It should be easy, but I won't have time to do it until next week. If we do decide to use Sage's fork instead, perhaps we should wait for https://github.com/sagemath/threejs-sage/pull/1 which will upload the library to PyPI.

cc @omasanori @timokau

---
GitHub: https://github.com/NixOS/nixpkgs/pull/113603
base-commit: c3493714c798b020d07258edd1b4dc732a3345ac
