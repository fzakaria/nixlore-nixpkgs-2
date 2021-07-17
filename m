From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: convert phases that contain ":" to dont* = true
Date: Sat, 17 Jul 2021 23:03:35 +0000
Message-ID: <130500.c881971540@nixpkgs.nixlore.dev>
In-Reply-To: <130500@nixpkgs.nixlore.dev>
References: <130500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130500#issuecomment-881971540
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130500` at 5cee46fe run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  17 packages marked as broken and skipped:

- gnuradio3_7Packages.ais
- gnuradio3_7Packages.gsm
- gnuradio3_7Packages.limesdr
- gnuradio3_7Packages.osmosdr
- openems
- python38Packages.fipy
- python38Packages.foundationdb51
- python38Packages.foundationdb52
- python38Packages.foundationdb60
- python38Packages.python-csxcad
- python38Packages.python-openems
- python39Packages.fipy
- python39Packages.foundationdb51
- python39Packages.foundationdb52
- python39Packages.foundationdb60
- python39Packages.python-csxcad
- python39Packages.python-openems

  12 packages failed to build:

- ori <https://gist.github.com/54172f18e5a92ee27c1dc49ace1c0650>
- python38Packages.aplpy <https://gist.github.com/1751b128d62b124fd01a023bd22b3c6d>
- python38Packages.asdf <https://gist.github.com/b5bab8d11f306abbb9c748cec758c579>
- python38Packages.pyregion <https://gist.github.com/c888bd37a5f224536c66868d3dd6a952>
- python38Packages.pytest-astropy <https://gist.github.com/1c2927ded87bceb530035e21771173ab>
- python38Packages.reproject <https://gist.github.com/6c27242986b286bdcd87cec5cb2feaed>
- python39Packages.aplpy <https://gist.github.com/3a60e98eb9a37eeebed79ea828f65617>
- python39Packages.asdf <https://gist.github.com/38af350c2c4f811b13e358b79650393f>
- python39Packages.pyregion <https://gist.github.com/82be49a2da7ba46fcd41fb67a49cf494>
- python39Packages.pytest-astropy <https://gist.github.com/08b2a95daa256d7b9b277af26e673358>
- python39Packages.reproject <https://gist.github.com/ab6799ddc9100f44c3ad442dcf8ac4a5>
- python39Packages.sunpy <https://gist.github.com/714b5e86e8c15f0d20876041f268938c>

  23 packages skipped due to time constraints:

- csound-qt
- cubicsdr
- ensemble-chorus
- fldigi
- flrig
- gama
- giac-with-xcas
- giada
- gnss-sdr
- gqrx
- ...

  61 packages built successfully:

- afterstep
- alsa-tools
- apostrophe
- crowbar
- csound
- dictdDBs.deu2eng
- dictdDBs.eng2deu
- dictdDBs.eng2fra
- dictdDBs.eng2nld
- dictdDBs.eng2rus
- dictdDBs.fra2eng
- dictdDBs.mueller_eng2rus_pkg
- dictdDBs.nld2eng
- dillo
- eureka-editor
- exrdisplay
- faust2csound
- fllog
- flmsg
- flpsed
- fltk (fltk13)
- fltk14
- flwrap
- gede
- gnuradio3_8Packages.ais
- gnuradio3_8Packages.limesdr
- gnuradio3_8Packages.osmosdr
- jwm-settings-manager
- kakounePlugins.kakoune-state-save
- kakounePlugins.quickscope-kak
- libpressureaudio
- limesuite
- liquidwar
- macse
- manim
- mup
- ne
- now-cli
- nuweb
- paulstretch
- posterazor
- postgresqlPackages.pgjwt (postgresql11Packages.pgjwt)
- python38Packages.soapysdr-with-plugins
- python39Packages.soapysdr-with-plugins
- rakarrack
- rtl_433
- seaview
- soapysdr-with-plugins
- solfege
- texlive.combined.scheme-full
- texlive.combined.scheme-medium
- thinkingRock
- tigervnc
- uefitool (uefitoolPackages.new-engine)
- uefitoolPackages.old-engine
- urh
- virtualgl
- virtualglLib
- wooting-udev-rules
- xautoclick
- zsh-autoenv

  13 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/os-specific/linux/wooting-udev-rules/default.nix:12:3:
```
   |
