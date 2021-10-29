From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: arrow-cpp is broken
Date: Fri, 29 Oct 2021 05:11:31 +0000
Message-ID: <143563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143563
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that all of a sudden a few dependencies are missing to `arrow-cpp`. As a start, I found the need to add `openssl`. The problem is with `libevent` which also makes the impression it's needed:

```
CMake Error at /nix/store/m33sn6h5kgfbk3z4avwmgxam1dny07i0-cmake-3.21.2/share/cmake-3.21/Modules/CMakeFindDependencyMacro.cmake:47 (find_package):
  By not providing "FindLibevent.cmake" in CMAKE_MODULE_PATH this project has
  asked CMake to find a package configuration file provided by "Libevent",
  but CMake did not find one.

  Could not find a package configuration file provided by "Libevent" with any
  of the following names:

    LibeventConfig.cmake
    libevent-config.cmake

  Add the installation prefix of "Libevent" to CMAKE_PREFIX_PATH or set
  "Libevent_DIR" to a directory containing one of the above files.  If
  "Libevent" provides a separate development package or SDK, be sure it has
  been installed.
Call Stack (most recent call first):
  /nix/store/pqw4n75kz23qgi11nims4l0yqvdkjlhg-thrift-0.15.0/lib/cmake/thrift/ThriftConfig.cmake:84 (find_dependency)
  cmake_modules/ThirdpartyToolchain.cmake:235 (find_package)
  cmake_modules/ThirdpartyToolchain.cmake:1311 (resolve_dependency)
  CMakeLists.txt:515 (include)
```

But our build of `libevent` doesn't provide cmake files. Building `libevent` with cmake instead of autoconf might help, but they don't use the cmake module `GNUInstallDirs` there which makes the transition harder.

cc @tobim @veprbl (maintainers) and @cpcloud .

---
GitHub: https://github.com/NixOS/nixpkgs/issues/143563
