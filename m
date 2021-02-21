From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pycec: init at 0.5.1
Date: Sun, 21 Feb 2021 03:14:47 +0000
Message-ID: <113842.c782788245@nixpkgs.nixlore.dev>
In-Reply-To: <113842@nixpkgs.nixlore.dev>
References: <113842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113842#issuecomment-782788245
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 113842` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

21 packages built:

- kodi
- kodi-gbm
- kodi-wayland
- kodiGBM
- kodiPlain (kodiPlugins.kodi)
- kodiPlainWayland
- kodiPlugins.inputstream-adaptive
- kodiPlugins.joystick
- kodiPlugins.kodi-platform
- kodiPlugins.pvr-hdhomerun
- kodiPlugins.pvr-hts
- kodiPlugins.pvr-iptvsimple
- kodiPlugins.steam-controller
- kodiPlugins.vfs-libarchive
- kodiPlugins.vfs-sftp
- libcec (libcec_4)
- libcec_6
- moonlight-embedded
- python37Packages.pycec
- python38Packages.pycec
- python39Packages.pycec

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

kodiPlain:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/video/kodi/default.nix:288:7:
```
    |
288 |       license     = licenses.gpl2;
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
unzip is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/video/kodi/default.nix:159:5:
```
    |
159 |     buildInputs = [
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
zip is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/video/kodi/default.nix:159:5:
```
    |
159 |     buildInputs = [
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
Unused argument: `fetchpatch`.
Near pkgs/applications/video/kodi/default.nix:1:16:
```
  |
1 | { stdenv, lib, fetchpatch, fetchurl, fetchFromGitHub, autoconf, automake, libtool, makeWrapper, linuxHeaders
  |                ^
```
Unused argument: `autoreconfHook`.
Near pkgs/applications/video/kodi/default.nix:4:23:
```
  |
4 | , boost, avahi, lame, autoreconfHook
  |                       ^
```
Unused argument: `glew`.
Near pkgs/applications/video/kodi/default.nix:8:27:
```
  |
8 | , alsaLib, libGLU, libGL, glew, fontconfig, freetype, ftgl
  |                           ^
```
kodiPlugins.inputstream-adaptive:

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/video/kodi/plugins.nix:466:17:
```
    |
466 |     patches = [ ./yatp/dont-monkey.patch ];
    |                 ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md

kodiPlugins.joystick:

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/video/kodi/plugins.nix:466:17:
```
    |
466 |     patches = [ ./yatp/dont-monkey.patch ];
    |                 ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md

kodiPlugins.kodi-platform:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/video/kodi/plugins.nix:51:5:
```
   |
51 |     buildInputs = [ kodiPlain libcec_platform tinyxml ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Package is missing a license

Near pkgs/applications/video/kodi/plugins.nix:51:5:
```
   |
51 |     buildInputs = [ kodiPlain libcec_platform tinyxml ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/video/kodi/plugins.nix:466:17:
```
    |
466 |     patches = [ ./yatp/dont-monkey.patch ];
    |                 ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md

kodiPlugins.pvr-hdhomerun:

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/video/kodi/plugins.nix:466:17:
```
    |
466 |     patches = [ ./yatp/dont-monkey.patch ];
    |                 ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md

kodiPlugins.pvr-hts:

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/video/kodi/plugins.nix:466:17:
```
    |
466 |     patches = [ ./yatp/dont-monkey.patch ];
    |                 ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md

kodiPlugins.pvr-iptvsimple:

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/video/kodi/plugins.nix:466:17:
```
    |
466 |     patches = [ ./yatp/dont-monkey.patch ];
    |                 ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md

kodiPlugins.steam-controller:

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/video/kodi/plugins.nix:466:17:
```
    |
466 |     patches = [ ./yatp/dont-monkey.patch ];
    |                 ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md

kodiPlugins.vfs-libarchive:

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/video/kodi/plugins.nix:466:17:
```
    |
466 |     patches = [ ./yatp/dont-monkey.patch ];
    |                 ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md

kodiPlugins.vfs-sftp:

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/video/kodi/plugins.nix:466:17:
```
    |
466 |     patches = [ ./yatp/dont-monkey.patch ];
    |                 ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md

moonlight-embedded:

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/misc/moonlight-embedded/default.nix:31:5:
```
   |
31 |     license = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
pkg-config is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/misc/moonlight-embedded/default.nix:22:3:
```
   |
22 |   buildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
