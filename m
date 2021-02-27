From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] squashfs: use -no-hardlinks for reproducible squashfs images
Date: Sat, 27 Feb 2021 14:58:58 +0000
Message-ID: <114454.c787084772@nixpkgs.nixlore.dev>
In-Reply-To: <114454@nixpkgs.nixlore.dev>
References: <114454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114454#issuecomment-787084772
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 114454` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package blacklisted:

- appimage-run-tests

56 packages built:

- Sylk
- _1password-gui
- appimage-run
- appimagekit
- apple-music-electron
- authy
- chrysalis
- deltachat-electron
- devdocs-desktop
- diffoscope
- distrobuilder
- electronplayer
- irccloud
- jitsi-meet-electron
- joplin-desktop
- keeweb
- ledger-live-desktop
- lens
- lunar-client
- lxd
- marktext
- minetime
- molotov
- mycrypto
- notable
- nuclear
- p3x-onenote
- pcloud
- plexamp
- python37Packages.binwalk
- python37Packages.binwalk-full
- python38Packages.binwalk
- python38Packages.binwalk-full
- python39Packages.binwalk
- python39Packages.binwalk-full
- radicle-upstream
- rambox-pro
- ripcord
- runwayml
- singularity
- soulseekqt
- spotify
- spotify-unwrapped
- spotifywm
- squashfsTools
- ssb-patchwork
- standardnotes
- station
- timeular
- todoist-electron
- trezor-suite
- tusk
- unityhub
- wootility
- zettlr
- zulip

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

_1password-gui:

warning: missing-phase-hooks
`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/misc/1password-gui/default.nix:29:3:
```
   |
29 |   installPhase = let
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md

appimagekit:

warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/package-management/appimagekit/default.nix:112:3:
```
    |
112 |   meta = with lib; {
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
warning: missing-patch-comment
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/package-management/appimagekit/default.nix:31:7:
```
   |
31 |       "${appimagekit_src}/squashfuse.patch"
   |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md
warning: missing-patch-comment
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/package-management/appimagekit/default.nix:32:7:
```
   |
32 |       "${appimagekit_src}/squashfuse_dlopen.patch"
   |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md
warning: missing-patch-comment
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/package-management/appimagekit/default.nix:65:15:
```
   |
65 |   patches = [ ./nix.patch ];
   |               ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md

appimage-run:

warning: unused-argument
Unused argument: `paths`.
Near pkgs/build-support/trivial-builders.nix:284:12:
```
    |
284 |          , paths
    |            ^
```
appimage-run-tests:

warning: unused-argument
Unused argument: `paths`.
Near pkgs/build-support/trivial-builders.nix:284:12:
```
    |
284 |          , paths
    |            ^
```
diffoscope:

warning: missing-patch-comment
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/misc/diffoscope/default.nix:29:5:
```
   |
29 |     ./ignore_links.patch
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md

ledger-live-desktop:

warning: unused-argument
Unused argument: `makeDesktopItem`.
Near pkgs/applications/blockchains/ledger-live-desktop/default.nix:1:18:
```
  |
1 | { lib, fetchurl, makeDesktopItem, appimageTools, imagemagick }:
  |                  ^
```
lxd:

error: no-flags-spaces
`buildFlags` cannot contain spaces, please use `buildFlagsArray` in Bash.

Near pkgs/tools/admin/lxd/default.nix:43:3:
```
   |
43 |   buildFlags = [ "-tags libsqlite3" ];
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-spaces.md

pcloud:

warning: missing-phase-hooks
`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/networking/pcloud/default.nix:65:3:
```
   |
65 |   installPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md

python37Packages.binwalk-full:

warning: license-missing
Package is missing a license

Near pkgs/development/python-modules/binwalk/default.nix:53:3:
```
   |
53 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md

python37Packages.binwalk:

warning: license-missing
Package is missing a license

Near pkgs/development/python-modules/binwalk/default.nix:53:3:
```
   |
53 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md

python38Packages.binwalk-full:

warning: license-missing
Package is missing a license

Near pkgs/development/python-modules/binwalk/default.nix:53:3:
```
   |
53 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md

python38Packages.binwalk:

warning: license-missing
Package is missing a license

Near pkgs/development/python-modules/binwalk/default.nix:53:3:
```
   |
53 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md

python39Packages.binwalk-full:

warning: license-missing
Package is missing a license

Near pkgs/development/python-modules/binwalk/default.nix:53:3:
```
   |
53 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md

python39Packages.binwalk:

warning: license-missing
Package is missing a license

Near pkgs/development/python-modules/binwalk/default.nix:53:3:
```
   |
53 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md

ripcord:

warning: unused-argument
Unused argument: `makeWrapper`.
Near pkgs/applications/networking/instant-messengers/ripcord/default.nix:3:54:
```
  |
3 |   autoPatchelfHook, desktop-file-utils, imagemagick, makeWrapper,
  |                                                      ^
```
warning: unused-argument
Unused argument: `zlib`.
Near pkgs/applications/networking/instant-messengers/ripcord/default.nix:4:56:
```
  |
4 |   twemoji-color-font, xorg, libsodium, libopus, libGL, zlib, alsaLib }:
  |                                                        ^
```
singularity:

warning: unused-argument
Unused argument: `go`.
Near pkgs/applications/virtualization/singularity/default.nix:8:3:
```
  |
8 | , go
  |   ^
```
soulseekqt:

warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/networking/p2p/soulseekqt/default.nix:56:5:
```
   |
56 |     maintainers = [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
warning: missing-phase-hooks
`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/networking/p2p/soulseekqt/default.nix:30:3:
```
   |
30 |   installPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md

spotifywm:

warning: missing-phase-hooks
`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/audio/spotifywm/default.nix:17:3:
```
   |
17 |   installPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md

standardnotes:

warning: unused-argument
Unused argument: `runtimeShell`.
Near pkgs/applications/editors/standardnotes/default.nix:2:13:
```
  |
2 | , fetchurl, runtimeShell, libsecret, gtk3, gsettings-desktop-schemas }:
  |             ^
```
timeular:

warning: no-uri-literals
URI literals are deprecated.
Near pkgs/applications/office/timeular/default.nix:40:16:
```
   |
40 |     homepage = https://timeular.com;
   |                ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-uri-literals.md
