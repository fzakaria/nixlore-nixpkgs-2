From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Ensure compilation is always possible inside `nix-shell`: Cmake poorly configures prefix.
Date: Fri, 05 Nov 2021 09:41:41 +0000
Message-ID: <144726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144726
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I think that it is important to make sure that `nix-build` can always be performed using `nix-shell` in order to benefit from cache from previous compilations (otherwise it's a nightmare to package and develop any software that takes more than a few seconds to compile). [The wiki](https://nixos.wiki/wiki/Nixpkgs/Create_and_debug_packages) explains that to debug a package, we can just do:
```
$ nix-shell
$ export out=/tmp/out
$ source $stdenv/setup
$ genericBuild
```
and it should compile and install the program in `/tmp/out`. Great. Unfortunately, it seems that this is not always true. First, if `nix-shell` is run into `/home` instead of `/tmp`, the compilation fails (even if both environments are nearly strictly equivalent up to PWD and OLD_PWD of course) as I reported here https://github.com/NixOS/nixpkgs/issues/144619. While I was trying to debug this, I encountered another issue: CMAKE adds another variable `prefix`:
```
$ echo $prefix
/nix/store/gd37zzqyg9gh9bpjnjwy25n97xb8myii-bespokesynth-1.0.0-4a74e80
$ typeset -f cmakeConfigurePhase | grep PREFIX
        cmakeFlags="-DCMAKE_INSTALL_PREFIX=$prefix $cmakeFlags";
```
and therefore it tries to install the packages in `/nix/store` instead of `/tmp/out`, which of course break the install process. It seems to be the only variable which is not properly configured:
```
cmake flags: -GNinja -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DCMAKE_SKIP_BUILD_RPATH=ON -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/tmp/out/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/tmp/out/libexec -DCMAKE_INSTALL_LIBDIR=/tmp/out/lib -DCMAKE_INSTALL_DOCDIR=/tmp/out/share/doc/BespokeSynth -DCMAKE_INSTALL_INFODIR=/tmp/out/share/info -DCMAKE_INSTALL_MANDIR=/tmp/out/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/tmp/out/include -DCMAKE_INSTALL_INCLUDEDIR=/tmp/out/include -DCMAKE_INSTALL_SBINDIR=/tmp/out/sbin -DCMAKE_INSTALL_BINDIR=/tmp/out/bin -DCMAKE_INSTALL_NAME_DIR=/tmp/out/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/a4mmjm3bblxwp8h53bcfx3dly80ib0ba-binutils-2.35.1/bin/strip -DCMAKE_RANLIB=/nix/store/a4mmjm3bblxwp8h53bcfx3dly80ib0ba-binutils-2.35.1/bin/ranlib -DCMAKE_AR=/nix/store/a4mmjm3bblxwp8h53bcfx3dly80ib0ba-binutils-2.35.1/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/gd37zzqyg9gh9bpjnjwy25n97xb8myii-bespokesynth-1.0.0-4a74e80 -DBESPOKE_VST2_SDK_LOCATION=/nix/store/ffs9q6pdh8qxa6b028jdxvkd3jmrsmmp-vstsdk3610_11_06_2018_build_37/VST2_SDK -DCMAKE_BUILD_TYPE=Release
```
It's not exactly clear to me which part of the code configures this `prefix` value, but it is not the only value which refers to `/nix/store` instead of `/tmp/out`. In the environment, I can see also:
```
NIX_LDFLAGS=-rpath /nix/store/gd37zzqyg9gh9bpjnjwy25n97xb8myii-bespokesynth-1.0.0-4a74e80/lib64 -rpath /nix/store/gd37zzqyg9gh9bpjnjwy25n97xb8myii-bespokesynth-1.0.0-4a74e80/lib [...]
```
and I would not be surprised if this causes other troubles.

### Steps To Reproduce

Create `default.nix` (in a `/tmp/aaa`folder, for sintance, don't put it in `/home` or you will have troubles https://github.com/NixOS/nixpkgs/issues/144619):
```
{ pkgs ? import <nixpkgs> {} }:
pkgs.callPackage ./derivation.nix {}
```
Create `derivation.nix`:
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
To try a full compilation (and see the error at the very end, note that `rm -rf source` is used to ensure the unpacker won't crash due to an already unpacked source):
```
$ nix-shell

[nix-shell:/tmp/bs5]$ rm -rf source && export out=/tmp/out && source $stdenv/setup && set +e && genericBuild

[...]
installing
install flags: install
[0/2] Re-checking globbed directories...
[1/4] cd /tmp/bs5/source && /nix/store/m33sn6h5kgfbk3z4avwmgxam1dny07i0-cmake-3.21.2/bin/cmake -D CMAKE...-D BESPOKEBLD=/tmp/bs5/source/build/Source -D WIN32= -P /tmp/bs5/source/Source/cmake/versiontools.cmake
-- Could NOT find Git (missing: GIT_EXECUTABLE)
-- This is not a .git checkout; Defaulting versions
-- Setting up BESPOKE version
--   git hash is deadbeef and branch is unknown-branch
--   buildhost is bestos-3.local
--   buildarch is x86_64
-- Configuring /tmp/bs5/source/build/Source/geninclude/VersionInfoBld.cpp
[1/2] Install the project...
-- Install configuration: "Release"
-- Installing: /nix/store/ifqaghqkfsksljp33z877lfa5pxys4y3-bespokesynth-1.0.0-4a74e80/bin/BespokeSynth
CMake Error at Source/cmake_install.cmake:52 (file):
  file INSTALL cannot copy file
  "/tmp/bs5/source/build/Source/BespokeSynth_artefacts/Release/BespokeSynth"
  to
  "/nix/store/ifqaghqkfsksljp33z877lfa5pxys4y3-bespokesynth-1.0.0-4a74e80/bin/BespokeSynth":
  Read-only file system.
Call Stack (most recent call first):
  cmake_install.cmake:52 (include)


FAILED: CMakeFiles/install.util
cd /tmp/bs5/source/build && /nix/store/m33sn6h5kgfbk3z4avwmgxam1dny07i0-cmake-3.21.2/bin/cmake -P cmake_install.cmake
ninja: build stopped: subcommand failed.
dropIconThemeCache
glibPreFixupPhase
dropIconThemeCache
glibPreFixupPhase
post-installation fixup
find: ‘/tmp/out’: No such file or directory
strip est /nix/store/a4mmjm3bblxwp8h53bcfx3dly80ib0ba-binutils-2.35.1/bin/strip
find: ‘/tmp/out’: No such file or directory
strip est /nix/store/a4mmjm3bblxwp8h53bcfx3dly80ib0ba-binutils-2.35.1/bin/strip
```
If you prefer to stop after the configuration phase to inspect the variables (saves you the compilation time):
```
$ nix-shell
[nix-shell]$ rm -rf source && export out=/tmp/out && source $stdenv/setup && set +e && phases="${prePhases:-} unpackPhase patchPhase ${preConfigurePhases:-} configurePhase" genericBuild
```
If you already unpacked the source and want to do a full compilation and installaion using the cache from previous compilations:
```
$ nix-shell
[nix-shell]$  export out=/tmp/out && source $stdenv/setup && set +e && cd source/ && phases="${preConfigurePhases:-}             configurePhase ${preBuildPhases:-} buildPhase checkPhase             ${preInstallPhases:-} installPhase ${preFixupPhases:-} fixupPhase installCheckPhase             ${preDistPhases:-} distPhase ${postPhases:-}" genericBuild
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/144726
