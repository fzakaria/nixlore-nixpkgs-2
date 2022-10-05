From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librist: init at v0.2.7
Date: Wed, 05 Oct 2022 17:14:21 +0000
Message-ID: <194518.c1268709378@nixpkgs.nixlore.dev>
In-Reply-To: <194518@nixpkgs.nixlore.dev>
References: <194518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194518#issuecomment-1268709378
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@raphaelr Thanks for your feedback and help! I was able to update the derivation with it and it builds no also with cmake. Only it seems that `mbedtls` (is it the package providing mbedcrypto?) does not get recognized during the build regardless I add it to `nativeBuildInputs` or as suggested `buildInputs`.

```
this derivation will be built:
  /nix/store/rbca39w1xbz6jh4djl4rn6fjlh7582pn-librist-0.2.6.drv
building '/nix/store/rbca39w1xbz6jh4djl4rn6fjlh7582pn-librist-0.2.6.drv'...
unpacking sources
unpacking source archive /nix/store/i4y48pa96akwiaikcj2alhh5ywww1n52-source
source root is source
patching sources
configuring
meson flags: --buildtype=plain         --libdir=/nix/store/qdp2sx57i5w9qq7vr9rgkiasknz6zx1h-librist-0.2.6/lib --libexecdir=/nix/store/qdp2sx57i5w9qq7vr9rgkiasknz6zx1h-librist-0.2.6/libexec         --bindir=/nix/store/qdp2sx57i5w9qq7vr9rgkiasknz6zx1h-librist-0.2.6/bin --sbindir=/nix/store/qdp2sx57i5w9qq7vr9rgkiasknz6zx1h-librist-0.2.6/sbin         --includedir=/nix/store/qdp2sx57i5w9qq7vr9rgkiasknz6zx1h-librist-0.2.6/include         --mandir=/nix/store/qdp2sx57i5w9qq7vr9rgkiasknz6zx1h-librist-0.2.6/share/man --infodir=/nix/store/qdp2sx57i5w9qq7vr9rgkiasknz6zx1h-librist-0.2.6/share/info         --localedir=/nix/store/qdp2sx57i5w9qq7vr9rgkiasknz6zx1h-librist-0.2.6/share/locale         -Dauto_features=enabled         -Dwrap_mode=nodownload         --prefix=/nix/store/qdp2sx57i5w9qq7vr9rgkiasknz6zx1h-librist-0.2.6
The Meson build system
Version: 0.63.1
Source dir: /build/source
Build dir: /build/source/build
Build type: native build
Project name: libRIST
Project version: 0.2.6
C compiler for the host machine: gcc (gcc 11.3.0 "gcc (GCC) 11.3.0")
C linker for the host machine: gcc ld.bfd 2.39
Host machine cpu family: x86_64
Host machine cpu: x86_64
Check usable header "linux/if_alg.h" : YES
Checking for function "clock_gettime" : YES
Compiler for C supports arguments -Wundef: YES
Compiler for C supports arguments -Werror=vla: YES
Compiler for C supports arguments -Wno-maybe-uninitialized: YES
Compiler for C supports arguments -Wno-missing-field-initializers: YES
Compiler for C supports arguments -Wno-unused-parameter: YES
Compiler for C supports arguments -Wshorten-64-to-32: NO
Compiler for C supports arguments -Wunused-parameter: YES
Compiler for C supports arguments -Wmaybe-uninitialized: YES
Compiler for C supports arguments -Wno-error=deprecated-declarations: YES
Run-time dependency threads found: YES
Compiler for C supports arguments -Watomic-implicit-seq-cst: NO
Compiler for C supports arguments -fvisibility=hidden: YES
Check usable header "stdatomic.h" : YES
Found pkg-config: /nix/store/p44bsik684s8n77drkihwx6551c6q189-pkg-config-wrapper-0.29.2/bin/pkg-config (0.29.2)
Found CMake: /nix/store/aw946f68hy6y76q06aw9mw0fqjrzwk4q-cmake-3.24.1/bin/cmake (3.24.1)
Run-time dependency cjson found: YES 1.7.15
Message: Building mbedtls
**Run-time dependency mbedcrypto found: NO (tried pkgconfig and cmake)**
Has header "mbedtls/aes.h" : YES
Library mbedcrypto found: YES
Configuring version.h using configuration
Program objcopy found: YES
Configuring config.h using configuration
Message: Building tools
Library cmocka found: YES
test/rist/meson.build:72: DEPRECATION: ":" is not allowed in test name "Main profile encryption receive server mode unencrupted, sender: client mode", it has been replaced with "_"
test/rist/meson.build:75: DEPRECATION: ":" is not allowed in test name "Main profile encryption client mode, sender: server mode unencrypted", it has been replaced with "_"
Build targets in project: 8
NOTICE: Future-deprecated features used:
 * 0.56.0: {'meson.source_root'}

libRIST 0.2.6

  User defined options
    auto_features: enabled
    bindir       : /nix/store/qdp2sx57i5w9qq7vr9rgkiasknz6zx1h-librist-0.2.6/bin
    buildtype    : plain
    includedir   : /nix/store/qdp2sx57i5w9qq7vr9rgkiasknz6zx1h-librist-0.2.6/include
    infodir      : /nix/store/qdp2sx57i5w9qq7vr9rgkiasknz6zx1h-librist-0.2.6/share/info
    libdir       : /nix/store/qdp2sx57i5w9qq7vr9rgkiasknz6zx1h-librist-0.2.6/lib
    libexecdir   : /nix/store/qdp2sx57i5w9qq7vr9rgkiasknz6zx1h-librist-0.2.6/libexec
    localedir    : /nix/store/qdp2sx57i5w9qq7vr9rgkiasknz6zx1h-librist-0.2.6/share/locale
    mandir       : /nix/store/qdp2sx57i5w9qq7vr9rgkiasknz6zx1h-librist-0.2.6/share/man
    prefix       : /nix/store/qdp2sx57i5w9qq7vr9rgkiasknz6zx1h-librist-0.2.6
    sbindir      : /nix/store/qdp2sx57i5w9qq7vr9rgkiasknz6zx1h-librist-0.2.6/sbin
    wrap_mode    : nodownload

Found ninja-1.11.1 at /nix/store/4q68zlkgl96wlvgn2pz0x1k8vdib983n-ninja-1.11.1/bin/ninja
meson: enabled parallel building
building
build flags: -j16 -l16
[1/53] Compiling C object test/rist/test_send_receive.p/.._.._contrib_time-shim.c.o
[2/53] Compiling C object tools/ristsrppasswd.p/.._contrib_time-shim.c.o
[3/53] Compiling C object test/rist/risttest.p/example-test.c.o
[4/53] Compiling C object tools/ristsrppasswd.p/ristsrppasswd.c.o
[5/53] Compiling C object tools/ristsrppasswd.p/.._contrib_pthread-shim.c.o
[6/53] Compiling C object test/rist/test_send_receive.p/.._.._contrib_pthread-shim.c.o
[7/53] Compiling C object test/rist/test_send_receive.p/test_send_receive.c.o
[8/53] Compiling C object tools/ristsrppasswd.p/.._contrib_srp.c.o
[9/53] Generating include/vcs_version.h with a custom command
[10/53] Compiling C object librist.so.4.1.4.p/contrib_stdio-shim.c.o
[11/53] Compiling C object librist.so.4.1.4.p/src_rist_ref.c.o
[12/53] Compiling C object librist.so.4.1.4.p/contrib_time-shim.c.o
[13/53] Compiling C object librist.so.4.1.4.p/contrib_sha256.c.o
[14/53] Compiling C object librist.so.4.1.4.p/contrib_fastpbkdf2.c.o
[15/53] Compiling C object librist.so.4.1.4.p/src_crypto_crypto.c.o
[16/53] Compiling C object librist.so.4.1.4.p/src_mpegts.c.o
[17/53] Compiling C object librist.so.4.1.4.p/contrib_pthread-shim.c.o
[18/53] Compiling C object librist.so.4.1.4.p/src_crypto_psk.c.o
[19/53] Compiling C object librist.so.4.1.4.p/src_logging.c.o
[20/53] Compiling C object tools/ristsender.p/.._contrib_time-shim.c.o
[21/53] Compiling C object librist.so.4.1.4.p/src_libevsocket.c.o
[22/53] Compiling C object librist.so.4.1.4.p/src_flow.c.o
[23/53] Compiling C object tools/ristsender.p/oob_shared.c.o
[24/53] Compiling C object librist.so.4.1.4.p/src_stats.c.o
[25/53] Compiling C object tools/ristsender.p/srp_shared.c.o
[26/53] Compiling C object librist.so.4.1.4.p/contrib_linux-crypto.c.o
[27/53] Compiling C object librist.so.4.1.4.p/src_udpsocket.c.o
[28/53] Compiling C object tools/ristsender.p/.._contrib_pthread-shim.c.o
[29/53] Compiling C object tools/ristreceiver.p/.._contrib_time-shim.c.o
[30/53] Compiling C object tools/ristreceiver.p/oob_shared.c.o
[31/53] Compiling C object tools/rist2rist.p/.._contrib_time-shim.c.o
[32/53] Compiling C object tools/ristreceiver.p/.._contrib_pthread-shim.c.o
[33/53] Compiling C object tools/ristreceiver.p/srp_shared.c.o
[34/53] Compiling C object tools/rist2rist.p/.._contrib_pthread-shim.c.o
[35/53] Compiling C object tools/rist2rist.p/oob_shared.c.o
[36/53] Compiling C object tools/rist2rist.p/srp_shared.c.o
[37/53] Compiling C object librist.so.4.1.4.p/src_rist.c.o
[38/53] Compiling C object tools/ristsender.p/ristsender.c.o
[39/53] Compiling C object tools/rist2rist.p/rist2rist.c.o
[40/53] Compiling C object librist.so.4.1.4.p/contrib_srp.c.o
[41/53] Compiling C object librist.so.4.1.4.p/src_eap.c.o
[42/53] Compiling C object tools/ristreceiver.p/ristreceiver.c.o
[43/53] Compiling C object librist.so.4.1.4.p/contrib_aes.c.o
[44/53] Compiling C object librist.so.4.1.4.p/src_udp.c.o
[45/53] Compiling C object librist.so.4.1.4.p/src_rist-common.c.o
[46/53] Linking target librist.so.4.1.4
[47/53] Generating symbol file librist.so.4.1.4.p/librist.so.4.1.4.symbols
[48/53] Linking target test/rist/risttest
[49/53] Linking target tools/ristsrppasswd
[50/53] Linking target tools/ristsender
[51/53] Linking target test/rist/test_send_receive
[52/53] Linking target tools/ristreceiver
[53/53] Linking target tools/rist2rist
installing
install flags: install
[1/14] Generating include/vcs_version.h with a custom command
[1/2] Installing files.
Installing librist.so.4.1.4 to /nix/store/qdp2sx57i5w9qq7vr9rgkiasknz6zx1h-librist-0.2.6/lib
Installing tools/ristsender to /nix/store/qdp2sx57i5w9qq7vr9rgkiasknz6zx1h-librist-0.2.6/bin
Installing tools/ristreceiver to /nix/store/qdp2sx57i5w9qq7vr9rgkiasknz6zx1h-librist-0.2.6/bin
Installing tools/rist2rist to /nix/store/qdp2sx57i5w9qq7vr9rgkiasknz6zx1h-librist-0.2.6/bin
Installing tools/ristsrppasswd to /nix/store/qdp2sx57i5w9qq7vr9rgkiasknz6zx1h-librist-0.2.6/bin
Installing /build/source/include/librist/librist.h to /nix/store/qdp2sx57i5w9qq7vr9rgkiasknz6zx1h-librist-0.2.6/include/librist/
Installing /build/source/include/librist/udpsocket.h to /nix/store/qdp2sx57i5w9qq7vr9rgkiasknz6zx1h-librist-0.2.6/include/librist/
Installing /build/source/include/librist/common.h to /nix/store/qdp2sx57i5w9qq7vr9rgkiasknz6zx1h-librist-0.2.6/include/librist/
Installing /build/source/include/librist/headers.h to /nix/store/qdp2sx57i5w9qq7vr9rgkiasknz6zx1h-librist-0.2.6/include/librist/
Installing /build/source/include/librist/logging.h to /nix/store/qdp2sx57i5w9qq7vr9rgkiasknz6zx1h-librist-0.2.6/include/librist/
Installing /build/source/build/include/librist/version.h to /nix/store/qdp2sx57i5w9qq7vr9rgkiasknz6zx1h-librist-0.2.6/include/librist/
Installing /build/source/include/librist/librist_srp.h to /nix/store/qdp2sx57i5w9qq7vr9rgkiasknz6zx1h-librist-0.2.6/include/librist/
Installing /build/source/build/meson-private/librist.pc to /nix/store/qdp2sx57i5w9qq7vr9rgkiasknz6zx1h-librist-0.2.6/lib/pkgconfig
Installing symlink pointing to librist.so.4.1.4 to /nix/store/qdp2sx57i5w9qq7vr9rgkiasknz6zx1h-librist-0.2.6/lib/librist.so.4
Installing symlink pointing to librist.so.4 to /nix/store/qdp2sx57i5w9qq7vr9rgkiasknz6zx1h-librist-0.2.6/lib/librist.so
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qdp2sx57i5w9qq7vr9rgkiasknz6zx1h-librist-0.2.6
shrinking /nix/store/qdp2sx57i5w9qq7vr9rgkiasknz6zx1h-librist-0.2.6/lib/librist.so.4.1.4
shrinking /nix/store/qdp2sx57i5w9qq7vr9rgkiasknz6zx1h-librist-0.2.6/bin/ristsrppasswd
shrinking /nix/store/qdp2sx57i5w9qq7vr9rgkiasknz6zx1h-librist-0.2.6/bin/rist2rist
shrinking /nix/store/qdp2sx57i5w9qq7vr9rgkiasknz6zx1h-librist-0.2.6/bin/ristreceiver
shrinking /nix/store/qdp2sx57i5w9qq7vr9rgkiasknz6zx1h-librist-0.2.6/bin/ristsender
strip is /nix/store/j061mvdxw70xz20r2r0lr5lk0rcsjf9i-gcc-wrapper-11.3.0/bin/strip
stripping (with command strip and flags -S) in  /nix/store/qdp2sx57i5w9qq7vr9rgkiasknz6zx1h-librist-0.2.6/lib /nix/store/qdp2sx57i5w9qq7vr9rgkiasknz6zx1h-librist-0.2.6/bin
patching script interpreter paths in /nix/store/qdp2sx57i5w9qq7vr9rgkiasknz6zx1h-librist-0.2.6
checking for references to /build/ in /nix/store/qdp2sx57i5w9qq7vr9rgkiasknz6zx1h-librist-0.2.6...
```

As you saw I'm not that experienced in packaging this kind of software - would you be maybe be ok to add you also as maintainer?
