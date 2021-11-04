From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-shell fails to compile in home directory but not in /tmp?!
Date: Thu, 04 Nov 2021 14:39:30 +0000
Message-ID: <144619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144619
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I would expect any project compilable via `nix-build` to also be compilable via `nix-shell` using something like that (to adapt if the builder is not based on stdenv):
```
$ nix-shell
$ export out=/tmp/out
$ source $stdenv/setup
$ set +e # Do not quit the shell on error/Ctrl-C ($stdenv/setup adds a "set -e")r
$ genericBuild
```
This is interesting because `nix-shell` is much more practical than `nix-build` when working on the source code or when trying to write the appropriate wrappers since it does not recompile everything. However in one project this turns out to be wrong. I've no idea why, but in `nix-shell` I get some errors about files that are not present, while they are present.

### Steps To Reproduce

Create a file `default.nix`:
```
{ pkgs ? import <nixpkgs> {} }:
pkgs.callPackage ./derivation.nix {}
```
and `derivation.nix`:
```
{ lib,
  stdenv,
  fetchFromGitHub,
  cmake,
  pkg-config,
  ninja,
  fetchzip, # For vst-sdk
  # List obtained in https://github.com/BespokeSynth/BespokeSynth/blob/main/azure-pipelines.yml
  libjack2,
  alsa-lib,
  freetype,
  libX11,
  libXrandr,
  libXinerama,
  libXext,
  libXcursor,
  libGL,
  python3,
  libusb1,
  gtk3,
  webkitgtk,
  curl,
  libxcb,
  xcbutil,
  libxkbcommon,
  xcbutilkeysyms,
  xcb-util-cursor,
  patchelf,
  alsa-tools,
  pcre,
  mount,
  # "Debug", or "Release"
  buildType ? "Release",
  gnome,
}:

let
  # equal to vst-sdk in ../oxefmsynth/default.nix
  vst-sdk = stdenv.mkDerivation rec {
    name = "vstsdk3610_11_06_2018_build_37";
    src = fetchzip {
      url = "https://web.archive.org/web/20181016150224if_/https://download.steinberg.net/sdk_downloads/${name}.zip";
      sha256 = "0da16iwac590wphz2sm5afrfj42jrsnkr1bxcy93lj7a369ildkj";
    };
    installPhase = ''
        cp -r . $out
      '';
  };

in
stdenv.mkDerivation rec {
  pname = "bespokesynth";
  version = "1.0.0-4a74e80";

  src = fetchFromGitHub {
    owner = "awwbees";
    repo = pname;
    rev = "4a74e80e235fc7ecec747b84b65dfb925fa5b9fe";
    sha256 = "sha256-d3xb8kWrWnPNFyf+ViV1sut6Z+x7mykq8qgOORcJCks=";
    fetchSubmodules = true;
  };

  cmakeFlags = [
    "-DBESPOKE_VST2_SDK_LOCATION=${vst-sdk}/VST2_SDK"
  ];

  nativeBuildInputs = [
    # xvfb-run pkg-config
    python3
    # makeWrapper
    cmake pkg-config ninja
  ];

  buildInputs = [
    libX11 libXrandr libXinerama libXext libXcursor curl gtk3 webkitgtk
    freetype
    libGL
    # ncurses
    libusb1
    alsa-lib libjack2 gnome.zenity
    alsa-tools
    libxcb xcbutil libxkbcommon xcbutilkeysyms xcb-util-cursor
    pcre
    mount # Avoid warning "Package XXX was not found in pkg-config search path"
    patchelf
  ];

  makeFlags = [ "CONFIG=${buildType}" ];
  enableParallelBuilding = true;

  meta = with lib; {
    description = "Software modular synth with controllers support, scripting and VST";
    homepage = "https://github.com/awwbees/BespokeSynth";
    license = licenses.gpl3Plus;
    maintainers = with maintainers; [ astro ];
    platforms = platforms.all;
  };
}
```
Then compile with:
```
$ nix-build
```
It should work.

Now, compile with:
```
$ nix-shell
$ export out=/tmp/out
$ source $stdenv/setup
$ set +e # Do not quit the shell on error/Ctrl-C ($stdenv/setup adds a "set -e")r
$ genericBuild
```
It will fail `Fatal error: juce_core/juce_core.h: No such file or directory` (more logs [here](http://paste.debian.net/1218171)). However, this file fetched by some submodules is present:
```
$ find . -name "juce_core.h"
./source/libs/JUCE/modules/juce_core/juce_core.h
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/144619
