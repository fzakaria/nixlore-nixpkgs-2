From: "yihuang" <yihuang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rocksdb: fail to cross-compile to mingwW64 with enableJemalloc
Date: Wed, 15 Feb 2023 14:11:54 +0000
Message-ID: <216479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216479
X-GitHub-Login: yihuang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
fail to cross-compile rocksdb to mingwW64 with enableJemalloc

### Steps To Reproduce
```bash
$ nix-channel --list
nixpkgs https://nixos.org/channels/nixpkgs-unstable
$ nix-build -E "(import <nixpkgs> {}).pkgsCross.mingwW64.rocksdb.override { enableJemalloc = true; }"
this derivation will be built:
  /nix/store/qpbn5dpyb6vjd3mr6f54xzig2lm781n6-rocksdb-x86_64-w64-mingw32-7.9.2.drv
building '/nix/store/qpbn5dpyb6vjd3mr6f54xzig2lm781n6-rocksdb-x86_64-w64-mingw32-7.9.2.drv'...
unpacking sources
unpacking source archive /nix/store/xz0f2z9wlsivlix4vcqy5srdr1k9dhjx-source
source root is source
patching sources
updateAutotoolsGnuConfigScriptsPhase
configuring
fixing cmake files...
cmake flags: -GNinja -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/gg2b1bz0jk83vax6ghwy2d88pn3lpjr8-rocksdb-x86_64-w64-mingw32-7.9.2/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/gg2b1bz0jk83vax6ghwy2d88pn3lpjr8-rocksdb-x86_64-w64-mingw32-7.9.2/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/gg2b1bz0jk83vax6ghwy2d88pn3lpjr8-rocksdb-x86_64-w64-mingw32-7.9.2/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/gg2b1bz0jk83vax6ghwy2d88pn3lpjr8-rocksdb-x86_64-w64-mingw32-7.9.2/share/doc/rocksdb -DCMAKE_INSTALL_INFODIR=/nix/store/gg2b1bz0jk83vax6ghwy2d88pn3lpjr8-rocksdb-x86_64-w64-mingw32-7.9.2/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/gg2b1bz0jk83vax6ghwy2d88pn3lpjr8-rocksdb-x86_64-w64-mingw32-7.9.2/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/gg2b1bz0jk83vax6ghwy2d88pn3lpjr8-rocksdb-x86_64-w64-mingw32-7.9.2/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/gg2b1bz0jk83vax6ghwy2d88pn3lpjr8-rocksdb-x86_64-w64-mingw32-7.9.2/include -DCMAKE_INSTALL_SBINDIR=/nix/store/gg2b1bz0jk83vax6ghwy2d88pn3lpjr8-rocksdb-x86_64-w64-mingw32-7.9.2/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/gg2b1bz0jk83vax6ghwy2d88pn3lpjr8-rocksdb-x86_64-w64-mingw32-7.9.2/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/gg2b1bz0jk83vax6ghwy2d88pn3lpjr8-rocksdb-x86_64-w64-mingw32-7.9.2/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/hq6v6yahm1dpvwkgw14cjdz6k7h10bb7-x86_64-w64-mingw32-stage-final-gcc-wrapper-11.3.0/bin/x86_64-w64-mingw32-strip -DCMAKE_RANLIB=/nix/store/hq6v6yahm1dpvwkgw14cjdz6k7h10bb7-x86_64-w64-mingw32-stage-final-gcc-wrapper-11.3.0/bin/x86_64-w64-mingw32-ranlib -DCMAKE_AR=/nix/store/hq6v6yahm1dpvwkgw14cjdz6k7h10bb7-x86_64-w64-mingw32-stage-final-gcc-wrapper-11.3.0/bin/x86_64-w64-mingw32-ar -DCMAKE_C_COMPILER=x86_64-w64-mingw32-gcc -DCMAKE_CXX_COMPILER=x86_64-w64-mingw32-g++ -DCMAKE_INSTALL_PREFIX=/nix/store/gg2b1bz0jk83vax6ghwy2d88pn3lpjr8-rocksdb-x86_64-w64-mingw32-7.9.2 -DPORTABLE=1 -DWITH_JEMALLOC=1 -DWITH_JNI=0 -DWITH_BENCHMARK_TOOLS=0 -DWITH_TESTS=1 -DWITH_TOOLS=0 -DWITH_CORE_TOOLS=1 -DWITH_BZ2=1 -DWITH_LZ4=1 -DWITH_SNAPPY=1 -DWITH_ZLIB=1 -DWITH_ZSTD=1 -DWITH_GFLAGS=0 -DUSE_RTTI=1 -DROCKSDB_INSTALL_ON_WINDOWS=YES -DFAIL_ON_WARNINGS=NO -DCMAKE_SYSTEM_NAME=Windows -DCMAKE_SYSTEM_PROCESSOR=x86_64 -DCMAKE_HOST_SYSTEM_NAME=Linux -DCMAKE_HOST_SYSTEM_PROCESSOR=aarch64
-- The CXX compiler identification is GNU 11.3.0
-- The C compiler identification is GNU 11.3.0
-- The ASM compiler identification is GNU
-- Found assembler: /nix/store/hq6v6yahm1dpvwkgw14cjdz6k7h10bb7-x86_64-w64-mingw32-stage-final-gcc-wrapper-11.3.0/bin/x86_64-w64-mingw32-gcc
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/hq6v6yahm1dpvwkgw14cjdz6k7h10bb7-x86_64-w64-mingw32-stage-final-gcc-wrapper-11.3.0/bin/x86_64-w64-mingw32-g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/hq6v6yahm1dpvwkgw14cjdz6k7h10bb7-x86_64-w64-mingw32-stage-final-gcc-wrapper-11.3.0/bin/x86_64-w64-mingw32-gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
CMake Error at /nix/store/xz9yzkcbz97f9i2h21ppfcw8ll7fgb38-cmake-3.24.3/share/cmake-3.24/Modules/FindPackageHandleStandardArgs.cmake:230 (message):
  Could NOT find JeMalloc (missing: JeMalloc_LIBRARIES)
Call Stack (most recent call first):
  /nix/store/xz9yzkcbz97f9i2h21ppfcw8ll7fgb38-cmake-3.24.3/share/cmake-3.24/Modules/FindPackageHandleStandardArgs.cmake:594 (_FPHSA_FAILURE_MESSAGE)
  cmake/modules/FindJeMalloc.cmake:17 (find_package_handle_standard_args)
  CMakeLists.txt:105 (find_package)


-- Configuring incomplete, errors occurred!
See also "/build/source/build/CMakeFiles/CMakeOutput.log".
error: builder for '/nix/store/qpbn5dpyb6vjd3mr6f54xzig2lm781n6-rocksdb-x86_64-w64-mingw32-7.9.2.drv' failed with exit code 1;
       last 10 log lines:
       > CMake Error at /nix/store/xz9yzkcbz97f9i2h21ppfcw8ll7fgb38-cmake-3.24.3/share/cmake-3.24/Modules/FindPackageHandleStandardArgs.cmake:230 (message):
       >   Could NOT find JeMalloc (missing: JeMalloc_LIBRARIES)
       > Call Stack (most recent call first):
       >   /nix/store/xz9yzkcbz97f9i2h21ppfcw8ll7fgb38-cmake-3.24.3/share/cmake-3.24/Modules/FindPackageHandleStandardArgs.cmake:594 (_FPHSA_FAILURE_MESSAGE)
       >   cmake/modules/FindJeMalloc.cmake:17 (find_package_handle_standard_args)
       >   CMakeLists.txt:105 (find_package)
       >
       >
       > -- Configuring incomplete, errors occurred!
       > See also "/build/source/build/CMakeFiles/CMakeOutput.log".
       For full logs, run 'nix log /nix/store/qpbn5dpyb6vjd3mr6f54xzig2lm781n6-rocksdb-x86_64-w64-mingw32-7.9.2.drv'.
```
### Expected behavior
A clear and concise description of what you expected to happen.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 5.15.0-1026-aws, Ubuntu, 20.04.2 LTS (Focal Fossa), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(crypto): `"nixpkgs"`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/home/crypto/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/216479
