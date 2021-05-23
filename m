From: "tfmoraes" <tfmoraes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Neovim-qt-unwrapped is not compiling
Date: Sun, 23 May 2021 21:37:56 +0000
Message-ID: <124198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124198
X-GitHub-Login: tfmoraes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
```bash
$ nix log /nix/store/f5fcsfkh3vq0pgyklhxzkrcf2mi0rxla-neovim-qt-unwrapped-0.2.16.1.drv
Neovim-qt-unwrapped is not compiling. This is the error:

@nix { "action": "setPhase", "phase": "qtPreHook" }
qtPreHook
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/f6vybl3nsl97xcr31wp0mg3b2xqvb34n-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DCMAKE_SKIP_BUILD_RPATH=ON -DCMAKE_INSTALL_LOCALEDIR=/nix/store/3kdwjplipcvhqlm6mgyffy1465sbrg9r-neovim-qt-unwrapped-0.2.16.1/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/3kdwjplipcvhqlm6mgyffy1465sbrg9r-neovim-qt-unwrapped-0.2.16.1/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/3kdwjplipcvhqlm6mgyffy1465sbrg9r-neovim-qt-unwrapped-0.2.16.1/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/3kdwjplipcvhqlm6mgyffy1465sbrg9r-neovim-qt-unwrapped-0.2.16.1/share/doc/neovim-qt -DCMAKE_INSTALL_INFODIR=/nix/store/3kdwjplipcvhqlm6mgyffy1465sbrg9r-neovim-qt-unwrapped-0.2.16.1/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/3kdwjplipcvhqlm6mgyffy1465sbrg9r-neovim-qt-unwrapped-0.2.16.1/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/3kdwjplipcvhqlm6mgyffy1465sbrg9r-neovim-qt-unwrapped-0.2.16.1/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/3kdwjplipcvhqlm6mgyffy1465sbrg9r-neovim-qt-unwrapped-0.2.16.1/include -DCMAKE_INSTALL_SBINDIR=/nix/store/3kdwjplipcvhqlm6mgyffy1465sbrg9r-neovim-qt-unwrapped-0.2.16.1/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/3kdwjplipcvhqlm6mgyffy1465sbrg9r-neovim-qt-unwrapped-0.2.16.1/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/3kdwjplipcvhqlm6mgyffy1465sbrg9r-neovim-qt-unwrapped-0.2.16.1/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/7m6p435s1c9ysfs266n9ppfw9zkii697-binutils-2.35.1/bin/strip -DCMAKE_RANLIB=/nix/store/7m6p435s1c9ysfs266n9ppfw9zkii697-binutils-2.35.1/bin/ranlib -DCMAKE_AR=/nix/store/7m6p435s1c9ysfs266n9ppfw9zkii697-binutils-2.35.1/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/3kdwjplipcvhqlm6mgyffy1465sbrg9r-neovim-qt-unwrapped-0.2.16.1 -DUSE_SYSTEM_MSGPACK=1 -DENABLE_TESTS=0 
CMake Deprecation Warning at CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake < 2.8.12 will be removed from a future version of
  CMake.

  Update the VERSION argument <min> value or use a ...<max> suffix to tell
  CMake that the project does not need compatibility with older versions.


-- The C compiler identification is GNU 10.3.0
-- The CXX compiler identification is GNU 10.3.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - failed
-- Check for working C compiler: /nix/store/jabh25wi8r7v2gpkfyhvm9jaxpzgw73x-gcc-wrapper-10.3.0/bin/gcc
-- Check for working C compiler: /nix/store/jabh25wi8r7v2gpkfyhvm9jaxpzgw73x-gcc-wrapper-10.3.0/bin/gcc - broken
CMake Error at /nix/store/yb03if8wrzdzd4f4rnmaxkj7mr58l0w5-cmake-3.19.7/share/cmake-3.19/Modules/CMakeTestCCompiler.cmake:66 (message):
  The C compiler

    "/nix/store/jabh25wi8r7v2gpkfyhvm9jaxpzgw73x-gcc-wrapper-10.3.0/bin/gcc"

  is not able to compile a simple test program.

  It fails with the following output:

    Change Dir: /build/source/build/CMakeFiles/CMakeTmp
    
    Run Build Command(s):/nix/store/8psvlkcgbzlwvazx7w8vnxpf16big6gh-gnumake-4.3/bin/make cmTC_901ba/fast && /nix/store/8psvlkcgbzlwvazx7w8vnxpf16big6gh-gnumake-4.3/bin/make  -f CMakeFiles/cmTC_901ba.dir/build.make CMakeFiles/cmTC_901ba.dir/build
    make[1]: Entering directory '/build/source/build/CMakeFiles/CMakeTmp'
    make[1]: /bin/sh: No such file or directory
    make[1]: *** [CMakeFiles/cmTC_901ba.dir/build.make:84: CMakeFiles/cmTC_901ba.dir/testCCompiler.c.o] Error 127
    make[1]: Leaving directory '/build/source/build/CMakeFiles/CMakeTmp'
    make: *** [Makefile:140: cmTC_901ba/fast] Error 2
    
    

  

  CMake will not be able to correctly generate this project.
Call Stack (most recent call first):
  CMakeLists.txt:8 (project)


-- Configuring incomplete, errors occurred!
See also "/build/source/build/CMakeFiles/CMakeOutput.log".
See also "/build/source/build/CMakeFiles/CMakeError.log".
```
**To Reproduce**
Steps to reproduce the behavior:
1. Add neovim-qt to your system-packages
2. Switch to a new version

**Expected behavior**

Neovim-qt should compile.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**

I'm using `flakes` in my system and `neovim-nightly`.

**Notify maintainers**

I don't think this problem is with neovim-qt, so I'm notifying cmake and gcc too.

@peterhoeg @ttuegel @LnL7 @Synthetica9

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.11.21, NixOS, 21.05.20210523.900115a (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210503_6d2553a`
 - channels(root): `"nixos-21.03pre250162.34ad166a830"`
 - nixpkgs: `/etc/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/124198
