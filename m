From: "yipengsun" <yipengsun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nix can't build the same pinned flake after update
Date: Thu, 27 May 2021 00:11:25 +0000
Message-ID: <124558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124558
X-GitHub-Login: yipengsun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I have a [flake](https://github.com/umd-lhcb/root-curated) that was building fine with my previous system iteration. After system update today, the flake no longer builds. Instead, I get the following error:

```cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DCMAKE_SKIP_BUILD_RPATH=ON -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/jg60dgmxiwh7bv7ah79jmbh3gsrwfmmx-root-6.22.08/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/jg60dgmxiwh7bv7ah79jmbh3gsrwfmmx-root-6.22.08/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/jg60dgmxiwh7bv7ah79jmbh3gsrwfmmx-root-6.22.08/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/jg60dgmxiwh7bv7ah79jmbh3gsrwfmmx-root-6.22.08/share/doc/ROOT -DCMAKE_INSTALL_INFODIR=/nix/store/jg60dgmxiwh7bv7ah79jmbh3gsrwfmmx-root-6.22.08/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/jg60dgmxiwh7bv7ah79jmbh3gsrwfmmx-root-6.22.08/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/jg60dgmxiwh7bv7ah79jmbh3gsrwfmmx-root-6.22.08/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/jg60dgmxiwh7bv7ah79jmbh3gsrwfmmx-root-6.22.08/include -DCMAKE_INSTALL_SBINDIR=/nix/store/jg60dgmxiwh7bv7ah79jmbh3gsrwfmmx-root-6.22.08/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/jg60dgmxiwh7bv7ah79jmbh3gsrwfmmx-root-6.22.08/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/jg60dgmxiwh7bv7ah79jmbh3gsrwfmmx-root-6.22.08/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/7m6p435s1c9ysfs266n9ppfw9zkii697-binutils-2.35.1/bin/strip -DCMAKE_RANLIB=/nix/store/7m6p435s1c9ysfs266n9ppfw9zkii697-binutils-2.35.1/bin/ranlib -DCMAKE_AR=/nix/store/7m6p435s1c9ysfs266n9ppfw9zkii697-binutils-2.35.1/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/jg60dgmxiwh7bv7ah79jmbh3gsrwfmmx-root-6.22.08 -Drpath=ON -DCMAKE_INSTALL_LIBDIR=lib -DCMAKE_INSTALL_INCLUDEDIR=include -Dalien=OFF -Dbonjour=OFF -Dbuiltin_llvm=OFF -Dcastor=OFF -Dchirp=OFF -Dclad=OFF -Ddavix=OFF -Ddcache=OFF -Dfail-on-missing=ON -Dfftw3=OFF -Dfitsio=OFF -Dfortran=OFF -Dgfal=OFF -Dgviz=OFF -Dhdfs=OFF -Dkrb5=OFF -Dldap=OFF -Dmonalisa=OFF -Dmysql=OFF -Dodbc=OFF -Dopengl=ON -Doracle=OFF -Dpgsql=OFF -Dpythia6=OFF -Dpythia8=OFF -Drfio=OFF -Dsqlite=OFF -Dssl=OFF -Dvdt=OFF -Dxml=ON -Dxrootd=OFF -DCMAKE_CXX_STANDARD=17 -DC_INCLUDE_DIRS=/nix/store/vzqvzmlalpvanw7f7p79fvk92b6lzi87-glibc-2.32-46-dev/include -Dimt=OFF 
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

    Change Dir: /build/root-6.22.08/build/CMakeFiles/CMakeTmp
    
    Run Build Command(s):/nix/store/8psvlkcgbzlwvazx7w8vnxpf16big6gh-gnumake-4.3/bin/make cmTC_20b74/fast && /nix/store/8psvlkcgbzlwvazx7w8vnxpf16big6gh-gnumake-4.3/bin/make  -f CMakeFiles/cmTC_20b74.dir/build.make CMakeFiles/cmTC_20b74.dir/build
    make[1]: Entering directory '/build/root-6.22.08/build/CMakeFiles/CMakeTmp'
    make[1]: /bin/sh: No such file or directory
    make[1]: *** [CMakeFiles/cmTC_20b74.dir/build.make:84: CMakeFiles/cmTC_20b74.dir/testCCompiler.c.o] Error 127
    make[1]: Leaving directory '/build/root-6.22.08/build/CMakeFiles/CMakeTmp'
    make: *** [Makefile:140: cmTC_20b74/fast] Error 2
```

**To Reproduce**
Steps to reproduce the behavior:
1. `nix develop`

**Expected behavior**
The flake should build for both system iterations, as all dependencies are pinned in `flake.lock`.

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

For the old, working system iteration:
 - system: `"x86_64-linux"`
 - host os: `Linux 5.11.11, NixOS, 21.05pre282015.a73020b2a15 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210326_dd77f71`
 - channels(root): `"nixos-21.11pre291991.ea7d4aa9b82"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Note that the package channel has been updated to a very recent one.

For the updated, non-working system:
 - system: `"x86_64-linux"`
 - host os: `Linux 5.11.21, NixOS, 21.11pre291991.ea7d4aa9b82 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210503_6d2553a`
 - channels(root): `"nixos-21.11pre291991.ea7d4aa9b82"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/124558
