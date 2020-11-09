From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgsStatic.wayland does not compile
Date: Mon, 09 Nov 2020 09:32:54 +0000
Message-ID: <103193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103193
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

`nix-build -A pkgsStatic.wayland`
```
❯ nb -A pkgsStatic.wayland
these derivations will be built:
  /nix/store/vs7a8427hy0r3dxcp06b73gxr77dww8b-wayland-1.18.0-x86_64-unknown-linux-musl.drv
building '/nix/store/vs7a8427hy0r3dxcp06b73gxr77dww8b-wayland-1.18.0-x86_64-unknown-linux-musl.drv'...
unpacking sources
unpacking source archive /nix/store/a4fc4h8wkmdfxb39s1q0b49347v8xb3r-wayland-1.18.0.tar.xz
source root is wayland-1.18.0
setting SOURCE_DATE_EPOCH to timestamp 1581464781 of file wayland-1.18.0/doc/man/wl_display_connect_to_fd.3
patching sources
updateAutotoolsGnuConfigScriptsPhase
Updating Autotools / GNU config script to a newer upstream version: ./config.sub
Updating Autotools / GNU config script to a newer upstream version: ./config.guess
configuring
meson flags: --buildtype=plain         --libdir=/nix/store/10wfwj749lq3xdcqjvjwgsvhd3d3rib3-wayland-1.18.0-x86_64-unknown-linux-musl/lib --libexecdir=/nix/store/10wfwj749lq3xdcqjvjwgsvhd3d3rib3-wayland-1.18.0-x86_64-unknown-linux-musl/libexec         --bindir=/nix/store/10wfwj749lq3xdcqjvjwgsvhd3d3rib3-wayland-1.18.0-x86_64-unknown-linux-musl/bin --sbindir=/nix/store/10wfwj749lq3xdcqjvjwgsvhd3d3rib3-wayland-1.18.0-x86_64-unknown-linux-musl/sbin         --includedir=/nix/store/10wfwj749lq3xdcqjvjwgsvhd3d3rib3-wayland-1.18.0-x86_64-unknown-linux-musl/include         --mandir=/nix/store/10wfwj749lq3xdcqjvjwgsvhd3d3rib3-wayland-1.18.0-x86_64-unknown-linux-musl/share/man --infodir=/nix/store/10wfwj749lq3xdcqjvjwgsvhd3d3rib3-wayland-1.18.0-x86_64-unknown-linux-musl/share/info         --localedir=/nix/store/10wfwj749lq3xdcqjvjwgsvhd3d3rib3-wayland-1.18.0-x86_64-unknown-linux-musl/share/locale         -Dauto_features=enabled         -Dwrap_mode=nodownload         --prefix=/nix/store/10wfwj749lq3xdcqjvjwgsvhd3d3rib3-wayland-1.18.0-x86_64-unknown-linux-musl --cross-file=/nix/store/w4qq751jdrlgi8vh64wk41pml4d67zxh-cross-file.conf -Ddocumentation=false -Ddefault_library=static
The Meson build system
Version: 0.55.3
Source dir: /build/wayland-1.18.0
Build dir: /build/wayland-1.18.0/build
Build type: cross build
Using 'PKG_CONFIG_PATH_FOR_BUILD' from environment with value: '/nix/store/3snjn65igyrhgihzfr24nhp3qj8s6n9i-wayland-1.18.0/lib/pkgconfig'
Using 'PKG_CONFIG_PATH' from environment with value: '/nix/store/l56dmm7fkrm9r96ansngr71wwp4vcx63-libffi-3.3-x86_64-unknown-linux-musl-dev/lib/pkgconfig:/nix/store/na2g34ld0pp0lg2nyhdy2qll11bh026m-expat-2.2.10-x86_64-unknown-linux-musl-dev/lib/pkgconfig:/nix/store/2fcvhrj91k574hx7bgc98ik0p6bl06yw-libxml2-2.9.10-x86_64-unknown-linux-musl-dev/lib/pkgconfig:/nix/store/p09ap6s3pm4wgdz8q1sm9dchsq79nc4k-zlib-1.2.11-x86_64-unknown-linux-musl-dev/lib/pkgconfig'
Project name: wayland
Project version: 1.18.0
Using 'CC_FOR_BUILD' from environment with value: 'gcc'
C compiler for the build machine: gcc (gcc 9.3.0 "gcc (GCC) 9.3.0")
C linker for the build machine: gcc ld.bfd 2.31.1
Using 'AR_FOR_BUILD' from environment with value: 'ar'
Using 'CXX_FOR_BUILD' from environment with value: 'g++'
C++ compiler for the build machine: g++ (gcc 9.3.0 "g++ (GCC) 9.3.0")
C++ linker for the build machine: g++ ld.bfd 2.31.1
Using 'CC' from environment with value: 'x86_64-unknown-linux-musl-gcc'
C compiler for the host machine: x86_64-unknown-linux-musl-gcc (gcc 9.3.0 "x86_64-unknown-linux-musl-gcc (GCC) 9.3.0")
C linker for the host machine: x86_64-unknown-linux-musl-gcc ld.bfd 2.31.1
Using 'AR' from environment with value: 'x86_64-unknown-linux-musl-ar'
Using 'CXX' from environment with value: 'x86_64-unknown-linux-musl-g++'
C++ compiler for the host machine: x86_64-unknown-linux-musl-g++ (gcc 9.3.0 "x86_64-unknown-linux-musl-g++ (GCC) 9.3.0")
C++ linker for the host machine: x86_64-unknown-linux-musl-g++ ld.bfd 2.31.1
Build machine cpu family: x86_64
Build machine cpu: x86_64
Host machine cpu family: x86_64
Host machine cpu: x86_64
Target machine cpu family: x86_64
Target machine cpu: x86_64
Compiler for C supports arguments -Wno-unused-parameter -Wunused-parameter: YES
Compiler for C supports arguments -Wstrict-prototypes: YES
Compiler for C supports arguments -Wmissing-prototypes: YES
Compiler for C supports arguments -fvisibility=hidden: YES
Has header "sys/prctl.h" : YES
Checking for function "accept4" : YES
Checking for function "mkostemp" : YES
Checking for function "posix_fallocate" : YES
Checking for function "prctl" : YES
Checking for function "memfd_create" : YES
Checking for function "strndup" : YES
Using 'PKG_CONFIG' from environment with value: 'x86_64-unknown-linux-musl-pkg-config'
Found pkg-config: /nix/store/wbyk4fq19q3zmf95y5csqjr4jz0hh8wv-x86_64-unknown-linux-musl-pkg-config-wrapper-0.29.2/bin/x86_64-unknown-linux-musl-pkg-config (0.29.2)
Using 'PKG_CONFIG_PATH' from environment with value: '/nix/store/l56dmm7fkrm9r96ansngr71wwp4vcx63-libffi-3.3-x86_64-unknown-linux-musl-dev/lib/pkgconfig:/nix/store/na2g34ld0pp0lg2nyhdy2qll11bh026m-expat-2.2.10-x86_64-unknown-linux-musl-dev/lib/pkgconfig:/nix/store/2fcvhrj91k574hx7bgc98ik0p6bl06yw-libxml2-2.9.10-x86_64-unknown-linux-musl-dev/lib/pkgconfig:/nix/store/p09ap6s3pm4wgdz8q1sm9dchsq79nc4k-zlib-1.2.11-x86_64-unknown-linux-musl-dev/lib/pkgconfig'
Run-time dependency libffi found: YES 3.3
Header <sys/signalfd.h> has symbol "SFD_CLOEXEC" : YES
Header <sys/timerfd.h> has symbol "TFD_CLOEXEC" : YES
Header <time.h> has symbol "CLOCK_MONOTONIC" : YES
Using 'PKG_CONFIG_PATH' from environment with value: '/nix/store/l56dmm7fkrm9r96ansngr71wwp4vcx63-libffi-3.3-x86_64-unknown-linux-musl-dev/lib/pkgconfig:/nix/store/na2g34ld0pp0lg2nyhdy2qll11bh026m-expat-2.2.10-x86_64-unknown-linux-musl-dev/lib/pkgconfig:/nix/store/2fcvhrj91k574hx7bgc98ik0p6bl06yw-libxml2-2.9.10-x86_64-unknown-linux-musl-dev/lib/pkgconfig:/nix/store/p09ap6s3pm4wgdz8q1sm9dchsq79nc4k-zlib-1.2.11-x86_64-unknown-linux-musl-dev/lib/pkgconfig'
Run-time dependency expat found: YES 2.2.10
Using 'PKG_CONFIG_PATH' from environment with value: '/nix/store/l56dmm7fkrm9r96ansngr71wwp4vcx63-libffi-3.3-x86_64-unknown-linux-musl-dev/lib/pkgconfig:/nix/store/na2g34ld0pp0lg2nyhdy2qll11bh026m-expat-2.2.10-x86_64-unknown-linux-musl-dev/lib/pkgconfig:/nix/store/2fcvhrj91k574hx7bgc98ik0p6bl06yw-libxml2-2.9.10-x86_64-unknown-linux-musl-dev/lib/pkgconfig:/nix/store/p09ap6s3pm4wgdz8q1sm9dchsq79nc4k-zlib-1.2.11-x86_64-unknown-linux-musl-dev/lib/pkgconfig'
Run-time dependency libxml-2.0 found: YES 2.9.10
Configuring config.h using configuration
Configuring wayland-version.h using configuration
Using 'PKG_CONFIG_FOR_BUILD' from environment with value: 'pkg-config'
Found pkg-config: /nix/store/zqf19zrgpb4818j0h2z2i3gckcyxf152-pkg-config-wrapper-0.29.2/bin/pkg-config (0.29.2)
Using 'PKG_CONFIG_PATH_FOR_BUILD' from environment with value: '/nix/store/3snjn65igyrhgihzfr24nhp3qj8s6n9i-wayland-1.18.0/lib/pkgconfig'
Build-time dependency wayland-scanner found: YES 1.18.0
Program /nix/store/3snjn65igyrhgihzfr24nhp3qj8s6n9i-wayland-1.18.0/bin/wayland-scanner found: YES
Library m found: YES
Run-time dependency threads found: YES
Program nm found: YES
Program wayland-egl-symbols-check found: YES
Library dl found: YES
Dependency threads found: YES unknown (cached)
Dependency threads found: YES unknown (cached)
Library dl found: YES
Program sed found: YES
Program scanner-test.sh found: YES
Build targets in project: 40

Option buildtype is: plain [default: debugoptimized]
Found ninja-1.10.1 at /nix/store/lm4rgsn0bl1pd6p31ibzz20y046clcma-ninja-1.10.1/bin/ninja
Using 'STRIP' from environment with value: 'x86_64-unknown-linux-musl-strip'
Using 'STRIP' from environment with value: 'x86_64-unknown-linux-musl-strip'
meson: enabled parallel building
building
build flags: -j16 -l16
[79/86] Linking target src/wayland-scanner.p/headers-protocol-core-test.c.o[Kection-test.c.o
FAILED: src/wayland-scanner
x86_64-unknown-linux-musl-gcc  -o src/wayland-scanner src/wayland-scanner.p/scanner.c.o src/wayland-scanner.p/dtddata.S.o -Wl,--as-needed -Wl,--no-undefined -Wl,--start-group src/libwayland-util.a /nix/store/gbif6d2nmvh1jrnjqn0v8gc62ckyl91n-expat-2.2.10-x86_64-unknown-linux-musl/lib/libexpat.a /nix/store/r8in9g05vqds3d630pm2g2acfnx22bjc-libxml2-2.9.10-x86_64-unknown-linux-musl/lib/libxml2.a -Wl,--end-group
/nix/store/gz6ialhn1hv1ripmkbda7ar6gjb2mksy-x86_64-unknown-linux-musl-binutils-2.31.1/bin/x86_64-unknown-linux-musl-ld: /nix/store/r8in9g05vqds3d630pm2g2acfnx22bjc-libxml2-2.9.10-x86_64-unknown-linux-musl/lib/libxml2.a(xmlIO.o): in function `xmlFreeZMemBuff':
(.text+0x1d0): undefined reference to `deflateEnd'
/nix/store/gz6ialhn1hv1ripmkbda7ar6gjb2mksy-x86_64-unknown-linux-musl-binutils-2.31.1/bin/x86_64-unknown-linux-musl-ld: /nix/store/r8in9g05vqds3d630pm2g2acfnx22bjc-libxml2-2.9.10-x86_64-unknown-linux-musl/lib/libxml2.a(xmlIO.o): in function `xmlGzfileOpenW':
(.text+0x2e3): undefined reference to `gzdopen'
/nix/store/gz6ialhn1hv1ripmkbda7ar6gjb2mksy-x86_64-unknown-linux-musl-binutils-2.31.1/bin/x86_64-unknown-linux-musl-ld: (.text+0x328): undefined reference to `gzopen'
/nix/store/gz6ialhn1hv1ripmkbda7ar6gjb2mksy-x86_64-unknown-linux-musl-binutils-2.31.1/bin/x86_64-unknown-linux-musl-ld: /nix/store/r8in9g05vqds3d630pm2g2acfnx22bjc-libxml2-2.9.10-x86_64-unknown-linux-musl/lib/libxml2.a(xmlIO.o): in function `xmlCreateZMemBuff':
(.text+0xad3): undefined reference to `deflateInit2_'
/nix/store/gz6ialhn1hv1ripmkbda7ar6gjb2mksy-x86_64-unknown-linux-musl-binutils-2.31.1/bin/x86_64-unknown-linux-musl-ld: (.text+0xaea): undefined reference to `crc32'
/nix/store/gz6ialhn1hv1ripmkbda7ar6gjb2mksy-x86_64-unknown-linux-musl-binutils-2.31.1/bin/x86_64-unknown-linux-musl-ld: /nix/store/r8in9g05vqds3d630pm2g2acfnx22bjc-libxml2-2.9.10-x86_64-unknown-linux-musl/lib/libxml2.a(xmlIO.o): in function `xmlGzfileClose':
(.text+0xc15): undefined reference to `gzclose'
/nix/store/gz6ialhn1hv1ripmkbda7ar6gjb2mksy-x86_64-unknown-linux-musl-binutils-2.31.1/bin/x86_64-unknown-linux-musl-ld: /nix/store/r8in9g05vqds3d630pm2g2acfnx22bjc-libxml2-2.9.10-x86_64-unknown-linux-musl/lib/libxml2.a(xmlIO.o): in function `xmlGzfileRead':
(.text+0xc45): undefined reference to `gzread'
/nix/store/gz6ialhn1hv1ripmkbda7ar6gjb2mksy-x86_64-unknown-linux-musl-binutils-2.31.1/bin/x86_64-unknown-linux-musl-ld: /nix/store/r8in9g05vqds3d630pm2g2acfnx22bjc-libxml2-2.9.10-x86_64-unknown-linux-musl/lib/libxml2.a(xmlIO.o): in function `xmlGzfileWrite':
(.text+0xe75): undefined reference to `gzwrite'
/nix/store/gz6ialhn1hv1ripmkbda7ar6gjb2mksy-x86_64-unknown-linux-musl-binutils-2.31.1/bin/x86_64-unknown-linux-musl-ld: /nix/store/r8in9g05vqds3d630pm2g2acfnx22bjc-libxml2-2.9.10-x86_64-unknown-linux-musl/lib/libxml2.a(xmlIO.o): in function `xmlGzfileOpen_real':
(.text+0x13f7): undefined reference to `gzdopen'
/nix/store/gz6ialhn1hv1ripmkbda7ar6gjb2mksy-x86_64-unknown-linux-musl-binutils-2.31.1/bin/x86_64-unknown-linux-musl-ld: /nix/store/r8in9g05vqds3d630pm2g2acfnx22bjc-libxml2-2.9.10-x86_64-unknown-linux-musl/lib/libxml2.a(xmlIO.o): in function `__xmlParserInputBufferCreateFilename':
(.text+0x1ae8): undefined reference to `gzdirect'
/nix/store/gz6ialhn1hv1ripmkbda7ar6gjb2mksy-x86_64-unknown-linux-musl-binutils-2.31.1/bin/x86_64-unknown-linux-musl-ld: /nix/store/r8in9g05vqds3d630pm2g2acfnx22bjc-libxml2-2.9.10-x86_64-unknown-linux-musl/lib/libxml2.a(xmlIO.o): in function `xmlIOHTTPWrite':
(.text+0x28ad): undefined reference to `deflate'
/nix/store/gz6ialhn1hv1ripmkbda7ar6gjb2mksy-x86_64-unknown-linux-musl-binutils-2.31.1/bin/x86_64-unknown-linux-musl-ld: (.text+0x28ca): undefined reference to `crc32'
/nix/store/gz6ialhn1hv1ripmkbda7ar6gjb2mksy-x86_64-unknown-linux-musl-binutils-2.31.1/bin/x86_64-unknown-linux-musl-ld: /nix/store/r8in9g05vqds3d630pm2g2acfnx22bjc-libxml2-2.9.10-x86_64-unknown-linux-musl/lib/libxml2.a(xmlIO.o): in function `xmlIOHTTPCloseWrite':
(.text+0x3519): undefined reference to `deflate'
/nix/store/gz6ialhn1hv1ripmkbda7ar6gjb2mksy-x86_64-unknown-linux-musl-binutils-2.31.1/bin/x86_64-unknown-linux-musl-ld: /nix/store/r8in9g05vqds3d630pm2g2acfnx22bjc-libxml2-2.9.10-x86_64-unknown-linux-musl/lib/libxml2.a(xmlIO.o): in function `xmlGzfileOpen_real':
(.text+0x145f): undefined reference to `gzopen'
/nix/store/gz6ialhn1hv1ripmkbda7ar6gjb2mksy-x86_64-unknown-linux-musl-binutils-2.31.1/bin/x86_64-unknown-linux-musl-ld: /nix/store/r8in9g05vqds3d630pm2g2acfnx22bjc-libxml2-2.9.10-x86_64-unknown-linux-musl/lib/libxml2.a(nanohttp.o): in function `xmlNanoHTTPFreeCtxt':
(.text+0x4db): undefined reference to `inflateEnd'
/nix/store/gz6ialhn1hv1ripmkbda7ar6gjb2mksy-x86_64-unknown-linux-musl-binutils-2.31.1/bin/x86_64-unknown-linux-musl-ld: /nix/store/r8in9g05vqds3d630pm2g2acfnx22bjc-libxml2-2.9.10-x86_64-unknown-linux-musl/lib/libxml2.a(nanohttp.o): in function `xmlNanoHTTPRead':
(.text+0x1131): undefined reference to `inflate'
/nix/store/gz6ialhn1hv1ripmkbda7ar6gjb2mksy-x86_64-unknown-linux-musl-binutils-2.31.1/bin/x86_64-unknown-linux-musl-ld: /nix/store/r8in9g05vqds3d630pm2g2acfnx22bjc-libxml2-2.9.10-x86_64-unknown-linux-musl/lib/libxml2.a(nanohttp.o): in function `xmlNanoHTTPMethodRedir':
(.text+0x1e7a): undefined reference to `inflateInit2_'
collect2: error: ld returned 1 exit status
[84/86] Compiling C object tests/os-wrappers-test.p/os-wrappers-test.c.o
ninja: build stopped: subcommand failed.
builder for '/nix/store/vs7a8427hy0r3dxcp06b73gxr77dww8b-wayland-1.18.0-x86_64-unknown-linux-musl.drv' failed with exit code 1
error: build of '/nix/store/vs7a8427hy0r3dxcp06b73gxr77dww8b-wayland-1.18.0-x86_64-unknown-linux-musl.drv' failed
```
**Notify maintainers**

@primeos @codyopel

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- pkgsStatic.wayland
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/103193
