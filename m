From: "duckpuppy" <duckpuppy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: topgrade fails to build on darwin x86_64
Date: Wed, 27 Apr 2022 15:05:16 +0000
Message-ID: <170640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170640
X-GitHub-Login: duckpuppy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Building topgrade fails with an error on x86_64 darwin.

### Steps To Reproduce
Steps to reproduce the behavior:
1. nix-build --attr topgrade

### Expected behavior
topgrade builds successfully

### Additional context
Build logs:
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/667x95nwc4b9ldgkzjzpdkqqxzzjaxjn-source
source root is source
Executing cargoSetupPostUnpackHook
unpacking source archive /nix/store/bjifswgnd6w1w3ap03v7aw0fgg07kk8v-topgrade-8.3.0-vendor.tar.gz
Finished cargoSetupPostUnpackHook
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
Executing cargoSetupPostPatchHook
Validating consistency between /private/tmp/nix-build-topgrade-8.3.0.drv-0/source//Cargo.lock and /private/tmp/nix-build-topgrade-8.3.0.drv-0/topgrade-8.3.0-vendor.tar.gz/Cargo.lock
Finished cargoSetupPostPatchHook
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
@nix { "action": "setPhase", "phase": "buildPhase" }
building
Executing cargoBuildHook
++ env CC_x86_64-apple-darwin=/nix/store/jnm93vsz7i25zby30d4z7wwrzqbsakdj-clang-wrapper-11.1.0/bin/cc CXX_x86_64-apple-darwin=/nix/store/jnm93vsz7i25zby30d4z7wwrzqbsakdj-clang-wrapper-11.1.0/bin/c++ CC_x86_64-apple-darwin=/nix/store/jnm93vsz7i25zby30d4z7wwrzqbsakdj-clang-wrapper-11.1.0/bin/cc CXX_x86_64-apple-darwin=/nix/store/jnm93vsz7i25zby30d4z7wwrzqbsakdj-clang-wrapper-11.1.0/bin/c++ cargo build -j 12 --target x86_64-apple-darwin --frozen --release
   Compiling libc v0.2.121
   Compiling proc-macro2 v1.0.36
   Compiling unicode-xid v0.2.2
   Compiling syn v1.0.89
   Compiling cfg-if v1.0.0
   Compiling autocfg v1.1.0
   Compiling memchr v2.4.1
   Compiling cc v1.0.73
   Compiling version_check v0.9.4
   Compiling futures-core v0.3.21
   Compiling log v0.4.16
   Compiling futures-task v0.3.21
   Compiling unicode-segmentation v1.9.0
   Compiling futures-channel v0.3.21
   Compiling serde_derive v1.0.136
   Compiling unicode-width v0.1.9
   Compiling rustversion v1.0.6
   Compiling futures-util v0.3.21
   Compiling regex-syntax v0.6.25
   Compiling pin-project-lite v0.2.8
   Compiling futures-sink v0.3.21
   Compiling pin-utils v0.1.0
   Compiling block v0.1.6
   Compiling futures-io v0.3.21
   Compiling quick-error v1.2.3
   Compiling bitflags v1.3.2
   Compiling slab v0.4.5
   Compiling serde v1.0.136
   Compiling once_cell v1.10.0
   Compiling anyhow v1.0.56
   Compiling termcolor v1.1.3
   Compiling strsim v0.8.0
   Compiling ansi_term v0.12.1
   Compiling vec_map v0.8.2
   Compiling lazy_static v1.4.0
   Compiling topgrade v8.3.0 (/private/tmp/nix-build-topgrade-8.3.0.drv-0/source)
   Compiling bytes v1.1.0
   Compiling same-file v1.0.6
   Compiling either v1.6.1
   Compiling remove_dir_all v0.5.3
   Compiling fastrand v1.7.0
   Compiling glob v0.3.0
   Compiling proc-macro-error-attr v1.0.4
   Compiling proc-macro-error v1.0.4
   Compiling num-traits v0.2.14
   Compiling memoffset v0.6.5
   Compiling num-integer v0.1.44
   Compiling textwrap v0.11.0
   Compiling humantime v1.3.0
   Compiling heck v0.3.3
   Compiling walkdir v2.3.2
   Compiling sys-info v0.9.1
   Compiling mac-notification-sys v0.5.0
   Compiling aho-corasick v0.7.18
   Compiling quote v1.0.16
   Compiling regex v1.5.5
The following warnings were emitted during compilation:

warning: In file included from objc/notify.m:1:
warning: objc/notify.h:1:9: fatal error: 'Cocoa/Cocoa.h' file not found
warning: #import <Cocoa/Cocoa.h>
warning:         ^~~~~~~~~~~~~~~
warning: 1 error generated.

error: failed to run custom build command for `mac-notification-sys v0.5.0`

