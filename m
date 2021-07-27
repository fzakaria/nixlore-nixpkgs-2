From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tools/{X11/video/virtualization} replace name with pname&version
Date: Tue, 27 Jul 2021 21:53:15 +0000
Message-ID: <131688.c887859247@nixpkgs.nixlore.dev>
In-Reply-To: <131688@nixpkgs.nixlore.dev>
References: <131688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131688#issuecomment-887859247
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 131688` at b8c370fe run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages marked as broken and skipped:

- dvd-slideshow
- easyeffects
- gtkd
- odpdown
- pulseeffects-legacy
- termplay
- tilix

  1 package failed to build:

- ue4 <https://gist.github.com/d5b356b0bcb6cad104d46c02be1b6caf>

  283 packages skipped due to time constraints:

- adapta-gtk-theme
- alfis
- almanah
- apostrophe
- aravis
- astroid
- audio-recorder
- balsa
- baresip
- bookworm
- ...

  32 packages built successfully:

- aws
- brasero
- brasero-original
- dvgrab
- farstream
- gmrender-resurrect
- gnome.gnome-sound-recorder
- gscrabble
- gst_all_1.gst-plugins-bad
- gst_all_1.gst-rtsp-server
- imwheel
- kaidan
- keynav
- lollypop
- mailnag
- mjpegtools
- mjpegtoolsFull
- pithos
- qt-video-wlr
- qutebrowser
- qxmpp
- recapp
- swfmill
- vncrec
- x2vnc
- x2x
- xbrightness
- xcalib
- xchainkeys
- xdg-user-dirs
- xkbset
- xmagnify

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 131688` at b8c370fe run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- dvd-slideshow
- odpdown
- termplay

  1 package failed to build:

- ue4 <https://gist.github.com/23d16af0133d6f0a337339d86e713ef1>

  340 packages skipped due to time constraints:

- adapta-gtk-theme
- alfis
- almanah
- apostrophe
- aravis
- areca
- astroid
- audio-recorder
- authenticator
- aws-workspaces
- ...

  35 packages built successfully:

- aws
- brasero
- brasero-original
- cinelerra
- dvgrab
- ec2_api_tools
- farstream
- gmrender-resurrect
- gnome.gnome-sound-recorder
- grapejuice
- gscrabble
- gst_all_1.gst-plugins-bad
- imwheel
- kaidan
- keynav
- lollypop
- mailnag
- mjpegtools
- mjpegtoolsFull
- pithos
- qt-video-wlr
- qutebrowser
- qxmpp
- recapp
- swfmill
- transcribe
- vncrec
- x2vnc
- x2x
- xbrightness
- xcalib
- xchainkeys
- xdg-user-dirs
- xkbset
- xmagnify

  26 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/X11/x2x/default.nix:19:3:
```
   |
19 |   installPhase = ''
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/X11/x2vnc/default.nix:18:3:
```
   |
18 |   meta = with lib; {
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/X11/xbrightness/default.nix:19:3:
```
   |
19 |   meta = {
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/video/mjpegtools/default.nix:38:5:
```
   |
38 |     license = licenses.gpl2;
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/video/swfmill/default.nix:20:3:
```
   |
20 |   meta = {
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/X11/xdg-user-dirs/default.nix:25:5:
```
   |
25 |     maintainers = with maintainers; [ ];
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/X11/xdg-user-dirs/default.nix:24:5:
```
   |
24 |     license = licenses.gpl2;
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/virtualization/aws/default.nix:23:3:
```
   |
23 |   meta = {
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/X11/xchainkeys/default.nix:17:5:
```
   |
17 |     license = lib.licenses.gpl3;
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/X11/keynav/default.nix:26:3:
```
   |
26 |   installPhase =
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/video/vncrec/default.nix:32:5:
```
   |
32 |     license = lib.licenses.gpl2;
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/video/dvgrab/default.nix:24:3:
```
   |
24 |   meta = with lib; {
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/virtualization/aws/default.nix:16:3:
```
   |
16 |   installPhase =
   |   ^
```
- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/tools/X11/keynav/default.nix:20:3:
```
   |
20 |   patchPhase = ''
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/video/vncrec/default.nix:28:3:
```
   |
28 |   meta = {
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/X11/xchainkeys/default.nix:14:3:
```
   |
14 |   meta = {
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/virtualization/ec2-api-tools/default.nix:14:3:
```
   |
14 |   installPhase =
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/X11/xcalib/default.nix:25:5:
```
   |
25 |     maintainers = [];
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/video/swfmill/default.nix:23:5:
```
   |
23 |     license = lib.licenses.gpl2;
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/X11/xcalib/default.nix:16:3:
```
   |
16 |   installPhase = ''
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/virtualization/ec2-api-tools/default.nix:30:3:
```
   |
30 |   meta = {
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/X11/imwheel/default.nix:29:5:
```
   |
29 |     license = licenses.gpl2;
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/X11/x2x/default.nix:24:3:
```
   |
24 |   meta = with lib; {
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/X11/x2vnc/default.nix:22:5:
```
   |
22 |     license = licenses.gpl2;
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/X11/xcalib/default.nix:24:5:
```
   |
24 |     license = licenses.gpl2;
   |     ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

docbook-xsl-nons is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/X11/xdg-user-dirs/default.nix:13:3:
```
   |
13 |   buildInputs = [ libxslt docbook_xsl ];
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
