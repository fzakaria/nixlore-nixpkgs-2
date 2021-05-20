From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretro.ppsspp: update to v1.11 and fix build againt ffmpeg 4.4
Date: Thu, 20 May 2021 23:30:59 +0000
Message-ID: <123842.c845548908@nixpkgs.nixlore.dev>
In-Reply-To: <123842@nixpkgs.nixlore.dev>
References: <123842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123842#issuecomment-845548908
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123842` at a5a5088e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- libretro.ppsspp

  12 suggestions:

- warning: unused-argument

Unused argument: `gtk2`.
Near pkgs/misc/emulators/retroarch/cores.nix:2:61:
```
  |
2 | , alsaLib, fluidsynth, curl, hidapi, libGLU, gettext, glib, gtk2, portaudio, SDL, SDL_net, SDL2, SDL2_image, libGL
  |                                                             ^
```
- warning: unused-argument

Unused argument: `SDL_net`.
Near pkgs/misc/emulators/retroarch/cores.nix:2:83:
```
  |
2 | , alsaLib, fluidsynth, curl, hidapi, libGLU, gettext, glib, gtk2, portaudio, SDL, SDL_net, SDL2, SDL2_image, libGL
  |                                                                                   ^
```
- warning: unused-argument

Unused argument: `SDL2`.
Near pkgs/misc/emulators/retroarch/cores.nix:2:92:
```
  |
2 | , alsaLib, fluidsynth, curl, hidapi, libGLU, gettext, glib, gtk2, portaudio, SDL, SDL_net, SDL2, SDL2_image, libGL
  |                                                                                            ^
```
- warning: unused-argument

Unused argument: `miniupnpc`.
Near pkgs/misc/emulators/retroarch/cores.nix:4:3:
```
  |
4 | , miniupnpc, sfml, xorg, zlib, nasm, libpcap, boost, icu, openssl
  |   ^
```
- warning: unused-argument

Unused argument: `fetchFromGitLab`.
Near pkgs/misc/emulators/retroarch/cores.nix:1:43:
```
  |
1 | { lib, stdenv, fetchgit, fetchFromGitHub, fetchFromGitLab, fetchpatch, cmake, pkg-config, makeWrapper, python27, python3, retroarch
  |                                           ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/misc/emulators/retroarch/cores.nix:632:7:
```
    |
632 |       (fetchpatch {
    |       ^
```
- warning: unused-argument

Unused argument: `SDL2_image`.
Near pkgs/misc/emulators/retroarch/cores.nix:2:98:
```
  |
2 | , alsaLib, fluidsynth, curl, hidapi, libGLU, gettext, glib, gtk2, portaudio, SDL, SDL_net, SDL2, SDL2_image, libGL
  |                                                                                                  ^
```
- error: no-flags-spaces <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-spaces.md>

`cmakeFlags` cannot contain spaces, please use `cmakeFlagsArray` in Bash.

Near pkgs/misc/emulators/retroarch/cores.nix:853:5:
```
    |
853 |     cmakeFlags = [ "-DLIBRETRO=ON -DUSE_SYSTEM_FFMPEG=ON -DUSE_SYSTEM_SNAPPY=ON -DUSE_SYSTEM_LIBZIP=ON -DOpenGL_GL_PREFERENCE=GLVND" ];
    |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/misc/emulators/retroarch/cores.nix:35:5:
```
   |
35 |     installPhase = ''
   |     ^
```
- warning: unused-argument

Unused argument: `glib`.
Near pkgs/misc/emulators/retroarch/cores.nix:2:55:
```
  |
2 | , alsaLib, fluidsynth, curl, hidapi, libGLU, gettext, glib, gtk2, portaudio, SDL, SDL_net, SDL2, SDL2_image, libGL
  |                                                       ^
```
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/misc/emulators/retroarch/cores.nix:14:5:
```
   |
14 |     name = "libretro-${a.core}-${version}";
   |     ^
```
Near pkgs/misc/emulators/retroarch/cores.nix:15:5:
```
   |
15 |     version = "2020-03-06";
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/misc/emulators/retroarch/cores.nix:50:18:
```
   |
50 |       inherit (a) description license;
   |                  ^
```
--------

Result of `nixpkgs-review pr 123842` at a5a5088e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- libretro.ppsspp
