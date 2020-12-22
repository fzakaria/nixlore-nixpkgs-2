From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?libsolve_cannot_be_found_by_CMake=E2=80=99s_find=5Fpackage?=
Date: Tue, 22 Dec 2020 23:38:46 +0000
Message-ID: <107430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107430
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to build `libdnf` in `libdnf` or `rpm-ostree` package fails without manually copying `${libsolv}/share/cmake/Modules/FindLibSolv.cmake` to a directory added to `${CMAKE_MODULE_PATH}` in the CMake build script.

I verified that `${libsolv}` is in `CMAKE_PREFIX_PATH` and tried to move the `FindLibSolv.cmake` inside `libsolv` package to match various paths listed in https://cmake.org/cmake/help/latest/command/find_package.html#search-procedure but still could not make CMake find it, not even in the simplified example:
```nix
with import <nixpkgs> { };
with pkgs;

let
  testSrc = writeText "CMakeLists.txt" ''
    project(libdnf C CXX)
    # Uncommenting makes it found.
    # set(CMAKE_MODULE_PATH ${libsolv}/share/cmake/Modules)
    include(FindPackageHandleStandardArgs)
    find_package(LibSolv 0.6.30 REQUIRED COMPONENTS ext)
    file(TOUCH ''${CMAKE_INSTALL_PREFIX})
  '';
in runCommandCC "cmake-find-test" {
    buildInputs = [ cmake libsolv ];
  } ''
    cp ${testSrc} CMakeLists.txt
    cmake . -DCMAKE_INSTALL_PREFIX=$out
  ''
```
```cmake
CMake Error at CMakeLists.txt:5 (find_package):
  By not providing "FindLibSolv.cmake" in CMAKE_MODULE_PATH this project has
  asked CMake to find a package configuration file provided by "LibSolv", but
  CMake did not find one.

  Could not find a package configuration file provided by "LibSolv"
  (requested version 0.6.30) with any of the following names:

    LibSolvConfig.cmake
    libsolv-config.cmake

  Add the installation prefix of "LibSolv" to CMAKE_PREFIX_PATH or set
  "LibSolv_DIR" to a directory containing one of the above files.  If
  "LibSolv" provides a separate development package or SDK, be sure it has
  been installed.
```
Upstream issue: https://github.com/rpm-software-management/libdnf/issues/113

---
GitHub: https://github.com/NixOS/nixpkgs/issues/107430
