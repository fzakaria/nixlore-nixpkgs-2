From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inkscape: ps and eps import
Date: Thu, 18 Feb 2021 12:12:39 +0000
Message-ID: <113513.c781300726@nixpkgs.nixlore.dev>
In-Reply-To: <113513@nixpkgs.nixlore.dev>
References: <113513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113513#issuecomment-781300726
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 113513` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package marked as broken and skipped:

- gnome3.gnome-documents

  2 packages failed to build and already failed to build on hydra master:

- spring: log was empty
- springLobby: log was empty

46 packages built:

- adapta-gtk-theme
- arc-theme
- arx-libertatis
- asciidoc-full
- asciidoc-full-with-plugins
- bibata-cursors
- bibata-cursors-translucent
- bibata-extra-cursors
- btrbk
- capitaine-cursors
- ccache
- ccacheStdenv
- ccacheWrapper
- chrome-gnome-shell
- cinnamon.cinnamon-screensaver
- cinnamon.iso-flags-png-320x420
- cinnamon.iso-flags-svg
- clevis
- dblatexFull
- disorderfs
- emojione
- fim
- gnome3.gnome-session (gnome3.gnome_session)
- gnome3.gnome-shell (gnome3.gnome_shell)
- gnome3.gnome-terminal (gnome3.gnome_terminal)
- gnome3.gnome-tweaks (gnome3.gnome-tweak-tool)
- gnome3.pomodoro
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- gnomeExtensions.night-theme-switcher
- herbstluftwm
- inkscape
- inkscape-with-extensions
- iso-flags
- luksmeta
- mate.mate-utils
- mojave-gtk-theme
- numix-cursor-theme
- numix-solarized-gtk-theme
- pantheon.elementary-session-settings
- plata-theme
- pop-gtk-theme
- rep
- tang
- udiskie
- wpa_supplicant_gui

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

adapta-gtk-theme:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/data/themes/adapta/default.nix:45:5:
```
   |
