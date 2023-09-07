From: "jalil-salame" <jalil-salame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gitoxide 0.29.0
Date: Thu, 07 Sep 2023 21:03:03 +0000
Message-ID: <253911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253911
X-GitHub-Login: jalil-salame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Try to build `gitoxide` 0.29.0 on NixOs unstable
2. `nix profile install github:NixOs/nixpkgs/nixos-unstable#gitoxide`
3. See failure to compile

### Build log

nix log *(click to expand)*
```console
$ nix log /nix/store/c4pp1iqchgh0xh4khx6bc0q5aw2877zc-gitoxide-0.29.0.drv
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/77sk0ww52yqqss3hfpk12l476v1jpyb9-source
source root is source
Executing cargoSetupPostUnpackHook
unpacking source archive /nix/store/1gilkq07gkqpb1jr6q1dd8hs6grkg8a1-gitoxide-0.29.0-vendor.tar.gz
Finished cargoSetupPostUnpackHook
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/gitoxide-0.29.0-vendor.tar.gz/Cargo.lock
Finished cargoSetupPostPatchHook
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
@nix { "action": "setPhase", "phase": "buildPhase" }
building
Executing cargoBuildHook
++ env CC_x86_64-unknown-linux-gnu=/nix/store/v1wa8ysdv5lc516fbh25m8ysigwv1k20-gcc-wrapper-12.3.0/bin/cc CXX_x86_64-unknown-linux-gnu=/nix/store/v1wa8ysdv5lc516fbh25m8ysigwv1k20-gcc-wrapper-12.3.0/bin/c++ CC_x86_64-unknown-linux-gnu=/nix/store/v1wa8ysdv5lc516fbh25m8ysigwv1k20-gcc-wrapper-12.3.0/bin/cc CXX_x86_64-unknown-linux-gnu=/nix/store/v1wa8ysdv5lc516fbh25m8ysigwv1k20-gcc-wrapper-12.3.0/bin/c++ cargo build -j 12 --target x86_64-unknown-linux-gnu --frozen --release
   Compiling libc v0.2.147
   Compiling proc-macro2 v1.0.66
   Compiling unicode-ident v1.0.11
   Compiling autocfg v1.1.0
   Compiling cfg-if v1.0.0
   Compiling serde v1.0.185
   Compiling cc v1.0.79
   Compiling once_cell v1.18.0
   Compiling memchr v2.5.0
   Compiling thiserror v1.0.44
   Compiling scopeguard v1.2.0
   Compiling crossbeam-utils v0.8.16
   Compiling version_check v0.9.4
   Compiling log v0.4.19
   Compiling futures-core v0.3.28
   Compiling regex-syntax v0.7.4
   Compiling parking_lot_core v0.9.8
   Compiling tracing-core v0.1.31
   Compiling signal-hook v0.3.17
   Compiling lock_api v0.4.10
   Compiling memoffset v0.9.0
   Compiling bitflags v1.3.2
   Compiling crossbeam-epoch v0.9.15
   Compiling typenum v1.16.0
   Compiling time-core v0.1.1
   Compiling itoa v1.0.9
   Compiling time-macros v0.2.10
   Compiling generic-array v0.14.7
   Compiling io-lifetimes v1.0.11
   Compiling quote v1.0.31
   Compiling pin-project-lite v0.2.10
   Compiling num_threads v0.1.6
   Compiling unicode-width v0.1.10
   Compiling syn v2.0.29
   Compiling cmake v0.1.50
   Compiling rustix v0.37.23
   Compiling event-listener v2.5.3
   Compiling fastrand v1.9.0
   Compiling crossbeam-deque v0.8.3
   Compiling libz-ng-sys v1.1.12
   Compiling concurrent-queue v2.2.0
   Compiling regex-automata v0.3.3
   Compiling crossbeam-channel v0.5.8
   Compiling polling v2.8.0
   Compiling slab v0.4.8
   Compiling signal-hook-registry v1.4.1
   Compiling mio v0.8.8
   Compiling waker-fn v1.1.0
   Compiling cassowary v0.3.0
   Compiling unicode-segmentation v1.10.1
   Compiling crossbeam-queue v0.3.8
   Compiling signal-hook-mio v0.2.3
   Compiling linux-raw-sys v0.3.8
   Compiling rayon-core v1.11.0
   Compiling crc32fast v1.3.2
   Compiling time v0.3.23
   Compiling futures-io v0.3.28
   Compiling parking v2.1.0
   Compiling futures-channel v0.3.28
   Compiling futures-lite v1.13.0
   Compiling num_cpus v1.16.0
   Compiling socket2 v0.4.9
   Compiling sha1-asm v0.5.1
   Compiling gix-trace v0.1.3 (/build/source/gix-trace)
   Compiling async-io v1.13.0
   Compiling futures-sink v0.3.28
   Compiling either v1.8.1
   Compiling adler v1.0.2
   Compiling miniz_oxide v0.7.1
   Compiling block-buffer v0.10.4
   Compiling crypto-common v0.1.6
   Compiling async-channel v1.9.0
   Compiling async-lock v2.7.0
   Compiling ansi_term v0.12.1
   Compiling humantime v2.1.0
   Compiling digest v0.10.7
   Compiling rayon v1.7.0
   Compiling crossbeam v0.8.2
   Compiling atty v0.2.14
   Compiling human_format v1.0.3
   Compiling cpufeatures v0.2.9
   Compiling same-file v1.0.6
   Compiling sha1 v0.10.5
   Compiling walkdir v2.3.3
   Compiling bytes v1.4.0
   Compiling sha1_smol v1.0.0
   Compiling num-traits v0.2.15
   Compiling home v0.5.5
   Compiling winnow v0.5.14
   Compiling ahash v0.8.3
   Compiling getrandom v0.2.10
   Compiling memmap2 v0.7.1
   Compiling pkg-config v0.3.27
   Compiling allocator-api2 v0.2.16
   Compiling tempfile v3.6.0
   Compiling vcpkg v0.2.15
   Compiling btoi v0.4.3
   Compiling hashbrown v0.14.0
   Compiling jwalk v0.8.1
   Compiling serde_derive v1.0.185
   Compiling thiserror-impl v1.0.44
   Compiling rustix v0.38.4
   Compiling linux-raw-sys v0.4.3
   Compiling unicode-bom v2.0.2
   Compiling static_assertions v1.1.0
   Compiling tinyvec_macros v0.1.1
   Compiling fastrand v2.0.0
   Compiling tinyvec v1.6.0
   Compiling libz-sys v1.1.12
   Compiling gix-utils v0.1.5 (/build/source/gix-utils)
   Compiling openssl-sys v0.9.90
   Compiling percent-encoding v2.3.0
   Compiling unicode-bidi v0.3.13
   Compiling form_urlencoded v1.2.0
   Compiling curl-sys v0.4.63+curl-8.1.2
   Compiling filetime v0.2.21
   Compiling unicode-normalization v0.1.22
   Compiling encoding_rs v0.8.32
   Compiling curl v0.4.44
   Compiling hashbrown v0.12.3
   Compiling syn v1.0.109
   Compiling gix-chunk v0.4.4 (/build/source/gix-chunk)
   Compiling gix-bitmap v0.2.7 (/build/source/gix-bitmap)
   Compiling idna v0.4.0
   Compiling lazy_static v1.4.0
   Compiling openssl-probe v0.1.5
   Compiling arrayvec v0.7.4
   Compiling imara-diff v0.1.5
   Compiling uluru v3.0.0
   Compiling libsqlite3-sys v0.26.0
   Compiling xattr v0.2.3
   Compiling url v2.4.0
   Compiling utf8parse v0.2.1
   Compiling base64 v0.21.2
   Compiling clru v0.6.1
   Compiling byteorder v1.4.3
   Compiling minimal-lexical v0.2.1
   Compiling overload v0.1.1
   Compiling nu-ansi-term v0.46.0
   Compiling nom v7.1.3
   Compiling anstyle-parse v0.2.1
   Compiling tar v0.4.39
   Compiling sharded-slab v0.1.4
   Compiling tracing-log v0.1.3
   Compiling tracing-attributes v0.1.26
   Compiling io-close v0.3.7
   Compiling is-docker v0.2.0
   Compiling thread_local v1.1.7
   Compiling anstyle v1.0.1
   Compiling serde_json v1.0.103
   Compiling colorchoice v1.0.0
   Compiling anstyle-query v1.0.0
   Compiling arc-swap v1.6.0
   Compiling anyhow v1.0.72
   Compiling is-wsl v0.4.0
   Compiling hashlink v0.8.3
   Compiling regex v1.9.1
   Compiling strsim v0.10.0
   Compiling pathdiff v0.2.1
   Compiling fallible-iterator v0.2.0
   Compiling bytecount v0.6.3
   Compiling fallible-streaming-iterator v0.1.9
   Compiling ryu v1.0.15
   Compiling clap_lex v0.5.0
   Compiling tracing v0.1.37
   Compiling heck v0.4.1
   Compiling fnv v1.0.7
   Compiling papergrid v0.7.1
   Compiling open v5.0.0
   Compiling clap_derive v4.3.12
   Compiling itertools v0.11.0
   Compiling sysinfo v0.29.5
   Compiling termcolor v1.2.0
   Compiling gitoxide v0.29.0 (/build/source)
thread 'main' panicked at 'cargo metadata failure: error: Package `gix-features v0.33.0 (/build/source/gix-features)` does not have feature `prodash`. It has an optional dependency with that name, but that dependency uses the "dep:" syntax in the features table, so it does not have an implicit feature with that name.
', cargo-auditable/src/collect_audit_data.rs:77:9
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
error: could not compile `gitoxide` (build script)
warning: build failed, waiting for other jobs to finish...
```
### Additional context

It seems to be an issue with enabling a feature which no longer exists:
> thread 'main' panicked at 'cargo metadata failure: error: Package `gix-features v0.33.0 (/build/source/gix-features)` does not have feature `prodash`. It has an optional dependency with that name, but that dependency uses the "dep:" syntax in the features table, so it does not have an implicit feature with that name.

I am pretty sure the error was introduced between `github:NixOS/nixpkgs/e56990880811a451abd32515698c712788be5720` and
`github:NixOS/nixpkgs/0bffda19b8af722f8069d09d8b6a24594c80b352`.

### Notify maintainers

@syberant

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.51, NixOS, 23.11 (Tapir), 23.11.20230902.e569908`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/253911
