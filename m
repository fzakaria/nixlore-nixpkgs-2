From: "nigelgbanks" <nigelgbanks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `cargo-watch` build failure on aarch64-darwin
Date: Sat, 22 Jan 2022 20:50:16 +0000
Message-ID: <146349.c1019355766@nixpkgs.nixlore.dev>
In-Reply-To: <146349@nixpkgs.nixlore.dev>
References: <146349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146349#issuecomment-1019355766
X-GitHub-Login: nigelgbanks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`cargo install cargo-watch` works for me I'm using  `github:oxalica/rust-overlay`  with `rust-bin.stable.latest.default`.
```bash
cargo --version 
cargo 1.58.0 (7f08ace4f 2021-11-24)

uname -a
Darwin macbook 21.2.0 Darwin Kernel Version 21.2.0: Sun Nov 28 20:28:41 PST 2021; root:xnu-8019.61.5~1/RELEASE_ARM64_T6000 arm64

nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.2.0, macOS 12.1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - channels(root): `"nixpkgs-22.05pre346778.1caf78f4bf5"`
 - nixpkgs: `/etc/nixpkgs`
# I use flakes so the channels(root) here can be ignored I'm on nixpkgs-21.11-darwin 2c9afd35b57f22dc69803972df147b7a331ee596
```
Building via nix however, fails.
```
error: failed to run custom build command for `mac-notification-sys v0.3.0`

Caused by:
  process didn't exit successfully: `/private/tmp/nix-build-cargo-watch-8.1.1.drv-0/source/target/release/build/mac-notification-sys-35a1d46b2ce92018/build-scri
  --- stdout
  TARGET = Some("aarch64-apple-darwin")
  OPT_LEVEL = Some("3")
  HOST = Some("aarch64-apple-darwin")
  CC_aarch64-apple-darwin = Some("/nix/store/7sfdssd4p5c6gh5dr2j1fy06fxky195q-clang-wrapper-11.1.0/bin/cc")
  CFLAGS_aarch64-apple-darwin = None
  CFLAGS_aarch64_apple_darwin = None
  HOST_CFLAGS = None
  CFLAGS = None
  CRATE_CC_NO_DEFAULTS = None
  DEBUG = Some("false")
  CARGO_CFG_TARGET_FEATURE = None
  running: "/nix/store/7sfdssd4p5c6gh5dr2j1fy06fxky195q-clang-wrapper-11.1.0/bin/cc" "-O3" "-ffunction-sections" "-fdata-sections" "-fPIC" "-arch" "arm64" "-fmo
  cargo:warning=error: unable to open output file '/homeless-shelter/.cache/clang/ModuleCache/34TQMRHFQU7QU/Foundation-20C0ANTXDRONG.pcm': 'No such file or dire
  cargo:warning=In file included from objc/notify.m:1:
  cargo:warning=objc/notify.h:1:9: fatal error: could not build module 'Foundation'
  cargo:warning=#import <Foundation/Foundation.h>
  cargo:warning= ~~~~~~~^
  cargo:warning=error: unable to open output file '/homeless-shelter/.cache/clang/ModuleCache/34TQMRHFQU7QU/ObjectiveC-3KPV63CE69HU8.pcm': 'No such file or dire
  cargo:warning=error: unable to open output file '/homeless-shelter/.cache/clang/ModuleCache/34TQMRHFQU7QU/CoreServices-2ZSMMJ1VHU9R1.pcm': 'No such file or di
  cargo:warning=4 errors generated.
  exit status: 1

  --- stderr


  error occurred: Command "/nix/store/7sfdssd4p5c6gh5dr2j1fy06fxky195q-clang-wrapper-11.1.0/bin/cc" "-O3" "-ffunction-sections" "-fdata-sections" "-fPIC" "-arch


warning: build failed, waiting for other jobs to finish...
error: build failed
```
These files exist on my disk just not in nix:
```bash
/System/Volumes/Data/private/var/folders/xj/2g_69j1504vgc597y35p3r7h00009d/C/clang/ModuleCache/34TQMRHFQU7QU/ObjectiveC-3KPV63CE69HU8.pcm
/private/var/folders/xj/2g_69j1504vgc597y35p3r7h00009d/C/clang/ModuleCache/34TQMRHFQU7QU/ObjectiveC-3KPV63CE69HU8.pcm
```
