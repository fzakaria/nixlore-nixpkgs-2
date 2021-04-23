From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Orbit
Date: Fri, 23 Apr 2021 15:49:37 +0000
Message-ID: <94555.c825750017@nixpkgs.nixlore.dev>
In-Reply-To: <94555@nixpkgs.nixlore.dev>
References: <94555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94555#issuecomment-825750017
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In other words: "package request - a conan wrapper"?

how would that work?

> Can it be built without Conan anyway?

we would need to port the logic from https://github.com/google/orbit/blob/main/conanfile.py

rather fill conan's local cache in `/build/.conan/data/` with the required packages ... ?

the conan algorithm looks like this
1\. get dependencies list from `orbit/conanfile.py` (def requirements)

2. get the exact versions from `orbit/third_party/conan/lockfiles/base.lock`
for example: the dependency `abseil/20200923` is resolved to `abseil/20200923.3#b2d602ea9f45c5bb738956d0f7aafa3d`

3\. choose an api server from `orbit/third_party/conan/configs/linux/remotes.txt`

4. download conan_export.tgz
from `https://conan.bintray.com/v2/conans/abseil/20200923.3/_/_/revisions/b2d602ea9f45c5bb738956d0f7aafa3d/files/conan_export.tgz`
to `$HOME/.conan/data/abseil/20200923.3/_/_/dl/export/`

5. download conanmanifest.txt and conanfile.py
from `https://conan.bintray.com/v2/conans/abseil/20200923.3/_/_/revisions/b2d602ea9f45c5bb738956d0f7aafa3d/files/conanmanifest.txt` (etc.)
to `$HOME/.conan/data/abseil/20200923.3/_/_/export/`

6. write some metadata to $HOME/.conan/data/abseil/20200923.3/_/_/export/conandata.yml
```yml
sources:
  '20200923.3':
    sha256: ebe2ad1480d27383e4bf4211e2ca2ef312d5e6a09eba869fd2e8a5c5d553ded2
    url: https://github.com/abseil/abseil-cpp/archive/20200923.3.tar.gz
```
`ebe2ad14...` is the checksum of `20200923.3.tar.gz`