45 |     license = with licenses; [ gpl2 cc-by-sa-30 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

arx-libertatis:

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/games/arx-libertatis/default.nix:57:5:
```
   |
57 |     license = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

asciidoc-full:

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/tools/typesetting/asciidoc/default.nix:162:3:
```
    |
162 |   patchPhase = with lib; ''
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md

asciidoc-full-with-plugins:

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/tools/typesetting/asciidoc/default.nix:162:3:
```
    |
162 |   patchPhase = with lib; ''
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md

btrbk:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern '/etc' doesn't match anything in file './doc/Makefile'
```
Please check the offending substituteInPlace for typos or changes in source.

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/backup/btrbk/default.nix:41:5:
```
   |
41 |     license = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
perl is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/backup/btrbk/default.nix:15:3:
```
   |
15 |   buildInputs = with perlPackages; [ perl DateCalc ];
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
Unused argument: `coreutils`.
Near pkgs/tools/backup/btrbk/default.nix:1:26:
```
  |
1 | { lib, stdenv, fetchurl, coreutils, bash, btrfs-progs, openssh, perl, perlPackages
  |                          ^
```
capitaine-cursors:

`lgpl3` is a deprecated license, check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/data/icons/capitaine-cursors/default.nix:53:5:
```
   |
53 |     license = licenses.lgpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
bc is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/data/icons/capitaine-cursors/default.nix:31:3:
```
   |
31 |   buildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/data/icons/capitaine-cursors/default.nix:37:3:
```
   |
37 |   buildPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/data/icons/capitaine-cursors/default.nix:44:3:
```
   |
44 |   installPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md

ccache:

`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/development/tools/misc/ccache/default.nix:38:3:
```
   |
38 |   checkPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md

chrome-gnome-shell:

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/desktops/gnome-3/extensions/chrome-gnome-shell/default.nix:67:5:
```
   |
67 |     license = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
gobject-introspection is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/desktops/gnome-3/extensions/chrome-gnome-shell/default.nix:32:3:
```
   |
32 |   buildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md

cinnamon.cinnamon-screensaver:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/desktops/cinnamon/cinnamon-screensaver/default.nix:112:5:
```
    |
112 |     license = [ licenses.gpl2 licenses.lgpl2 ];
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
`lgpl2` is a deprecated license, check if project uses `lgpl2Plus` or `lgpl2Only` and change `meta.license` accordingly.

Near pkgs/desktops/cinnamon/cinnamon-screensaver/default.nix:112:5:
```
    |
112 |     license = [ licenses.gpl2 licenses.lgpl2 ];
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
gobject-introspection is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/desktops/cinnamon/cinnamon-screensaver/default.nix:67:3:
```
   |
67 |   buildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/desktops/cinnamon/cinnamon-screensaver/default.nix:49:5:
```
   |
49 |     (fetchpatch {
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md
Unused argument: `libnotify`.
Near pkgs/desktops/cinnamon/cinnamon-screensaver/default.nix:14:3:
```
   |
14 | , libnotify
   |   ^
```
Unused argument: `libxkbfile`.
Near pkgs/desktops/cinnamon/cinnamon-screensaver/default.nix:15:3:
```
   |
15 | , libxkbfile
   |   ^
```
Unused argument: `cinnamon-menus`.
Near pkgs/desktops/cinnamon/cinnamon-screensaver/default.nix:16:3:
```
   |
16 | , cinnamon-menus
   |   ^
```
Unused argument: `libxklavier`.
Near pkgs/desktops/cinnamon/cinnamon-screensaver/default.nix:18:3:
```
   |
18 | , libxklavier
   |   ^
```
Unused argument: `networkmanager`.
Near pkgs/desktops/cinnamon/cinnamon-screensaver/default.nix:19:3:
```
   |
19 | , networkmanager
   |   ^
```
Unused argument: `libwacom`.
Near pkgs/desktops/cinnamon/cinnamon-screensaver/default.nix:20:3:
```
   |
20 | , libwacom
   |   ^
```
Unused argument: `tzdata`.
Near pkgs/desktops/cinnamon/cinnamon-screensaver/default.nix:24:3:
```
   |
24 | , tzdata
   |   ^
```
Unused argument: `glibc`.
Near pkgs/desktops/cinnamon/cinnamon-screensaver/default.nix:25:3:
```
   |
25 | , glibc
   |   ^
```
cinnamon.iso-flags-png-320x420:

Unused argument: `perlPackages`.
Near pkgs/data/icons/iso-flags/default.nix:4:3:
```
  |
4 | , perlPackages
  |   ^
```
Unused argument: `pngcrush`.
Near pkgs/data/icons/iso-flags/default.nix:6:3:
```
  |
6 | , pngcrush
  |   ^
```
cinnamon.iso-flags-svg:

Unused argument: `perlPackages`.
Near pkgs/data/icons/iso-flags/default.nix:4:3:
```
  |
4 | , perlPackages
  |   ^
```
Unused argument: `pngcrush`.
Near pkgs/data/icons/iso-flags/default.nix:6:3:
```
  |
6 | , pngcrush
  |   ^
```
dblatexFull:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/typesetting/tex/dblatex/default.nix:66:3:
```
   |
66 |   meta = {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/typesetting/tex/dblatex/default.nix:60:3:
```
   |
60 |   installPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md

disorderfs:

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/filesystems/disorderfs/default.nix:20:5:
```
   |
20 |     license = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

emojione:

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/data/fonts/emojione/default.nix:40:3:
```
   |
40 |   installPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md

gnome3.gnome-session:

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/desktops/gnome-3/core/gnome-session/default.nix:18:5:
```
   |
18 |     (substituteAll {
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md

gnome3.gnome-shell:

gobject-introspection is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/desktops/gnome-3/core/gnome-shell/default.nix:120:3:
```
    |
120 |   buildInputs = [
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md

gnomeExtensions.easyScreenCast:

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/desktops/gnome-3/extensions/EasyScreenCast/default.nix:16:5:
```
   |
16 |     (substituteAll {
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md

gnomeExtensions.night-theme-switcher:

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/desktops/gnome-3/extensions/night-theme-switcher/default.nix:27:5:
```
   |
27 |     license = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
unzip is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/desktops/gnome-3/extensions/night-theme-switcher/default.nix:14:3:
```
   |
14 |   buildInputs = [ glib gnome3.gnome-shell unzip ];
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md

herbstluftwm:

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/window-managers/herbstluftwm/default.nix:45:5:
```
   |
45 |     ./test-path-environment.patch
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md

inkscape:

perl is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/graphics/inkscape/default.nix:101:3:
```
    |
101 |   buildInputs = [
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md

iso-flags:

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/data/icons/iso-flags/default.nix:35:3:
```
   |
35 |   installPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
Unused argument: `perlPackages`.
Near pkgs/data/icons/iso-flags/default.nix:4:3:
```
  |
4 | , perlPackages
  |   ^
```
Unused argument: `pngcrush`.
Near pkgs/data/icons/iso-flags/default.nix:6:3:
```
  |
6 | , pngcrush
  |   ^
```
mojave-gtk-theme:

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/data/themes/mojave/default.nix:55:5:
```
   |
55 |     license = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/data/themes/mojave/default.nix:47:3:
```
   |
47 |   installPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md

numix-cursor-theme:

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/data/icons/numix-cursor-theme/default.nix:39:5:
```
   |
39 |     license = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/data/icons/numix-cursor-theme/default.nix:26:3:
```
   |
26 |   buildPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/data/icons/numix-cursor-theme/default.nix:31:3:
```
   |
31 |   installPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md

numix-solarized-gtk-theme:

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/data/themes/numix-solarized/default.nix:41:5:
```
   |
41 |     license = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/data/themes/numix-solarized/default.nix:23:3:
```
   |
23 |   buildPhase = "true";
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/data/themes/numix-solarized/default.nix:25:3:
```
   |
25 |   installPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md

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
plata-theme:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/data/themes/plata/default.nix:87:5:
```
   |
87 |     license = with licenses; [ gpl2 cc-by-sa-40 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

pop-gtk-theme:

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/data/themes/pop-gtk/default.nix:60:5:
```
   |
60 |     license = with licenses; [ gpl3 lgpl21 cc-by-sa-40 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/data/themes/pop-gtk/default.nix:60:5:
```
   |
60 |     license = with licenses; [ gpl3 lgpl21 cc-by-sa-40 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

springLobby:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/games/spring/springlobby.nix:39:5:
```
   |
39 |     license = licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/games/spring/springlobby.nix:21:5:
```
   |
21 |     ./revert_58b423e.patch # Allows springLobby to continue using system installed spring until #707 is fixed
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md

spring:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/games/spring/default.nix:60:5:
```
   |
60 |     license = licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
p7zip is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/games/spring/default.nix:44:3:
```
   |
44 |   buildInputs = [ lzma boost libdevil zlib p7zip openal libvorbis freetype SDL2
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
which is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/games/spring/default.nix:44:3:
```
   |
44 |   buildInputs = [ lzma boost libdevil zlib p7zip openal libvorbis freetype SDL2
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md

wpa_supplicant_gui:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/os-specific/linux/wpa_supplicant/gui.nix:35:3:
```
   |
35 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