Caused by:
  process didn't exit successfully: `/private/tmp/nix-build-topgrade-8.3.0.drv-0/source/target/release/build/mac-notification-sys-f385fad53602caf5/build-script-build` (exit status: 1)
  --- stdout
  TARGET = Some("x86_64-apple-darwin")
  OPT_LEVEL = Some("3")
  HOST = Some("x86_64-apple-darwin")
  CC_x86_64-apple-darwin = Some("/nix/store/jnm93vsz7i25zby30d4z7wwrzqbsakdj-clang-wrapper-11.1.0/bin/cc")
  CFLAGS_x86_64-apple-darwin = None
  CFLAGS_x86_64_apple_darwin = None
  HOST_CFLAGS = None
  CFLAGS = None
  CRATE_CC_NO_DEFAULTS = None
  DEBUG = Some("false")
  CARGO_CFG_TARGET_FEATURE = Some("fxsr,sse,sse2,sse3,ssse3")
  running: "/nix/store/jnm93vsz7i25zby30d4z7wwrzqbsakdj-clang-wrapper-11.1.0/bin/cc" "-O3" "-ffunction-sections" "-fdata-sections" "-fPIC" "-m64" "-arch" "x86_64" "-fmodules" "-o" "/private/tmp/nix-build-topgrade-8.3.0.drv-0/source/target/x86_64-apple-darwin/release/build/mac-notification-sys-25faa2b2f656e3c3/out/objc/notify.o" "-c" "objc/notify.m"
  cargo:warning=In file included from objc/notify.m:1:
  cargo:warning=objc/notify.h:1:9: fatal error: 'Cocoa/Cocoa.h' file not found
  cargo:warning=#import <Cocoa/Cocoa.h>
  cargo:warning=        ^~~~~~~~~~~~~~~
  cargo:warning=1 error generated.
  exit status: 1

  --- stderr


  error occurred: Command "/nix/store/jnm93vsz7i25zby30d4z7wwrzqbsakdj-clang-wrapper-11.1.0/bin/cc" "-O3" "-ffunction-sections" "-fdata-sections" "-fPIC" "-m64" "-arch" "x86_64" "-fmodules" "-o" "/private/tmp/nix-build-topgrade-8.3.0.drv-0/source/target/x86_64-apple-darwin/release/build/mac-notification-sys-25faa2b2f656e3c3/out/objc/notify.o" "-c" "objc/notify.m" with args "cc" did not execute successfully (status code exit status: 1).


warning: build failed, waiting for other jobs to finish...
error: build failed
```
I did try to override the derivation using:
```
    (self: super: {
      topgrade = super.topgrade.overrideAttrs
        (oldAttrs: {
          buildInputs = lib.optionals pkgs.stdenv.isDarwin
            (with pkgs.darwin.apple_sdk.frameworks; [ Foundation Cocoa ]);
        });
    })
```
This allowed me to get past the error above (missing `Cocoa.h`), but then I ran into errors linking `libiconv`.  I added `libiconvReal` to the `buildInputs` line, and got past that error - but that led to yet another error.
```
error: linking with `/nix/store/jnm93vsz7i25zby30d4z7wwrzqbsakdj-clang-wrapper-11.1.0/bin/cc` failed: exit status: 1
  |
  = note: "/nix/store/jnm93vsz7i25zby30d4z7wwrzqbsakdj-clang-wrapper-11.1.0/bin/cc" "-m64" "-arch" "x86_64" "/private/tmp/nix-build-topgrade-8.3.0.drv-0/source/target/x86_64-apple-darwin/release/deps/topgrade-f02d26e18ee8917a.topgrade.ec14c5ea-cgu.7.rcgu.o" "-L" "/private/tmp/nix-build-topgrade-8.3.0.drv-0/source/target/x86_64-apple-darwin/release/deps" "-L" "/private/tmp/nix-build-topgrade-8.3.0.drv-0/source/target/release/deps" "-L" "/private/tmp/nix-build-topgrade-8.3.0.drv-0/source/target/x86_64-apple-darwin/release/build/mac-notification-sys-25faa2b2f656e3c3/out" "-L" "/private/tmp/nix-build-topgrade-8.3.0.drv-0/source/target/x86_64-apple-darwin/release/build/sys-info-ec3119b17d6c41e1/out" "-L" "/nix/store/wxg7gf0y8wgb6jmm18b7c5hfmx0gzi9n-rustc-1.60.0/lib/rustlib/x86_64-apple-darwin/lib" "/private/tmp/nix-build-topgrade-8.3.0.drv-0/rustcj4vczc/libmac_notification_sys-5301132a40728390.rlib" "/private/tmp/nix-build-topgrade-8.3.0.drv-0/rustcj4vczc/libsys_info-124ce347abda3c46.rlib" "/nix/store/wxg7gf0y8wgb6jmm18b7c5hfmx0gzi9n-rustc-1.60.0/lib/rustlib/x86_64-apple-darwin/lib/libcompiler_builtins-caab782057aac16e.rlib" "-framework" "Foundation" "-lSystem" "-lobjc" "-liconv" "-lSystem" "-lresolv" "-lc" "-lm" "-liconv" "-L" "/nix/store/wxg7gf0y8wgb6jmm18b7c5hfmx0gzi9n-rustc-1.60.0/lib/rustlib/x86_64-apple-darwin/lib" "-o" "/private/tmp/nix-build-topgrade-8.3.0.drv-0/source/target/x86_64-apple-darwin/release/deps/topgrade-f02d26e18ee8917a" "-Wl,-dead_strip" "-nodefaultlibs"
  = note: Undefined symbols for architecture x86_64:
            "_OBJC_CLASS_$_NSImage", referenced from:
                objc-class-ref in libmac_notification_sys-5301132a40728390.rlib(notify.o)
            "_LSCopyApplicationURLsForBundleIdentifier", referenced from:
                _setApplication in libmac_notification_sys-5301132a40728390.rlib(notify.o)
          ld: symbol(s) not found for architecture x86_64
          clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
```
At this point, I'm at a loss on where to go to fix the build.

### Notify maintainers
@SuperSandro2000

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-darwin"`
 - host os: `Darwin 21.4.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.4`
 - channels(paikens): `"darwin, home-manager, nixpkgs-22.05pre372991.d9e593ed588, nur-duckpuppy, nur-gerschtli, nixos-21.05.4666.7bca80140fc, nixpkgs-master, unstable-22.05pre341453.ac169ec6371, nixpkgs-unstable-21.11pre299378.db6e089456c"`
 - nixpkgs: `/Users/paikens/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/170640
