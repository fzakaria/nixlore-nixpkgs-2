From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell fails to compile in home directory but not in /tmp?!
Date: Fri, 05 Nov 2021 10:11:20 +0000
Message-ID: <144619.c961771543@nixpkgs.nixlore.dev>
In-Reply-To: <144619@nixpkgs.nixlore.dev>
References: <144619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144619#issuecomment-961771543
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whooo, that's verrry weird. Basically it turns out that `nix-shell` does not work if I'm in my home directory, but it works if I'm in `/tmp` (I did many tests: everything is always working in `/tmp`, nothing works in my home directory). In both cases the environment are nearly identical.
```

[leo@bestos:~/aaa]$ ls -al
total 50
drwxr-xr-x  2 leo users    4 nov.   5 11:04 .
drwx------ 79 leo users  128 nov.   5 11:02 ..
-rw-r--r--  1 leo users   69 nov.   5 11:02 default.nix
-rw-r--r--  1 leo users 2369 nov.   5 11:02 derivation.nix

[leo@bestos:~/aaa]$ cat default.nix 
{ pkgs ? import <nixpkgs> {} }:
pkgs.callPackage ./derivation.nix {}

[leo@bestos:~/aaa]$ cat derivation.nix 
{ lib,
  stdenv,
  fetchFromGitHub, fetchzip, # For vst-sdk
  cmake, pkg-config, ninja,
  # List obtained in https://github.com/BespokeSynth/BespokeSynth/blob/main/azure-pipelines.yml
  libjack2, alsa-lib, alsa-tools,
  freetype, libX11, libXrandr, libXinerama, libXext, libXcursor, libGL, libusb1,
  libxcb, xcbutil, libxkbcommon, xcbutilkeysyms, xcb-util-cursor,
  gtk3, webkitgtk,
  python3,
  curl, pcre, mount, gnome, patchelf, makeWrapper,
  # "Debug", or "Release"
  buildType ? "Release",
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
    "-DCMAKE_BUILD_TYPE=${buildType}"
  ];

  nativeBuildInputs = [
    python3
    makeWrapper
    cmake
    pkg-config
    ninja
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
    mount
    patchelf
  ];

  # Ensure zenity is available, or it won't be able to open new files.
  # Ensure the python used for compilation is the same as the python used at run-time.
  postInstall = ''
    wrapProgram $out/bin/BespokeSynth --prefix PATH : '${lib.makeBinPath [ gnome.zenity (python3.withPackages (ps: with ps; [ jedi ])) ]}'
  '';

  enableParallelBuilding = true;

  meta = with lib; {
    description = "Software modular synth with controllers support, scripting and VST";
    homepage = "https://github.com/awwbees/BespokeSynth";
    license = licenses.gpl3Plus;
    maintainers = with maintainers; [ astro tobiasBora ];
    platforms = platforms.all;
  };
}

[leo@bestos:~/aaa]$ env > /tmp/env_aaa

[leo@bestos:~/aaa]$ nix-shell

[nix-shell:~/aaa]$ export out=/tmp/out

[nix-shell:~/aaa]$ source $stdenv/setup

[nix-shell:~/aaa]$ set +e

[nix-shell:~/aaa]$ genericBuild
unpacking sources
unpacking source archive /nix/store/3sqpiq0vz84vy5kqzc4bl3pvh22vpni1-source
source root is source
patching sources
configuring
fixing cmake files...
cmake flags: -GNinja -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DCMAKE_SKIP_BUILD_RPATH=ON -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/tmp/out/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/tmp/out/libexec -DCMAKE_INSTALL_LIBDIR=/tmp/out/lib -DCMAKE_INSTALL_DOCDIR=/tmp/out/share/doc/BespokeSynth -DCMAKE_INSTALL_INFODIR=/tmp/out/share/info -DCMAKE_INSTALL_MANDIR=/tmp/out/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/tmp/out/include -DCMAKE_INSTALL_INCLUDEDIR=/tmp/out/include -DCMAKE_INSTALL_SBINDIR=/tmp/out/sbin -DCMAKE_INSTALL_BINDIR=/tmp/out/bin -DCMAKE_INSTALL_NAME_DIR=/tmp/out/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/a4mmjm3bblxwp8h53bcfx3dly80ib0ba-binutils-2.35.1/bin/strip -DCMAKE_RANLIB=/nix/store/a4mmjm3bblxwp8h53bcfx3dly80ib0ba-binutils-2.35.1/bin/ranlib -DCMAKE_AR=/nix/store/a4mmjm3bblxwp8h53bcfx3dly80ib0ba-binutils-2.35.1/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/v4xazq2vi8mmzf69ina8xq6jd1blq1jw-bespokesynth-1.0.0-4a74e80 -DBESPOKE_VST2_SDK_LOCATION=/nix/store/ffs9q6pdh8qxa6b028jdxvkd3jmrsmmp-vstsdk3610_11_06_2018_build_37/VST2_SDK -DCMAKE_BUILD_TYPE=Release 
-- The C compiler identification is GNU 10.3.0
-- The CXX compiler identification is GNU 10.3.0
-- The ASM compiler identification is GNU
-- Found assembler: /nix/store/s5hkav7whndbfz0szshpb46h4idqdq9a-gcc-wrapper-10.3.0/bin/gcc
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/s5hkav7whndbfz0szshpb46h4idqdq9a-gcc-wrapper-10.3.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/s5hkav7whndbfz0szshpb46h4idqdq9a-gcc-wrapper-10.3.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Build Type: Release
-- Targeting 64 bit configuration
-- Found Python: /nix/store/97w52ckcjnfiz89h3lh7zf1kysgfm2s8-python3-3.9.6/bin/python3.9 (found version "3.9.6") found components: Interpreter Development Development.Module Development.Embed 
-- Python version: 3.9.6
-- Python executable: /nix/store/97w52ckcjnfiz89h3lh7zf1kysgfm2s8-python3-3.9.6/bin/python3.9
-- Python library: /nix/store/97w52ckcjnfiz89h3lh7zf1kysgfm2s8-python3-3.9.6/lib/libpython3.9.so
-- Using JUCE from /home/leo/aaa/source/libs/JUCE
-- Found PkgConfig: pkg-config (found version "0.29.2") 
-- Checking for module 'alsa'
--   Found alsa, version 1.2.5.1
-- Checking for module 'freetype2'
--   Found freetype2, version 24.0.18
-- Checking for module 'libcurl'
--   Found libcurl, version 7.76.1
-- Checking for modules 'webkit2gtk-4.0;gtk+-x11-3.0'
--   Found webkit2gtk-4.0, version 2.34.1
--   Found gtk+-x11-3.0, version 3.24.30
Package mount was not found in the pkg-config search path.
Perhaps you should add the directory containing `mount.pc'
to the PKG_CONFIG_PATH environment variable
Package 'mount', required by 'gio-2.0', not found
Package mount was not found in the pkg-config search path.
Perhaps you should add the directory containing `mount.pc'
to the PKG_CONFIG_PATH environment variable
Package 'mount', required by 'gio-2.0', not found
Package mount was not found in the pkg-config search path.
Perhaps you should add the directory containing `mount.pc'
to the PKG_CONFIG_PATH environment variable
Package 'mount', required by 'gio-2.0', not found
Package mount was not found in the pkg-config search path.
Perhaps you should add the directory containing `mount.pc'
to the PKG_CONFIG_PATH environment variable
Package 'mount', required by 'gio-2.0', not found
-- Configuring juceaide
-- Building juceaide
CMake Error at libs/JUCE/extras/Build/juceaide/CMakeLists.txt:89 (message):
  Failed to build juceaide

  [0/2] Re-checking globbed directories...

  [1/8] Building CXX object
  extras/Build/juceaide/CMakeFiles/juceaide.dir/__/__/__/modules/juce_events/juce_events.cpp.o


  FAILED:
  extras/Build/juceaide/CMakeFiles/juceaide.dir/__/__/__/modules/juce_events/juce_events.cpp.o


  /nix/store/s5hkav7whndbfz0szshpb46h4idqdq9a-gcc-wrapper-10.3.0/bin/c++
  -DDEBUG=1 -DJUCE_DISABLE_JUCE_VERSION_PRINTING=1
  -DJUCE_GLOBAL_MODULE_SETTINGS_INCLUDED=1
  -DJUCE_MODULE_AVAILABLE_juce_build_tools=1
  -DJUCE_MODULE_AVAILABLE_juce_core=1
  -DJUCE_MODULE_AVAILABLE_juce_data_structures=1
  -DJUCE_MODULE_AVAILABLE_juce_events=1
  -DJUCE_MODULE_AVAILABLE_juce_graphics=1
  -DJUCE_MODULE_AVAILABLE_juce_gui_basics=1 -DJUCE_STANDALONE_APPLICATION=1
  -DJUCE_USE_CURL=0 -DLINUX=1 -D_DEBUG=1
  -I/home/leo/aaa/source/build/JUCE/tools/extras/Build/juceaide/juceaide_artefacts/JuceLibraryCode
  -I/home/leo/aaa/source/libs/JUCE/extras/Build
  -I/home/leo/aaa/source/libs/JUCE/modules -g -O0 -Wall -Wextra
  -Wstrict-aliasing -Wuninitialized -Wunused-parameter -Wsign-compare
  -Woverloaded-virtual -Wreorder -Wsign-conversion -Wunreachable-code
  -Wzero-as-null-pointer-constant -Wcast-align -Wno-implicit-fallthrough
  -Wno-maybe-uninitialized -Wno-missing-field-initializers
  -Wno-ignored-qualifiers -Wswitch-enum -Wredundant-decls -Wpedantic
  -Wno-strict-overflow -MD -MT
  extras/Build/juceaide/CMakeFiles/juceaide.dir/__/__/__/modules/juce_events/juce_events.cpp.o
  -MF
  extras/Build/juceaide/CMakeFiles/juceaide.dir/__/__/__/modules/juce_events/juce_events.cpp.o.d
  -o
  extras/Build/juceaide/CMakeFiles/juceaide.dir/__/__/__/modules/juce_events/juce_events.cpp.o
  -c /home/leo/aaa/source/libs/JUCE/modules/juce_events/juce_events.cpp

  Dans le fichier inclus depuis
  /home/leo/aaa/source/libs/JUCE/modules/juce_events/juce_events.cpp:42:

  /home/leo/aaa/source/libs/JUCE/modules/juce_events/juce_events.h:52:10:
  erreur fatale: juce_core/juce_core.h : No such file or directory

     52 | #include <juce_core/juce_core.h>
        |          ^~~~~~~~~~~~~~~~~~~~~~~

  compilation terminée.

  [2/8] Building CXX object
  extras/Build/juceaide/CMakeFiles/juceaide.dir/__/__/__/modules/juce_gui_basics/juce_gui_basics.cpp.o


  FAILED:
  extras/Build/juceaide/CMakeFiles/juceaide.dir/__/__/__/modules/juce_gui_basics/juce_gui_basics.cpp.o


  /nix/store/s5hkav7whndbfz0szshpb46h4idqdq9a-gcc-wrapper-10.3.0/bin/c++
  -DDEBUG=1 -DJUCE_DISABLE_JUCE_VERSION_PRINTING=1
  -DJUCE_GLOBAL_MODULE_SETTINGS_INCLUDED=1
  -DJUCE_MODULE_AVAILABLE_juce_build_tools=1
  -DJUCE_MODULE_AVAILABLE_juce_core=1
  -DJUCE_MODULE_AVAILABLE_juce_data_structures=1
  -DJUCE_MODULE_AVAILABLE_juce_events=1
  -DJUCE_MODULE_AVAILABLE_juce_graphics=1
  -DJUCE_MODULE_AVAILABLE_juce_gui_basics=1 -DJUCE_STANDALONE_APPLICATION=1
  -DJUCE_USE_CURL=0 -DLINUX=1 -D_DEBUG=1
  -I/home/leo/aaa/source/build/JUCE/tools/extras/Build/juceaide/juceaide_artefacts/JuceLibraryCode
  -I/home/leo/aaa/source/libs/JUCE/extras/Build
  -I/home/leo/aaa/source/libs/JUCE/modules -g -O0 -Wall -Wextra
  -Wstrict-aliasing -Wuninitialized -Wunused-parameter -Wsign-compare
  -Woverloaded-virtual -Wreorder -Wsign-conversion -Wunreachable-code
  -Wzero-as-null-pointer-constant -Wcast-align -Wno-implicit-fallthrough
  -Wno-maybe-uninitialized -Wno-missing-field-initializers
  -Wno-ignored-qualifiers -Wswitch-enum -Wredundant-decls -Wpedantic
  -Wno-strict-overflow -MD -MT
  extras/Build/juceaide/CMakeFiles/juceaide.dir/__/__/__/modules/juce_gui_basics/juce_gui_basics.cpp.o
  -MF
  extras/Build/juceaide/CMakeFiles/juceaide.dir/__/__/__/modules/juce_gui_basics/juce_gui_basics.cpp.o.d
  -o
  extras/Build/juceaide/CMakeFiles/juceaide.dir/__/__/__/modules/juce_gui_basics/juce_gui_basics.cpp.o
  -c
  /home/leo/aaa/source/libs/JUCE/modules/juce_gui_basics/juce_gui_basics.cpp

  Dans le fichier inclus depuis
  /home/leo/aaa/source/libs/JUCE/modules/juce_gui_basics/juce_gui_basics.cpp:46:


  
  /home/leo/aaa/source/libs/JUCE/modules/juce_gui_basics/juce_gui_basics.h:57:10:
  erreur fatale: juce_graphics/juce_graphics.h : No such file or directory

     57 | #include <juce_graphics/juce_graphics.h>
        |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

  compilation terminée.

  [3/8] Building CXX object
  extras/Build/juceaide/CMakeFiles/juceaide.dir/__/juce_build_tools/juce_build_tools.cpp.o


  FAILED:
  extras/Build/juceaide/CMakeFiles/juceaide.dir/__/juce_build_tools/juce_build_tools.cpp.o


  /nix/store/s5hkav7whndbfz0szshpb46h4idqdq9a-gcc-wrapper-10.3.0/bin/c++
  -DDEBUG=1 -DJUCE_DISABLE_JUCE_VERSION_PRINTING=1
  -DJUCE_GLOBAL_MODULE_SETTINGS_INCLUDED=1
  -DJUCE_MODULE_AVAILABLE_juce_build_tools=1
  -DJUCE_MODULE_AVAILABLE_juce_core=1
  -DJUCE_MODULE_AVAILABLE_juce_data_structures=1
  -DJUCE_MODULE_AVAILABLE_juce_events=1
  -DJUCE_MODULE_AVAILABLE_juce_graphics=1
  -DJUCE_MODULE_AVAILABLE_juce_gui_basics=1 -DJUCE_STANDALONE_APPLICATION=1
  -DJUCE_USE_CURL=0 -DLINUX=1 -D_DEBUG=1
  -I/home/leo/aaa/source/build/JUCE/tools/extras/Build/juceaide/juceaide_artefacts/JuceLibraryCode
  -I/home/leo/aaa/source/libs/JUCE/extras/Build
  -I/home/leo/aaa/source/libs/JUCE/modules -g -O0 -Wall -Wextra
  -Wstrict-aliasing -Wuninitialized -Wunused-parameter -Wsign-compare
  -Woverloaded-virtual -Wreorder -Wsign-conversion -Wunreachable-code
  -Wzero-as-null-pointer-constant -Wcast-align -Wno-implicit-fallthrough
  -Wno-maybe-uninitialized -Wno-missing-field-initializers
  -Wno-ignored-qualifiers -Wswitch-enum -Wredundant-decls -Wpedantic
  -Wno-strict-overflow -MD -MT
  extras/Build/juceaide/CMakeFiles/juceaide.dir/__/juce_build_tools/juce_build_tools.cpp.o
  -MF
  extras/Build/juceaide/CMakeFiles/juceaide.dir/__/juce_build_tools/juce_build_tools.cpp.o.d
  -o
  extras/Build/juceaide/CMakeFiles/juceaide.dir/__/juce_build_tools/juce_build_tools.cpp.o
  -c
  /home/leo/aaa/source/libs/JUCE/extras/Build/juce_build_tools/juce_build_tools.cpp


  Dans le fichier inclus depuis
  /home/leo/aaa/source/libs/JUCE/extras/Build/juce_build_tools/juce_build_tools.cpp:35:


  
  /home/leo/aaa/source/libs/JUCE/extras/Build/juce_build_tools/juce_build_tools.h:56:10:
  erreur fatale: juce_gui_basics/juce_gui_basics.h : No such file or
  directory

     56 | #include <juce_gui_basics/juce_gui_basics.h>
        |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

  compilation terminée.

  [4/8] Building CXX object
  extras/Build/juceaide/CMakeFiles/juceaide.dir/__/__/__/modules/juce_data_structures/juce_data_structures.cpp.o


  FAILED:
  extras/Build/juceaide/CMakeFiles/juceaide.dir/__/__/__/modules/juce_data_structures/juce_data_structures.cpp.o


  /nix/store/s5hkav7whndbfz0szshpb46h4idqdq9a-gcc-wrapper-10.3.0/bin/c++
  -DDEBUG=1 -DJUCE_DISABLE_JUCE_VERSION_PRINTING=1
  -DJUCE_GLOBAL_MODULE_SETTINGS_INCLUDED=1
  -DJUCE_MODULE_AVAILABLE_juce_build_tools=1
  -DJUCE_MODULE_AVAILABLE_juce_core=1
  -DJUCE_MODULE_AVAILABLE_juce_data_structures=1
  -DJUCE_MODULE_AVAILABLE_juce_events=1
  -DJUCE_MODULE_AVAILABLE_juce_graphics=1
  -DJUCE_MODULE_AVAILABLE_juce_gui_basics=1 -DJUCE_STANDALONE_APPLICATION=1
  -DJUCE_USE_CURL=0 -DLINUX=1 -D_DEBUG=1
  -I/home/leo/aaa/source/build/JUCE/tools/extras/Build/juceaide/juceaide_artefacts/JuceLibraryCode
  -I/home/leo/aaa/source/libs/JUCE/extras/Build
  -I/home/leo/aaa/source/libs/JUCE/modules -g -O0 -Wall -Wextra
  -Wstrict-aliasing -Wuninitialized -Wunused-parameter -Wsign-compare
  -Woverloaded-virtual -Wreorder -Wsign-conversion -Wunreachable-code
  -Wzero-as-null-pointer-constant -Wcast-align -Wno-implicit-fallthrough
  -Wno-maybe-uninitialized -Wno-missing-field-initializers
  -Wno-ignored-qualifiers -Wswitch-enum -Wredundant-decls -Wpedantic
  -Wno-strict-overflow -MD -MT
  extras/Build/juceaide/CMakeFiles/juceaide.dir/__/__/__/modules/juce_data_structures/juce_data_structures.cpp.o
  -MF
  extras/Build/juceaide/CMakeFiles/juceaide.dir/__/__/__/modules/juce_data_structures/juce_data_structures.cpp.o.d
  -o
  extras/Build/juceaide/CMakeFiles/juceaide.dir/__/__/__/modules/juce_data_structures/juce_data_structures.cpp.o
  -c
  /home/leo/aaa/source/libs/JUCE/modules/juce_data_structures/juce_data_structures.cpp


  Dans le fichier inclus depuis
  /home/leo/aaa/source/libs/JUCE/modules/juce_data_structures/juce_data_structures.cpp:35:


  
  /home/leo/aaa/source/libs/JUCE/modules/juce_data_structures/juce_data_structures.h:56:10:
  erreur fatale: juce_events/juce_events.h : No such file or directory

     56 | #include <juce_events/juce_events.h>
        |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~

  compilation terminée.

  [5/8] Building CXX object
  extras/Build/juceaide/CMakeFiles/juceaide.dir/__/__/__/modules/juce_graphics/juce_graphics.cpp.o


  FAILED:
  extras/Build/juceaide/CMakeFiles/juceaide.dir/__/__/__/modules/juce_graphics/juce_graphics.cpp.o


  /nix/store/s5hkav7whndbfz0szshpb46h4idqdq9a-gcc-wrapper-10.3.0/bin/c++
  -DDEBUG=1 -DJUCE_DISABLE_JUCE_VERSION_PRINTING=1
  -DJUCE_GLOBAL_MODULE_SETTINGS_INCLUDED=1
  -DJUCE_MODULE_AVAILABLE_juce_build_tools=1
  -DJUCE_MODULE_AVAILABLE_juce_core=1
  -DJUCE_MODULE_AVAILABLE_juce_data_structures=1
  -DJUCE_MODULE_AVAILABLE_juce_events=1
  -DJUCE_MODULE_AVAILABLE_juce_graphics=1
  -DJUCE_MODULE_AVAILABLE_juce_gui_basics=1 -DJUCE_STANDALONE_APPLICATION=1
  -DJUCE_USE_CURL=0 -DLINUX=1 -D_DEBUG=1
  -I/home/leo/aaa/source/build/JUCE/tools/extras/Build/juceaide/juceaide_artefacts/JuceLibraryCode
  -I/home/leo/aaa/source/libs/JUCE/extras/Build
  -I/home/leo/aaa/source/libs/JUCE/modules -g -O0 -Wall -Wextra
  -Wstrict-aliasing -Wuninitialized -Wunused-parameter -Wsign-compare
  -Woverloaded-virtual -Wreorder -Wsign-conversion -Wunreachable-code
  -Wzero-as-null-pointer-constant -Wcast-align -Wno-implicit-fallthrough
  -Wno-maybe-uninitialized -Wno-missing-field-initializers
  -Wno-ignored-qualifiers -Wswitch-enum -Wredundant-decls -Wpedantic
  -Wno-strict-overflow -MD -MT
  extras/Build/juceaide/CMakeFiles/juceaide.dir/__/__/__/modules/juce_graphics/juce_graphics.cpp.o
  -MF
  extras/Build/juceaide/CMakeFiles/juceaide.dir/__/__/__/modules/juce_graphics/juce_graphics.cpp.o.d
  -o
  extras/Build/juceaide/CMakeFiles/juceaide.dir/__/__/__/modules/juce_graphics/juce_graphics.cpp.o
  -c /home/leo/aaa/source/libs/JUCE/modules/juce_graphics/juce_graphics.cpp

  Dans le fichier inclus depuis
  /home/leo/aaa/source/libs/JUCE/modules/juce_graphics/juce_graphics.cpp:41:

  
  /home/leo/aaa/source/libs/JUCE/modules/juce_graphics/juce_graphics.h:58:10:
  erreur fatale: juce_core/juce_core.h : No such file or directory

     58 | #include <juce_core/juce_core.h>
        |          ^~~~~~~~~~~~~~~~~~~~~~~

  compilation terminée.

  [6/8] Building CXX object
  extras/Build/juceaide/CMakeFiles/juceaide.dir/Main.cpp.o

  FAILED: extras/Build/juceaide/CMakeFiles/juceaide.dir/Main.cpp.o

  /nix/store/s5hkav7whndbfz0szshpb46h4idqdq9a-gcc-wrapper-10.3.0/bin/c++
  -DDEBUG=1 -DJUCE_DISABLE_JUCE_VERSION_PRINTING=1
  -DJUCE_GLOBAL_MODULE_SETTINGS_INCLUDED=1
  -DJUCE_MODULE_AVAILABLE_juce_build_tools=1
  -DJUCE_MODULE_AVAILABLE_juce_core=1
  -DJUCE_MODULE_AVAILABLE_juce_data_structures=1
  -DJUCE_MODULE_AVAILABLE_juce_events=1
  -DJUCE_MODULE_AVAILABLE_juce_graphics=1
  -DJUCE_MODULE_AVAILABLE_juce_gui_basics=1 -DJUCE_STANDALONE_APPLICATION=1
  -DJUCE_USE_CURL=0 -DLINUX=1 -D_DEBUG=1
  -I/home/leo/aaa/source/build/JUCE/tools/extras/Build/juceaide/juceaide_artefacts/JuceLibraryCode
  -I/home/leo/aaa/source/libs/JUCE/extras/Build
  -I/home/leo/aaa/source/libs/JUCE/modules -g -O0 -Wall -Wextra
  -Wstrict-aliasing -Wuninitialized -Wunused-parameter -Wsign-compare
  -Woverloaded-virtual -Wreorder -Wsign-conversion -Wunreachable-code
  -Wzero-as-null-pointer-constant -Wcast-align -Wno-implicit-fallthrough
  -Wno-maybe-uninitialized -Wno-missing-field-initializers
  -Wno-ignored-qualifiers -Wswitch-enum -Wredundant-decls -Wpedantic
  -Wno-strict-overflow -MD -MT
  extras/Build/juceaide/CMakeFiles/juceaide.dir/Main.cpp.o -MF
  extras/Build/juceaide/CMakeFiles/juceaide.dir/Main.cpp.o.d -o
  extras/Build/juceaide/CMakeFiles/juceaide.dir/Main.cpp.o -c
  /home/leo/aaa/source/libs/JUCE/extras/Build/juceaide/Main.cpp

  /home/leo/aaa/source/libs/JUCE/extras/Build/juceaide/Main.cpp:26:10: erreur
  fatale: juce_build_tools/juce_build_tools.h : No such file or directory

     26 | #include <juce_build_tools/juce_build_tools.h>
        |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

  compilation terminée.

  [7/8] Building CXX object
  extras/Build/juceaide/CMakeFiles/juceaide.dir/__/__/__/modules/juce_core/juce_core.cpp.o


  Dans le fichier inclus depuis
  /nix/store/f1r94qx7a8m8iz7fxvlq655gbawql7xf-glibc-2.33-50-dev/include/arpa/inet.h:21,


                   depuis /home/leo/aaa/source/libs/JUCE/modules/juce_core/native/juce_BasicNativeHeaders.h:224,
                   depuis /home/leo/aaa/source/libs/JUCE/modules/juce_core/juce_core.h:197,
                   depuis /home/leo/aaa/source/libs/JUCE/modules/juce_core/juce_core.cpp:37:

  
  /nix/store/f1r94qx7a8m8iz7fxvlq655gbawql7xf-glibc-2.33-50-dev/include/features.h:397:4:
  attention: #warning _FORTIFY_SOURCE requires compiling with optimization
  (-O) [-Wcpp]

    397 | #  warning _FORTIFY_SOURCE requires compiling with optimization (-O)
        |    ^~~~~~~

  ninja: build stopped: subcommand failed.



-- Configuring incomplete, errors occurred!
See also "/home/leo/aaa/source/build/CMakeFiles/CMakeOutput.log".
building
build flags: -j8 -l8
ninja: error: loading 'build.ninja': No such file or directory
glibPreInstallPhase
glibPreInstallPhase
installing
install flags: install
ninja: error: loading 'build.ninja': No such file or directory

Builder called die: Cannot wrap '/tmp/out/bin/BespokeSynth' because it is not an executable file
Backtrace:
4 assertExecutable /nix/store/86jcaqj8fsf45b0py66fcdi3rfyz47sg-hook/nix-support/setup-hook
5 wrapProgram /nix/store/86jcaqj8fsf45b0py66fcdi3rfyz47sg-hook/nix-support/setup-hook
1 _callImplicitHook /nix/store/qcq1y0nfxv8za7w6c682s93gk87r2xy1-stdenv-linux/setup
1 _eval /nix/store/qcq1y0nfxv8za7w6c682s93gk87r2xy1-stdenv-linux/setup
10 runHook /nix/store/qcq1y0nfxv8za7w6c682s93gk87r2xy1-stdenv-linux/setup
13 ninjaInstallPhase /nix/store/p8whi7cjwajq5x1rdl8fcxfhgi7a0v0r-ninja-1.10.2/nix-support/setup-hook
1 genericBuild /nix/store/qcq1y0nfxv8za7w6c682s93gk87r2xy1-stdenv-linux/setup

exit

[leo@bestos:~/aaa]$ mkdir /tmp/bbb

[leo@bestos:~/aaa]$ cp *.nix /tmp/bbb

[leo@bestos:~/aaa]$ ls -al
total 59
drwxr-xr-x  3 leo users    5 nov.   5 11:05 .
drwx------ 79 leo users  128 nov.   5 11:02 ..
-rw-r--r--  1 leo users   69 nov.   5 11:02 default.nix
-rw-r--r--  1 leo users 2369 nov.   5 11:02 derivation.nix
drwxr-xr-x 10 leo users   22 nov.   5 11:05 source

[leo@bestos:~/aaa]$ cd /tmp/bbb

[leo@bestos:/tmp/bbb]$ ls -al
total 50
drwxr-xr-x  2 leo  users    4 nov.   5 11:06 .
drwxrwxrwt 43 root root    69 nov.   5 11:06 ..
-rw-r--r--  1 leo  users   69 nov.   5 11:06 default.nix
-rw-r--r--  1 leo  users 2369 nov.   5 11:06 derivation.nix

[leo@bestos:/tmp/bbb]$ nix-shell

[nix-shell:/tmp/bbb]$ export out=/tmp/out

[nix-shell:/tmp/bbb]$ source $stdenv/setup

[nix-shell:/tmp/bbb]$ set +e

[nix-shell:/tmp/bbb]$ genericBuild
unpacking sources
unpacking source archive /nix/store/3sqpiq0vz84vy5kqzc4bl3pvh22vpni1-source
source root is source
patching sources
configuring
fixing cmake files...
cmake flags: -GNinja -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DCMAKE_SKIP_BUILD_RPATH=ON -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/tmp/out/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/tmp/out/libexec -DCMAKE_INSTALL_LIBDIR=/tmp/out/lib -DCMAKE_INSTALL_DOCDIR=/tmp/out/share/doc/BespokeSynth -DCMAKE_INSTALL_INFODIR=/tmp/out/share/info -DCMAKE_INSTALL_MANDIR=/tmp/out/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/tmp/out/include -DCMAKE_INSTALL_INCLUDEDIR=/tmp/out/include -DCMAKE_INSTALL_SBINDIR=/tmp/out/sbin -DCMAKE_INSTALL_BINDIR=/tmp/out/bin -DCMAKE_INSTALL_NAME_DIR=/tmp/out/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/a4mmjm3bblxwp8h53bcfx3dly80ib0ba-binutils-2.35.1/bin/strip -DCMAKE_RANLIB=/nix/store/a4mmjm3bblxwp8h53bcfx3dly80ib0ba-binutils-2.35.1/bin/ranlib -DCMAKE_AR=/nix/store/a4mmjm3bblxwp8h53bcfx3dly80ib0ba-binutils-2.35.1/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/v4xazq2vi8mmzf69ina8xq6jd1blq1jw-bespokesynth-1.0.0-4a74e80 -DBESPOKE_VST2_SDK_LOCATION=/nix/store/ffs9q6pdh8qxa6b028jdxvkd3jmrsmmp-vstsdk3610_11_06_2018_build_37/VST2_SDK -DCMAKE_BUILD_TYPE=Release 
-- The C compiler identification is GNU 10.3.0
-- The CXX compiler identification is GNU 10.3.0
-- The ASM compiler identification is GNU
-- Found assembler: /nix/store/s5hkav7whndbfz0szshpb46h4idqdq9a-gcc-wrapper-10.3.0/bin/gcc
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/s5hkav7whndbfz0szshpb46h4idqdq9a-gcc-wrapper-10.3.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/s5hkav7whndbfz0szshpb46h4idqdq9a-gcc-wrapper-10.3.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Build Type: Release
-- Targeting 64 bit configuration
-- Found Python: /nix/store/97w52ckcjnfiz89h3lh7zf1kysgfm2s8-python3-3.9.6/bin/python3.9 (found version "3.9.6") found components: Interpreter Development Development.Module Development.Embed 
-- Python version: 3.9.6
-- Python executable: /nix/store/97w52ckcjnfiz89h3lh7zf1kysgfm2s8-python3-3.9.6/bin/python3.9
-- Python library: /nix/store/97w52ckcjnfiz89h3lh7zf1kysgfm2s8-python3-3.9.6/lib/libpython3.9.so
-- Using JUCE from /tmp/bbb/source/libs/JUCE
-- Found PkgConfig: pkg-config (found version "0.29.2") 
-- Checking for module 'alsa'
--   Found alsa, version 1.2.5.1
-- Checking for module 'freetype2'
--   Found freetype2, version 24.0.18
-- Checking for module 'libcurl'
--   Found libcurl, version 7.76.1
-- Checking for modules 'webkit2gtk-4.0;gtk+-x11-3.0'
--   Found webkit2gtk-4.0, version 2.34.1
--   Found gtk+-x11-3.0, version 3.24.30
Package mount was not found in the pkg-config search path.
Perhaps you should add the directory containing `mount.pc'
to the PKG_CONFIG_PATH environment variable
Package 'mount', required by 'gio-2.0', not found
Package mount was not found in the pkg-config search path.
Perhaps you should add the directory containing `mount.pc'
to the PKG_CONFIG_PATH environment variable
Package 'mount', required by 'gio-2.0', not found
Package mount was not found in the pkg-config search path.
Perhaps you should add the directory containing `mount.pc'
to the PKG_CONFIG_PATH environment variable
Package 'mount', required by 'gio-2.0', not found
Package mount was not found in the pkg-config search path.
Perhaps you should add the directory containing `mount.pc'
to the PKG_CONFIG_PATH environment variable
Package 'mount', required by 'gio-2.0', not found
-- Configuring juceaide
-- Building juceaide
-- Exporting juceaide
-- Enabling VST2 - caution, non FOSS build
-- 3Dconnexion SpaceMouse support disabled
-- PlayStation Move support disabled
-- Checking for module 'libusb-1.0'
--   Found libusb-1.0, version 1.0.24
-- Ableton Push 2 support enabled
-- pybind11 v2.8.0 dev2
-- Performing Test HAS_FLTO
-- Performing Test HAS_FLTO - Success
-- Configuring done
-- Generating done
CMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_POLICY_DEFAULT_CMP0025


-- Build files have been written to: /tmp/bbb/source/build
building
build flags: -j8 -l8
[0/2] Re-checking globbed directories...
[6/362] Building CXX object libs/push2/CMakeFiles/push2.dir/Result.cpp.o^C
ninja: build stopped: interrupted by user.
glibPreInstallPhase
glibPreInstallPhase
installing
install flags: install
[0/2] Re-checking globbed directories...
[1/357] Building C object libs/xwax/CMakeFiles/xwax.dir/src/timecoder.c.o^C
ninja: build stopped: interrupted by user.

Builder called die: Cannot wrap '/tmp/out/bin/BespokeSynth' because it is not an executable file
Backtrace:
4 assertExecutable /nix/store/86jcaqj8fsf45b0py66fcdi3rfyz47sg-hook/nix-support/setup-hook
5 wrapProgram /nix/store/86jcaqj8fsf45b0py66fcdi3rfyz47sg-hook/nix-support/setup-hook
1 _callImplicitHook /nix/store/qcq1y0nfxv8za7w6c682s93gk87r2xy1-stdenv-linux/setup
1 _eval /nix/store/qcq1y0nfxv8za7w6c682s93gk87r2xy1-stdenv-linux/setup
10 runHook /nix/store/qcq1y0nfxv8za7w6c682s93gk87r2xy1-stdenv-linux/setup
13 ninjaInstallPhase /nix/store/p8whi7cjwajq5x1rdl8fcxfhgi7a0v0r-ninja-1.10.2/nix-support/setup-hook
1 genericBuild /nix/store/qcq1y0nfxv8za7w6c682s93gk87r2xy1-stdenv-linux/setup

exit

[leo@bestos:/tmp/bbb]$ env > /tmp/env
env_aaa   env-vars  

[leo@bestos:/tmp/bbb]$ env > /tmp/env_bbb

[leo@bestos:/tmp/bbb]$ diff /tmp/env_aaa /tmp/env_bbb
26c26
< PWD=/home/leo/aaa
---
> PWD=/tmp/bbb
91c91
< OLDPWD=/tmp/ooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooo
---
> OLDPWD=/home/leo/aaa
```