12 |   installPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/applications/misc/thinking-rock/default.nix:19:3:
```
   |
19 |   buildPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/misc/zsh-autoenv/default.nix:16:3:
```
   |
16 |   installPhase = ''
   |   ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/dict/dictd-db.nix:25:6:
```
   |
25 |      meta = {
   |      ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/misc/zsh-autoenv/default.nix:29:3:
```
   |
29 |   meta = with lib; {
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/sql/postgresql/ext/pgjwt.nix:15:3:
```
   |
15 |   installPhase = ''
   |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/pytest-astropy/default.nix:44:0:
```
   |
44 |     description = "Meta-package containing dependencies for testing";
   | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/dict/dictd-db.nix:25:6:
```
   |
25 |      meta = {
   |      ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/tools/misc/zsh-autoenv/default.nix:29:3:
```
   |
29 |   meta = with lib; {
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/web/now-cli/default.nix:19:3:
```
   |
19 |   installPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/misc/apulse/pressureaudio.nix:13:3:
```
   |
13 |   installPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/dict/dictd-db.nix:19:6:
```
   |
19 |      installPhase = ''
   |      ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/misc/thinking-rock/default.nix:35:3:
```
   |
35 |   meta = with lib; {
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 130500` at 5cee46fe run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- gnuradio3_7Packages.ais
- gnuradio3_7Packages.gsm
- gnuradio3_7Packages.limesdr
- gnuradio3_7Packages.osmosdr

  12 packages failed to build:

- ori <https://gist.github.com/999ef3d52c25c23a3600606b5bbc2dbf>
- python38Packages.aplpy <https://gist.github.com/52a3b392c27e632c093c1311b91deb23>
- python38Packages.asdf <https://gist.github.com/bd1b7a30d5516f0a2da5eeea355bea1b>
- python38Packages.pyregion <https://gist.github.com/446fd912561e2a25f17fa7104e326cd3>
- python38Packages.pytest-astropy <https://gist.github.com/58b153dc0920cd4ce005a15eb19342b6>
- python38Packages.reproject <https://gist.github.com/1eef9a0d7d29e9420b7a7707914ebf6d>
- python39Packages.aplpy <https://gist.github.com/948cbf41339becbbc83c37709b773006>
- python39Packages.asdf <https://gist.github.com/584ac8f2b2cabd03844d61db707fbecf>
- python39Packages.pyregion <https://gist.github.com/99beb714bc438ffda305433d620e18e9>
- python39Packages.pytest-astropy <https://gist.github.com/b9165380d62060ba231a5bf4ca2db7c3>
- python39Packages.reproject <https://gist.github.com/175325234e413dab5dfdaaab3d31c601>
- python39Packages.sunpy <https://gist.github.com/f602752b612e115d645d805ec7c37fde>

  131 packages skipped due to time constraints:

- afterstep
- alsa-tools
- apostrophe
- bumblebee
- crowbar
- csound-qt
- cubicsdr
- dillo
- ensemble-chorus
- eureka-editor
- ...

  68 packages built successfully:

- apache-flex-sdk
- csound
- dictdDBs.deu2eng
- dictdDBs.eng2deu
- dictdDBs.eng2fra
- dictdDBs.eng2nld
- dictdDBs.eng2rus
- dictdDBs.fra2eng
- dictdDBs.mueller_eng2rus_pkg
- dictdDBs.nld2eng
- exrdisplay
- faust2csound
- flpsed
- fltk (fltk13)
- flwrap
- foundationdb60
- gede
- gnuradio3_8Packages.limesdr
- gnuradio3_8Packages.osmosdr
- kakounePlugins.active-window-kak
- kakounePlugins.auto-pairs-kak
- kakounePlugins.case-kak
- kakounePlugins.connect-kak
- kakounePlugins.fzf-kak
- kakounePlugins.kakboard
- kakounePlugins.kakoune-buffer-switcher
- kakounePlugins.kakoune-buffers
- kakounePlugins.kakoune-easymotion
- kakounePlugins.kakoune-extra-filetypes
- kakounePlugins.kakoune-rainbow
- kakounePlugins.kakoune-registers
- kakounePlugins.kakoune-state-save
- kakounePlugins.kakoune-vertical-selection
- kakounePlugins.openscad-kak
- kakounePlugins.pandoc-kak
- kakounePlugins.powerline-kak
- kakounePlugins.prelude-kak
- kakounePlugins.quickscope-kak
- kakounePlugins.replace-mode-kak
- kakounePlugins.sleuth-kak
- kakounePlugins.tabs-kak
- libpressureaudio
- limesuite
- macse
- ne
- new-session-manager
- now-cli
- nuweb
- paulstretch
- posterazor
- postgresqlPackages.pgjwt (postgresql11Packages.pgjwt)
- python38Packages.foundationdb60
- python39Packages.foundationdb60
- seaview
- soapysdr-with-plugins
- solfege
- sweep-visualizer
- texlive.combined.scheme-medium
- thinkingRock
- uefitool (uefitoolPackages.new-engine)
- uefitoolPackages.old-engine
- vdrPlugins.text2skin
- virtualglLib
- wootility
- wooting-udev-rules
- xautoclick
- zettlr
- zsh-autoenv

  24 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/system/uefitool/common.nix:28:3:
```
   |
28 |   installPhase = ''
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/dict/dictd-db.nix:25:6:
```
   |
25 |      meta = {
   |      ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

util-linux is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/backup/ori/default.nix:12:3:
```
   |
12 |   buildInputs = [
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/misc/thinking-rock/default.nix:35:3:
```
   |
35 |   meta = with lib; {
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/misc/zsh-autoenv/default.nix:29:3:
```
   |
29 |   meta = with lib; {
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/misc/sweep-visualizer/default.nix:26:5:
```
   |
26 |     installPhase = ''
   |     ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

pkg-config is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/backup/ori/default.nix:12:3:
```
   |
12 |   buildInputs = [
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/misc/zsh-autoenv/default.nix:16:3:
```
   |
16 |   installPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/dict/dictd-db.nix:19:6:
```
   |
19 |      installPhase = ''
   |      ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/tools/misc/zsh-autoenv/default.nix:29:3:
```
   |
29 |   meta = with lib; {
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/misc/gede/default.nix:22:3:
```
   |
22 |   installPhase = ''
   |   ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/dict/dictd-db.nix:25:6:
```
   |
25 |      meta = {
   |      ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/os-specific/linux/wooting-udev-rules/default.nix:12:3:
```
   |
12 |   installPhase = ''
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/backup/ori/default.nix:22:3:
```
   |
22 |   meta = with lib; {
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/tools/system/uefitool/common.nix:24:3:
```
   |
24 |   buildPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/applications/misc/thinking-rock/default.nix:19:3:
```
   |
19 |   buildPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/science/biology/macse/default.nix:28:5:
```
   |
28 |     license = licenses.gpl2;
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/video/vdr/plugins.nix:235:7:
```
    |
235 |       license = licenses.gpl2;
    |       ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/tools/backup/ori/default.nix:16:3:
```
   |
16 |   buildPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/compilers/apache-flex-sdk/default.nix:31:3:
```
   |
31 |   installPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/misc/apulse/pressureaudio.nix:13:3:
```
   |
13 |   installPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/web/now-cli/default.nix:19:3:
```
   |
19 |   installPhase = ''
   |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/pytest-astropy/default.nix:44:0:
```
   |
44 |     description = "Meta-package containing dependencies for testing";
   | ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/sql/postgresql/ext/pgjwt.nix:15:3:
```
   |
15 |   installPhase = ''
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
