From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mbrola: init at 3.3
Date: Thu, 18 Feb 2021 12:03:27 +0000
Message-ID: <93401.c781295774@nixpkgs.nixlore.dev>
In-Reply-To: <93401@nixpkgs.nixlore.dev>
References: <93401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93401#issuecomment-781295774
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 93401` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build and already failed to build on hydra master:

- navit: log was empty

  3 packages failed to build and are new build failures:

- chromium: log was empty
- puppeteer-cli: log was empty
- ungoogled-chromium: log was empty

13 packages built:

- dasher
- direwolf
- espeak (espeak-ng)
- orca (gnome3.orca)
- google-chrome
- google-chrome-beta
- google-chrome-dev
- mbrola
- pantheon.elementary-session-settings
- python37Packages.phonemizer
- python38Packages.phonemizer
- python39Packages.phonemizer
- speechd

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

dasher:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/accessibility/dasher/default.nix:50:5:
```
   |
50 |     license = lib.licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

direwolf:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/radio/direwolf/default.nix:44:5:
```
   |
44 |     license = licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
perl is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/radio/direwolf/default.nix:19:3:
```
   |
19 |   buildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/radio/direwolf/default.nix:24:5:
```
   |
24 |     ./udev-fix.patch
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md
Unused argument: `glibc`.
Near pkgs/applications/radio/direwolf/default.nix:1:57:
```
  |
1 | { lib, stdenv, fetchFromGitHub, cmake, alsaLib, espeak, glibc, gpsd
  |                                                         ^
```
google-chrome-beta:

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/networking/browsers/google-chrome/default.nix:94:3:
```
   |
94 |   installPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md

google-chrome-dev:

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/networking/browsers/google-chrome/default.nix:94:3:
```
   |
94 |   installPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md

google-chrome:

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/networking/browsers/google-chrome/default.nix:94:3:
```
   |
94 |   installPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md

mbrola:

Unused argument: `autoconf`.
Near pkgs/applications/audio/mbrola/default.nix:1:33:
```
  |
1 | { stdenv, lib, fetchFromGitHub, autoconf, automake, which, libtool, pkg-config }:
  |                                 ^
```
Unused argument: `automake`.
Near pkgs/applications/audio/mbrola/default.nix:1:43:
```
  |
1 | { stdenv, lib, fetchFromGitHub, autoconf, automake, which, libtool, pkg-config }:
  |                                           ^
```
Unused argument: `which`.
Near pkgs/applications/audio/mbrola/default.nix:1:53:
```
  |
1 | { stdenv, lib, fetchFromGitHub, autoconf, automake, which, libtool, pkg-config }:
  |                                                     ^
```
Unused argument: `libtool`.
Near pkgs/applications/audio/mbrola/default.nix:1:60:
```
  |
1 | { stdenv, lib, fetchFromGitHub, autoconf, automake, which, libtool, pkg-config }:
  |                                                            ^
```
Unused argument: `pkg-config`.
Near pkgs/applications/audio/mbrola/default.nix:1:69:
```
  |
1 | { stdenv, lib, fetchFromGitHub, autoconf, automake, which, libtool, pkg-config }:
  |                                                                     ^
```
navit:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/misc/navit/default.nix:86:5:
```
   |
86 |     license = licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/misc/navit/default.nix:87:5:
```
   |
87 |     maintainers = [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
error: no-flags-spaces
`cmakeFlags` cannot contain spaces, please use `cmakeFlagsArray` in Bash.

Near pkgs/applications/misc/navit/default.nix:43:3:
```
   |
43 |   cmakeFlags = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-spaces.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/misc/navit/default.nix:36:15:
```
   |
36 |   patches = [ ./CMakeLists.txt.patch ];
   |               ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md

orca:

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/misc/orca/default.nix:48:5:
```
   |
48 |     (substituteAll {
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md

pantheon.elementary-session-settings:

`lgpl3` is a deprecated license, check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/desktops/pantheon/desktop/elementary-session-settings/default.nix:159:5:
```
    |
159 |     license = licenses.lgpl3;
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
Unused argument: `substituteAll`.
Near pkgs/desktops/pantheon/desktop/elementary-session-settings/default.nix:4:3:
```
  |
4 | , substituteAll
  |   ^
```
Unused argument: `at-spi2-core`.
Near pkgs/desktops/pantheon/desktop/elementary-session-settings/default.nix:14:3:
```
   |
14 | , at-spi2-core
   |   ^
```
puppeteer-cli:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix:359:7:
```
    |
359 |       meta = {
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
rsync is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix:292:7:
```
    |
292 |       buildInputs = [ yarn nodejs rsync ] ++ extraBuildInputs;
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
yarn is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix:292:7:
```
    |
292 |       buildInputs = [ yarn nodejs rsync ] ++ extraBuildInputs;
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
Unused argument: `version`.
Near pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix:67:5:
```
   |
67 |     version,
   |     ^
```
python37Packages.phonemizer:

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/phonemizer/default.nix:36:5:
```
   |
36 |     ./remove-intertwined-festival-test.patch
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md
Unused argument: `python3Packages`.
Near pkgs/development/python-modules/phonemizer/default.nix:5:3:
```
  |
5 | , python3Packages
  |   ^
```
Unused argument: `pkgs`.
Near pkgs/development/python-modules/phonemizer/default.nix:6:3:
```
  |
6 | , pkgs
  |   ^
```
Unused argument: `pytestrunner`.
Near pkgs/development/python-modules/phonemizer/default.nix:12:3:
```
   |
12 | , pytestrunner
   |   ^
```
python38Packages.phonemizer:

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/phonemizer/default.nix:36:5:
```
   |
36 |     ./remove-intertwined-festival-test.patch
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md
Unused argument: `python3Packages`.
Near pkgs/development/python-modules/phonemizer/default.nix:5:3:
```
  |
5 | , python3Packages
  |   ^
```
Unused argument: `pkgs`.
Near pkgs/development/python-modules/phonemizer/default.nix:6:3:
```
  |
6 | , pkgs
  |   ^
```
Unused argument: `pytestrunner`.
Near pkgs/development/python-modules/phonemizer/default.nix:12:3:
```
   |
12 | , pytestrunner
   |   ^
```
python39Packages.phonemizer:

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/phonemizer/default.nix:36:5:
```
   |
36 |     ./remove-intertwined-festival-test.patch
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md
Unused argument: `python3Packages`.
Near pkgs/development/python-modules/phonemizer/default.nix:5:3:
```
  |
5 | , python3Packages
  |   ^
```
Unused argument: `pkgs`.
Near pkgs/development/python-modules/phonemizer/default.nix:6:3:
```
  |
6 | , pkgs
  |   ^
```
Unused argument: `pytestrunner`.
Near pkgs/development/python-modules/phonemizer/default.nix:12:3:
```
   |
12 | , pytestrunner
   |   ^
```
speechd:

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/libraries/speechd/default.nix:50:5:
```
   |
50 |     (substituteAll {
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md