7. write more metadata to /home/user/.conan/data/abseil/20200923.3/_/_/metadata.json
```json
{
  "recipe": {
    "revision": "b2d602ea9f45c5bb738956d0f7aafa3d",
    "remote": "conan-center",
    "properties": {},
    "checksums": {
      "conan_export.tgz": {
        "md5": "8a0c57a283c2ab579e676b2bc2ee6565",
        "sha1": "51776f21a4bc3ed9177d8663e24907efe3583ea7"
      },
      "conanmanifest.txt": {
        "md5": "a4997bb29975190163371a3f81543159",
        "sha1": "debdb80c399f5f5d4a33b60bc2a80bddc982e42f"
      },
      "conanfile.py": {
        "md5": "74addcc109f4e606abf57d75590d4540",
        "sha1": "a7afe538be9b315a4db92a9d7ea22921584531b8"
      }
    }
  },
  "packages": {}
}
```
a small conan lockfile parser
```bash
#!/usr/bin/env bash

lockfileUrl='https://raw.githubusercontent.com/google/orbit/044219d37c9063e2181280b6bcaacf80260acd58/third_party/conan/lockfiles/base.lock'

[ -e conan-lockfile.json ] || curl -o conan-lockfile.json "$lockfileUrl"

cat conan-lockfile.json | jq -r '.graph_lock.nodes[].ref' | tail -n+2 | while read ref
do
  pkg=$(echo $ref | cut -d'#' -f1)
  rev=$(echo $ref | cut -d'#' -f2)
  echo pkg = $pkg + rev = $rev
done
```
useless draft: google-orbit/default.nix
```nix
# https://github.com/NixOS/nixpkgs/issues/94555 # request orbit

/*
dependencies:

We detected you're not on a debian-based system. Orbit requires some system
packages to be installed. Please make sure that you have those installed.
Here are Debian package names: build-essential libglu1-mesa-dev mesa-common-dev libxmu-dev libxi-dev libopengl0 qtbase5-dev qtwebengine5-dev libqt5webchannel5-dev libqt5websockets5-dev libxxf86vm-dev python3-pip.
*/

{ fetchFromGitHub
, cmake
, stdenv
, lib
, getopt
, which
# TODO ...
# dependencies are defined in `def requirements(self):` in https://github.com/google/orbit/blob/main/conanfile.py#L72
#Threads
, xxHash
#multicore
#concurrentqueue
#gte
#oqpi
#OpenGL
, qt5Full
#Qt5.Core
#Qt5.Network
#Qt5.Test
#Qt5.Widgets
, qt5
#, qt5.qtwebengine
#Qt5.WebEngineWidgets
#, qt5.qtwebsockets
#, qt5.qtwebchannel
#qtpropertybrowser
#Filesystem
, vulkan-validation-layers
, mesa
, xorg
#, python38
, conan
#, abseil-cpp # not used by conan: abseil/20200923.3: Not found in local cache, looking in remotes...
}:
let
  nixpkgs-2021-04-23 = import (fetchTarball {
    url = "https://github.com/NixOS/nixpkgs/archive/638936f65785aaebfb96990604b984d0eb0bfedd.tar.gz";
    sha256 = "08hw2xhmlyb5a2pqwzlid9nif8i9adcgyimz29a7gsjbm7h0mvwh";
  }) {};

  vulkan-validation-layers = nixpkgs-2021-04-23.vulkan-validation-layers;
  # we need https://github.com/NixOS/nixpkgs/pull/106085
  # otherwise: vulkan-validation-layers-1.2.131.2/nix-support/setup-hook: line 1: XDG_DATA_DIRS: unbound variable
  # TODO is this package used by conan anyway...?

  conan = nixpkgs-2021-04-23.conan;
  # otherwise: Please manually update conan to at least version 1.32.
in
stdenv.mkDerivation rec {
  pname = "google-orbit";
  #version = "1.0.2"; # v1.0.2 is too old
  version = "git-2021-04-23";

  nativeBuildInputs = [
    #python38
    conan
    getopt
    which
  ];

  # TODO ...
  # dependencies are defined in `def requirements(self):` in https://github.com/google/orbit/blob/main/conanfile.py#L72
  buildInputs = [
    #Threads
    xxHash
    #multicore
    #concurrentqueue
    #gte
    #oqpi
    mesa #OpenGL
    qt5Full # You will need at least version 5.12.4 of Qt. The point release is important because it resolves a known issue.
    # https://bugreports.qt.io/browse/QTBUG-69683
    #Qt5.Core
    #Qt5.Network
    #Qt5.Test
    #Qt5.Widgets
    qt5.qtwebengine
    #Qt5.WebEngineWidgets
    qt5.qtwebsockets
    qt5.qtwebchannel
    #qtpropertybrowser
    #Filesystem
    vulkan-validation-layers
    #abseil-cpp # not used by conan: abseil/20200923.3: Not found in local cache, looking in remotes...
  ];

  sourceRoot = "source";

  src = fetchFromGitHub {
    repo = "orbit";
    owner = "google";
    #rev = "v${version}"; # v1.0.2 is too old
    rev = "044219d37c9063e2181280b6bcaacf80260acd58";
    sha256 = "0xznz0h7bcck7ygagx7n95prxgz66s1m98kp2n8zrj0j6dckimfc";
    name = "source"; # TODO verify
  };

  patchPhase = ''
    patchShebangs ./
  '';

  # fix: Conan detected a GCC version > 5 but has adjusted the 'compiler.libcxx' setting to 'libstdc++' for backwards compatibility.
  # TODO minimize. we only need to set compiler.libcxx=libstdc++11
  # where to get default config for conan?
  # if we only write compiler.libcxx=libstdc++11 to /build/.conan/profiles, then the other config values are missing
  preBuild = ''
    mkdir -p /build/.conan/profiles
    cat >/build/.conan/profiles/default <<EOF
    [settings]
    os=Linux
    os_build=Linux
    arch=x86_64
    arch_build=x86_64
    compiler=gcc
    compiler.version=9
    #compiler.libcxx=libstdc++
    compiler.libcxx=libstdc++11
    build_type=Release
    [options]
    [build_requires]
    [env]
    EOF
  '';

  buildPhase = ''
    runHook preBuild

    # conan will create $HOME/.conan/conan.conf and $HOME/.conan/version.txt
    # https://github.com/NixOS/nixpkgs/issues/16144
    export HOME=$TMP

    ./bootstrap-orbit.sh

    runHook postBuild
  '';

  meta = with lib; {
    description = "C/C++ Performance Profiler";
    homepage = "https://github.com/google/orbit";
    license = licenses.bsd2;
    platforms = platforms.linux;
  };
}
```
another useless draft: google-orbit/default.nix
```nix
# https://github.com/NixOS/nixpkgs/issues/94555 # request orbit

/*
dependencies:

We detected you're not on a debian-based system. Orbit requires some system
packages to be installed. Please make sure that you have those installed.
Here are Debian package names: build-essential libglu1-mesa-dev mesa-common-dev libxmu-dev libxi-dev libopengl0 qtbase5-dev qtwebengine5-dev libqt5webchannel5-dev libqt5websockets5-dev libxxf86vm-dev python3-pip.
*/

{ fetchFromGitHub
, cmake
, stdenv
, lib
, getopt
, which
# TODO ...
# dependencies are defined in `def requirements(self):` in https://github.com/google/orbit/blob/main/conanfile.py#L72
#Threads
, xxHash
#multicore
#concurrentqueue
#gte
#oqpi
#OpenGL
, qt5Full
#Qt5.Core
#Qt5.Network
#Qt5.Test
#Qt5.Widgets
, qt5
#, qt5.qtwebengine
#Qt5.WebEngineWidgets
#, qt5.qtwebsockets
#, qt5.qtwebchannel
#qtpropertybrowser
#Filesystem
, vulkan-validation-layers
, mesa
, xorg
, python38
, conan
, abseil-cpp # not used by conan: abseil/20200923.3: Not found in local cache, looking in remotes...
}:
let
  nixpkgs-2021-04-23 = import (fetchTarball {
    url = "https://github.com/NixOS/nixpkgs/archive/638936f65785aaebfb96990604b984d0eb0bfedd.tar.gz";
    sha256 = "08hw2xhmlyb5a2pqwzlid9nif8i9adcgyimz29a7gsjbm7h0mvwh";
  }) {};

  vulkan-validation-layers = nixpkgs-2021-04-23.vulkan-validation-layers;
  # we need https://github.com/NixOS/nixpkgs/pull/106085
  # otherwise: vulkan-validation-layers-1.2.131.2/nix-support/setup-hook: line 1: XDG_DATA_DIRS: unbound variable
  # TODO is this package used by conan anyway...?

  conan = nixpkgs-2021-04-23.conan;
  # otherwise: Please manually update conan to at least version 1.32.
in
stdenv.mkDerivation rec {
  pname = "google-orbit";
  #version = "1.0.2"; # v1.0.2 is too old
  version = "git-2021-04-23";

  nativeBuildInputs = [
    cmake
  ];

  # TODO ...
  # dependencies are defined in `def requirements(self):` in https://github.com/google/orbit/blob/main/conanfile.py#L72
  buildInputs = [
    #Threads
    xxHash
    #multicore
    #concurrentqueue
    #gte
    #oqpi
    mesa #OpenGL
    qt5Full # You will need at least version 5.12.4 of Qt. The point release is important because it resolves a known issue.
    # https://bugreports.qt.io/browse/QTBUG-69683
    #Qt5.Core
    #Qt5.Network
    #Qt5.Test
    #Qt5.Widgets
    qt5.qtwebengine
    #Qt5.WebEngineWidgets
    qt5.qtwebsockets
    qt5.qtwebchannel
    #qtpropertybrowser
    #Filesystem
    vulkan-validation-layers
    abseil-cpp # not used by conan: abseil/20200923.3: Not found in local cache, looking in remotes...
    python38
  ];

  sourceRoot = "source";

  src = fetchFromGitHub {
    repo = "orbit";
    owner = "google";
    #rev = "v${version}"; # v1.0.2 is too old
    rev = "044219d37c9063e2181280b6bcaacf80260acd58";
    sha256 = "0xznz0h7bcck7ygagx7n95prxgz66s1m98kp2n8zrj0j6dckimfc";
    name = "source"; # TODO verify
  };

  patchPhase = ''
    patchShebangs ./
    sed -i.bak 's|^include($'"{CMAKE_BINARY_DIR}/conanbuildinfo_multi.cmake)$|##\0|; s|^conan_basic_setup(TARGETS)$|##\0|" CMakeLists.txt
    diff -u CMakeLists.txt.bak CMakeLists.txt || true # TODO why exit 1
  '';

  meta = with lib; {
    description = "C/C++ Performance Profiler";
    homepage = "https://github.com/google/orbit";
    license = licenses.bsd2;
    platforms = platforms.linux;
  };
}
```
when i remove conan from CMakeLists.txt
= when i remove
```
include(${CMAKE_BINARY_DIR}/conanbuildinfo_multi.cmake)
conan_basic_setup(TARGETS)
```
then `nix-build -E 'with import <nixpkgs> { }; callPackage ./default.nix { }'` says a million
```
CMake Error at src/CrashHandler/CMakeLists.txt:9 (add_library):
  Target "CrashHandler" links to target "CONAN_PKG::abseil" but the target
  was not found.  Perhaps a find_package() call is missing for an IMPORTED
  target, or an ALIAS target is missing?
```
