From: "Smaug123" <Smaug123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: 1.60.0 -> 1.61.0
Date: Sat, 21 May 2022 07:37:28 +0000
Message-ID: <173631.c1133556814@nixpkgs.nixlore.dev>
In-Reply-To: <173631@nixpkgs.nixlore.dev>
References: <173631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173631#issuecomment-1133556814
X-GitHub-Login: Smaug123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(noise, but I can't hide this comment)

These are the ones which are already broken on master for darwin-aarch64.

ario (broken on master):
```
error: builder for '/nix/store/m6690w3bbshd5n3m7l6ci11w9g851l7g-ario-1.6.drv' failed with exit code 2;
       last 10 log lines:
       >       _ario_filesystem_init in ario-filesystem.o
       > ld: symbol(s) not found for architecture arm64
       > clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
       > make[3]: *** [Makefile:492: libfilesystem.la] Error 1
       > make[3]: Leaving directory '/private/tmp/nix-build-ario-1.6.drv-0/ario-1.6/plugins/filesystem'
```
cargo-watch (broken on master):
```
error: builder for '/nix/store/jff549glvi4rh4543y5z935r8v1q367x-cargo-watch-8.1.2.drv' failed with exit code 101;
       last 10 log lines:
       >   cargo:warning=8 errors generated.
       >   exit status: 1
       >
       >   --- stderr
       >
       >
       >   error occurred: Command "/nix/store/630b4hj9z3gj62c4fw3q7sxy1akql5l4-clang-wrapper-11.1.0/bin/cc" "-O3" "-ffunction-sections" "-fdata-sections" "-fPIC" "-arch" "arm64" "-fmodules" "-o" "/private/tmp/nix-build-cargo-watch-8.1.2.drv-0/source/target/aarch64
-apple-darwin/release/build/mac-notification-sys-ecb4ee1922ea5572/out/objc/notify.o" "-c" "objc/notify.m" with args "cc" did not execute successfully (status code exit status: 1).
```
coq8.15-InfSeqExt, and indeed large tracts of coq which just seems extremely borked:
```
error: builder for '/nix/store/hb3kpbnh4hhfhy4171g6bg91jp49abfr-coq8.15-InfSeqExt-20200131.drv' failed with exit code 2;
       last 10 log lines:
       > patching sources
       > updateAutotoolsGnuConfigScriptsPhase
       > configuring
       > patching script interpreter paths in ./configure
       > ./configure: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/lkw407y1x1v5bg6hc290c5ry1qaabbgl-bash-5.1-p16/bin/bash"
       > configure flags: --prefix=/nix/store/jsd7bf802fapdzbk2srgpv2r4ahr3p2k-coq8.15-InfSeqExt-20200131
       > building
       > build flags: -j10 -l10 SHELL=/nix/store/lkw407y1x1v5bg6hc290c5ry1qaabbgl-bash-5.1-p16/bin/bash
       > coq_makefile -f _CoqProject -o Makefile.coq
       > make: *** [Makefile:17: Makefile.coq] Killed: 9
```
Lighthouse (not packaged for darwin-aarch64 on master):
```
error: builder for '/nix/store/jp798jjyayzjb0sdcmasa9yarqpr3g1s-Lighthouse-unstable-2021-03-28.drv' failed with exit code 101;
       last 10 log lines:
       > warning: unused import: `Peripheral`
       >  --> src/main.rs:1:38
       >   |
       > 1 | use btleplug::api::{BDAddr, Central, Peripheral, WriteType};
       >   |                                      ^^^^^^^^^^
       >
       > Some errors have detailed explanations: E0412, E0433.
       > For more information about an error, try `rustc --explain E0412`.
       > warning: `lighthouse` (bin "lighthouse") generated 2 warnings
```
MozWire (broken on master):
```
error: builder for '/nix/store/qc1s4r54br04xjjiz2wp37n02kg7n6ih-MozWire-0.7.0.drv' failed with exit code 101;
       last 10 log lines:
       >   ^
       >   /private/tmp/nix-build-MozWire-0.7.0.drv-0/MozWire-0.7.0-vendor.tar.gz/ring/pregenerated/aesv8-armx-linux64.S:403:1: error: unknown directive
       >   .size GFp_aes_hw_ctr32_encrypt_blocks,.-GFp_aes_hw_ctr32_encrypt_blocks
       >   ^
       >   /private/tmp/nix-build-MozWire-0.7.0.drv-0/MozWire-0.7.0-vendor.tar.gz/ring/pregenerated/aesv8-armx-linux64.S:407:19: error: unexpected token in '.section' directive
       >   .section .note.GNU-stack,"",%progbits
       >                     ^
       >   thread 'main' panicked at 'execution failed', /private/tmp/nix-build-MozWire-0.7.0.drv-0/MozWire-0.7.0-vendor.tar.gz/ring/build.rs:664:9
       >   note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```
cobalt (broken on master):
```
error: builder for '/nix/store/9hfd8v743228cpq09ssd2hb2m6r3vw5g-cobalt-0.17.5.drv' failed with exit code 101;
       last 10 log lines:
       >   cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_aarch64_apple_darwin
       >   cargo:rerun-if-env-changed=HOST_PKG_CONFIG_SYSROOT_DIR
       >   cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR
       >   cargo:rustc-link-search=native=/private/tmp/nix-build-cobalt-0.17.5.drv-0/source/target/aarch64-apple-darwin/release/build/sass-sys-8ce8ec035831d48e/out/build/lib
       >   cargo:rustc-link-lib=static=sass
       >
       >   --- stderr
       >   thread 'main' panicked at 'no c++ library found', /private/tmp/nix-build-cobalt-0.17.5.drv-0/cobalt-0.17.5-vendor.tar.gz/sass-sys/build.rs:80:9
```
eccodes (broken on master):
```
error: builder for '/nix/store/1iwvgxbcm8p4zy9vlhdk83c1xxkfjlxg-eccodes-2.24.2.drv' failed with exit code 1;
       last 10 log lines:
       >
       >   CMake will not be able to correctly generate this project.
       > Call Stack (most recent call first):
       >   cmake/ecbuild_enable_fortran.cmake:46 (enable_language)
       >   CMakeLists.txt:144 (ecbuild_enable_fortran)
       >
       >
       > -- Configuring incomplete, errors occurred!
```
alfis (broken on master):
```
error: builder for '/nix/store/3zxl3bvij93zm7lz4f4najlm9ck1wbp0-alfis-0.7.3.drv' failed with exit code 101;
       last 10 log lines:
       >   cargo:warning=20 errors generated.
       >   exit status: 1
       >
       >   --- stderr
       >
       >
       >   error occurred: Command "/nix/store/630b4hj9z3gj62c4fw3q7sxy1akql5l4-clang-wrapper-11.1.0/bin/cc" "-O3" "-ffunction-sections" "-fdata-sections" "-fPIC" "-arch" "arm64" "-I" "webview.h" "-Wall" "-Wextra" "-x" "objective-c" "-std=c11" "-w" "-DDEBUG" "-DOBJ
C_OLD_DISPATCH_PROTOTYPES=1" "-o" "/private/tmp/nix-build-alfis-0.7.3.drv-0/source/target/aarch64-apple-darwin/release/build/webview-sys-74e297695eb3c632/out/webview_cocoa.o" "-c" "webview_cocoa.c" with args "cc" did not execute successfully (status code exit statu
s: 1).
```
gbl (broken on master):
```
error: builder for '/nix/store/03wjypdfs7bhipfzxfa9sjh6qzk087hs-gbl-0.3.1.drv' failed with exit code 101;
       last 10 log lines:
       >   ^
       >   /private/tmp/nix-build-gbl-0.3.1.drv-0/gbl-0.3.1-vendor.tar.gz/ring/pregenerated/aesv8-armx-linux64.S:223:1: error: unknown directive
       >   .type GFp_aes_hw_ctr32_encrypt_blocks,%function
       >   ^
       >   /private/tmp/nix-build-gbl-0.3.1.drv-0/gbl-0.3.1-vendor.tar.gz/ring/pregenerated/aesv8-armx-linux64.S:402:1: error: unknown directive
       >   .size GFp_aes_hw_ctr32_encrypt_blocks,.-GFp_aes_hw_ctr32_encrypt_blocks
       >   ^
       >   thread 'main' panicked at 'execution failed', /private/tmp/nix-build-gbl-0.3.1.drv-0/gbl-0.3.1-vendor.tar.gz/ring/build.rs:638:9
       >   note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```
gssdp (broken on master):
```
error: builder for '/nix/store/4yr9z967ss06rapmsadbgfsql0v9v2h4-gssdp-1.4.0.1.drv' failed with exit code 1;
       last 10 log lines:
       > Expected Fail:      0
       > Fail:               1
       > Unexpected Pass:    0
       > Skipped:            0
       > Timeout:            0
       >
       > Full log written to /private/tmp/nix-build-gssdp-1.4.0.1.drv-0/gssdp-1.4.0.1/build/meson-logs/testlog.txt
       > FAILED: meson-test
       > /nix/store/k0kx1w6k5q9nsaabjkx1jzky2an6fvmm-meson-0.61.2/bin/meson test --no-rebuild --print-errorlogs
       > ninja: build stopped: subcommand failed.
```
gurk-rs (broken on master):
```
error: builder for '/nix/store/6yl80wmv6paa5ykw2rf36b3i6mjpvcgb-gurk-rs-0.2.3.drv' failed with exit code 101;
       last 10 log lines:
       >   cargo:warning=1 error generated.
       >   exit status: 1
       >
       >   --- stderr
       >
       >
       >   error occurred: Command "/nix/store/630b4hj9z3gj62c4fw3q7sxy1akql5l4-clang-wrapper-11.1.0/bin/cc" "-O3" "-ffunction-sections" "-fdata-sections" "-fPIC" "-arch" "arm64" "-fmodules" "-o" "/private/tmp/nix-build-gurk-rs-0.2.3.drv-0/source/target/aarch64-app
le-darwin/release/build/mac-notification-sys-734da0cc56354164/out/objc/notify.o" "-c" "objc/notify.m" with args "cc" did not execute successfully (status code exit status: 1).
```
jsonwatch (broken on master):
```
error: builder for '/nix/store/rj16ijakbqnjkfwgncnq1cxz5750m5d7-jsonwatch-0.6.0.drv' failed with exit code 101;
       last 10 log lines:
       >   ^
       >   /private/tmp/nix-build-jsonwatch-0.6.0.drv-0/jsonwatch-0.6.0-vendor.tar.gz/ring/pregenerated/aesv8-armx-linux64.S:223:1: error: unknown directive
       >   .type GFp_aes_hw_ctr32_encrypt_blocks,%function
       >   ^
       >   /private/tmp/nix-build-jsonwatch-0.6.0.drv-0/jsonwatch-0.6.0-vendor.tar.gz/ring/pregenerated/aesv8-armx-linux64.S:402:1: error: unknown directive
       >   .size GFp_aes_hw_ctr32_encrypt_blocks,.-GFp_aes_hw_ctr32_encrypt_blocks
       >   ^
       >   thread 'main' panicked at 'execution failed', /private/tmp/nix-build-jsonwatch-0.6.0.drv-0/jsonwatch-0.6.0-vendor.tar.gz/ring/build.rs:643:9
       >   note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```
a52dec (broken on master):
```
error: builder for '/nix/store/2sv4c9r6fa06ni7s6sbgrvw8fkdk4295-a52dec-0.7.4.drv' failed with exit code 2;
       last 10 log lines:
       >     a52dec.o
       >     ../libao/libao.a(audio_out_peak.o)
       > duplicate symbol '___sputc' in:
       >     a52dec.o
       >     ../libao/libao.a(audio_out_peak.o)
       > ld: 28 duplicate symbols for architecture arm64
       > clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
       > make[1]: *** [Makefile:210: a52dec] Error 1
       > make[1]: Leaving directory '/private/tmp/nix-build-a52dec-0.7.4.drv-0/a52dec-0.7.4/src'
       > make: *** [Makefile:152: all-recursive] Error 1
```
mate.mate-menus:
```
error: builder for '/nix/store/rkqw1ymvcfy6wsd7530ibk6riys9783x-mate-menus-1.26.0.drv' failed with exit code 2;
       last 10 log lines:
       > In file included from desktop-entries.c:23:
       > ./desktop-entries.h:24:10: fatal error: 'gio/gdesktopappinfo.h' file not found
       > #include <gio/gdesktopappinfo.h>
       >          ^~~~~~~~~~~~~~~~~~~~~~~
       > 1 error generated.
       > make[2]: *** [Makefile:556: desktop-entries.lo] Error 1
       > make[2]: Leaving directory '/private/tmp/nix-build-mate-menus-1.26.0.drv-0/mate-menus-1.26.0/libmenu'
       > make[1]: *** [Makefile:465: all-recursive] Error 1
       > make[1]: Leaving directory '/private/tmp/nix-build-mate-menus-1.26.0.drv-0/mate-menus-1.26.0'
       > make: *** [Makefile:397: all] Error 2
```
pqrs:
```
error: builder for '/nix/store/44f8mg6jw0s7n65h3gwmhzvgyw6849xb-pqrs-0.1.1.drv' failed with exit code 101;
       last 10 log lines:
       >      |
       >      = help: the trait `Div<u32>` is not implemented for `usize`
       >
       >    Compiling clap v2.33.3
       >    Compiling rand_core v0.6.1
       >    Compiling brotli v3.3.0
       > Some errors have detailed explanations: E0277, E0308.
       > For more information about an error, try `rustc --explain E0277`.
       > error: could not compile `lexical-core` due to 27 previous errors
```
(this is in e.g. pqrs-0.1.1-vendor.tar.gz/lexical-core/src/atof/algorithm/bhcomp.rs:62:24, a great deal of "error[E0277]: cannot divide `usize` by `u32`")
