From: "iitsdani" <iitsdani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Failed to build `rls` on aarch64-darwin (commit 2da64a81)
Date: Tue, 06 Sep 2022 14:37:27 +0000
Message-ID: <190019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190019
X-GitHub-Login: iitsdani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build `pkgs.rls` from `nixpkgs`, commit [2da64a81](https://github.com/NixOS/nixpkgs/tree/2da64a81275b68fdad38af669afeda43d401e94b)

### Build log
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/8jgm5h4fi5r51j8sccbvd1p6nzw53wyz-rustc-1.63.0-src.tar.gz
source root is rustc-1.63.0-src
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
setting SOURCE_DATE_EPOCH to timestamp 1660005791 of file rustc-1.63.0-src/vendor/yansi/src/windows.rs
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
@nix { "action": "setPhase", "phase": "buildPhase" }
building
Executing cargoBuildHook
/private/tmp/nix-build-rls-1.63.0.drv-0/rustc-1.63.0-src/src/tools/rls /private/tmp/nix-build-rls-1.63.0.drv-0/rustc-1.63.0-src
++ env CC_aarch64-apple-darwin=/nix/store/j8w19vhk1yazy96zm22apalqm1jvvlrg-clang-wrapper-11.1.0/bin/cc CXX_aarch64-apple-darwin=/nix/store/j8w19vhk1yazy96zm22apalqm1jvvlrg-clang-wrapper-11.1.0/bin/c++ CC_aarch64-apple-darwin=/nix/store/j8w19vhk1yazy96zm22apalqm1jvvlrg-clang-wrapper-11.1.0/bin/cc CXX_aarch64-apple-darwin=/nix/store/j8w19vhk1yazy96zm22apalqm1jvvlrg-clang-wrapper-11.1.0/bin/c++ cargo build -j 8 --target aarch64-apple-darwin --frozen --release
[0m[0m[1m[32m   Compiling[0m libc v0.2.126
[0m[0m[1m[32m   Compiling[0m proc-macro2 v1.0.37
[0m[0m[1m[32m   Compiling[0m unicode-xid v0.2.2
[0m[0m[1m[32m   Compiling[0m syn v1.0.91
[0m[0m[1m[32m   Compiling[0m autocfg v1.1.0
[0m[0m[1m[32m   Compiling[0m cfg-if v1.0.0
[0m[0m[1m[32m   Compiling[0m serde_derive v1.0.125
[0m[0m[1m[32m   Compiling[0m serde v1.0.125
[0m[0m[1m[32m   Compiling[0m memchr v2.4.1
[0m[0m[1m[32m   Compiling[0m log v0.4.14
[0m[0m[1m[32m   Compiling[0m pkg-config v0.3.18
[0m[0m[1m[32m   Compiling[0m cfg-if v0.1.10
[0m[0m[1m[32m   Compiling[0m version_check v0.9.3
[0m[0m[1m[32m   Compiling[0m ryu v1.0.5
[0m[0m[1m[32m   Compiling[0m serde_json v1.0.59
[0m[0m[1m[32m   Compiling[0m lazy_static v1.4.0
[0m[0m[1m[32m   Compiling[0m itoa v0.4.6
[0m[0m[1m[32m   Compiling[0m getrandom v0.1.14
[0m[0m[1m[32m   Compiling[0m matches v0.1.8
[0m[0m[1m[32m   Compiling[0m futures-core v0.3.19
[0m[0m[1m[32m   Compiling[0m tinyvec v0.3.4
[0m[0m[1m[32m   Compiling[0m once_cell v1.12.0
[0m[0m[1m[32m   Compiling[0m pin-project-lite v0.2.8
[0m[0m[1m[32m   Compiling[0m regex-syntax v0.6.25
[0m[0m[1m[32m   Compiling[0m futures-channel v0.3.19
[0m[0m[1m[32m   Compiling[0m futures-task v0.3.19
[0m[0m[1m[32m   Compiling[0m futures-sink v0.3.19
[0m[0m[1m[32m   Compiling[0m ppv-lite86 v0.2.8
[0m[0m[1m[32m   Compiling[0m futures-util v0.3.19
[0m[0m[1m[32m   Compiling[0m bytes v1.0.1
[0m[0m[1m[32m   Compiling[0m futures v0.1.31
[0m[0m[1m[32m   Compiling[0m futures-io v0.3.19
[0m[0m[1m[32m   Compiling[0m scopeguard v1.1.0
[0m[0m[1m[32m   Compiling[0m pin-utils v0.1.0
[0m[0m[1m[32m   Compiling[0m regex-automata v0.1.10
[0m[0m[1m[32m   Compiling[0m slab v0.4.2
[0m[0m[1m[32m   Compiling[0m crossbeam-utils v0.8.8
[0m[0m[1m[32m   Compiling[0m smallvec v1.8.1
[0m[0m[1m[32m   Compiling[0m fnv v1.0.7
[0m[0m[1m[32m   Compiling[0m bitflags v1.2.1
[0m[0m[1m[32m   Compiling[0m getrandom v0.2.0
[0m[0m[1m[32m   Compiling[0m parking_lot_core v0.8.5
[0m[0m[1m[32m   Compiling[0m percent-encoding v2.1.0
[0m[0m[1m[32m   Compiling[0m crc32fast v1.2.0
[0m[0m[1m[32m   Compiling[0m termcolor v1.1.2
[0m[0m[1m[32m   Compiling[0m anyhow v1.0.51
[0m[0m[1m[32m   Compiling[0m either v1.6.0
[0m[0m[1m[32m   Compiling[0m hashbrown v0.12.3
[0m[0m[1m[32m   Compiling[0m typenum v1.12.0
[0m[0m[1m[32m   Compiling[0m byteorder v1.3.4
[0m[0m[1m[32m   Compiling[0m heck v0.4.0
[0m[0m[1m[32m   Compiling[0m semver v1.0.3
[0m[0m[1m[32m   Compiling[0m humantime v2.0.1
[0m[0m[1m[32m   Compiling[0m core-foundation-sys v0.8.0
[0m[0m[1m[32m   Compiling[0m same-file v1.0.6
[0m[0m[1m[32m   Compiling[0m curl v0.4.43
[0m[0m[1m[32m   Compiling[0m crossbeam-epoch v0.9.6
[0m[0m[1m[32m   Compiling[0m percent-encoding v1.0.1
[0m[0m[1m[32m   Compiling[0m os_str_bytes v6.0.0
[0m[0m[1m[32m   Compiling[0m unicode-width v0.1.8
[0m[0m[1m[32m   Compiling[0m strsim v0.10.0
[0m[0m[1m[32m   Compiling[0m textwrap v0.15.0
[0m[0m[1m[32m   Compiling[0m camino v1.0.5
[0m[0m[1m[32m   Compiling[0m rayon-core v1.9.3
[0m[0m[1m[32m   Compiling[0m utf8parse v0.1.1
[0m[0m[1m[32m   Compiling[0m tower-service v0.3.1
[0m[0m[1m[32m   Compiling[0m hex v0.3.2
[0m[0m[1m[32m   Compiling[0m quick-error v1.2.3
[0m[0m[1m[32m   Compiling[0m static_assertions v1.1.0
[0m[0m[1m[32m   Compiling[0m remove_dir_all v0.5.3
[0m[0m[1m[32m   Compiling[0m fst v0.4.5
[0m[0m[1m[32m   Compiling[0m rustfmt-nightly v1.5.1 (/private/tmp/nix-build-rls-1.63.0.drv-0/rustc-1.63.0-src/src/tools/rustfmt)
[0m[0m[1m[32m   Compiling[0m yansi-term v0.1.2
[0m[0m[1m[32m   Compiling[0m shell-escape v0.1.5
[0m[0m[1m[32m   Compiling[0m hex v0.4.2
[0m[0m[1m[32m   Compiling[0m rustc_tools_util v0.2.0
[0m[0m[1m[32m   Compiling[0m lazycell v1.3.0
[0m[0m[1m[32m   Compiling[0m bytesize v1.0.1
[0m[0m[1m[32m   Compiling[0m json v0.12.4
[0m[0m[1m[32m   Compiling[0m unicode-segmentation v1.9.0
[0m[0m[1m[32m   Compiling[0m opener v0.5.0
[0m[0m[1m[32m   Compiling[0m glob v0.3.0
[0m[0m[1m[32m   Compiling[0m bytecount v0.6.2
[0m[0m[1m[32m   Compiling[0m home v0.5.3
[0m[0m[1m[32m   Compiling[0m pathdiff v0.2.1
[0m[0m[1m[32m   Compiling[0m unicode_categories v0.1.1
[0m[0m[1m[32m   Compiling[0m diff v0.1.12
[0m[0m[1m[32m   Compiling[0m ordslice v0.3.0
[0m[0m[1m[32m   Compiling[0m instant v0.1.12
[0m[0m[1m[32m   Compiling[0m tokio v1.8.4
[0m[0m[1m[32m   Compiling[0m lock_api v0.4.7
[0m[0m[1m[32m   Compiling[0m indexmap v1.9.1
[0m[0m[1m[32m   Compiling[0m memoffset v0.6.5
[0m[0m[1m[32m   Compiling[0m rayon v1.5.3
[0m[0m[1m[32m   Compiling[0m unicode-bidi v0.3.4
[0m[0m[1m[32m   Compiling[0m thread_local v1.1.4
[0m[0m[1m[32m   Compiling[0m unicode-normalization v0.1.13
[0m[0m[1m[32m   Compiling[0m proc-macro-error-attr v1.0.4
[0m[0m[1m[32m   Compiling[0m unicase v2.6.0
[0m[0m[1m[32m   Compiling[0m proc-macro-error v1.0.4
[0m[0m[1m[32m   Compiling[0m im-rc v15.0.0
[0m[0m[1m[32m   Compiling[0m form_urlencoded v1.0.1
[0m[0m[1m[32m   Compiling[0m itertools v0.10.1
[0m[0m[1m[32m   Compiling[0m walkdir v2.3.2
[0m[0m[1m[32m   Compiling[0m getopts v0.2.21
[0m[0m[1m[32m   Compiling[0m clap_lex v0.2.2
[0m[0m[1m[32m   Compiling[0m vte v0.3.3
[0m[0m[1m[32m   Compiling[0m humantime v1.3.0
[0m[0m[1m[32m   Compiling[0m kstring v2.0.0
[0m[0m[1m[32m   Compiling[0m annotate-snippets v0.9.1
[0m[0m[1m[32m   Compiling[0m rls v1.41.0 (/private/tmp/nix-build-rls-1.63.0.drv-0/rustc-1.63.0-src/src/tools/rls)
[0m[0m[1m[32m   Compiling[0m idna v0.2.0
[0m[0m[1m[32m   Compiling[0m idna v0.1.5
[0m[0m[1m[32m   Compiling[0m strip-ansi-escapes v0.1.0
[0m[0m[1m[32m   Compiling[0m num_cpus v1.13.1
[0m[0m[1m[32m   Compiling[0m mio v0.7.14
[0m[0m[1m[32m   Compiling[0m signal-hook-registry v1.2.2
[0m[0m[1m[32m   Compiling[0m atty v0.2.14
[0m[0m[1m[32m   Compiling[0m socket2 v0.4.1
[0m[0m[1m[32m   Compiling[0m commoncrypto-sys v0.2.0
[0m[0m[1m[32m   Compiling[0m filetime v0.2.14
[0m[0m[1m[32m   Compiling[0m dirs-sys-next v0.1.2
[0m[0m[1m[32m   Compiling[0m jobserver v0.1.24
[0m[0m[1m[32m   Compiling[0m dirs-sys v0.3.6
[0m[0m[1m[32m   Compiling[0m aho-corasick v0.7.18
[0m[0m[1m[32m   Compiling[0m bstr v0.2.13
[0m[0m[1m[32m   Compiling[0m combine v4.6.3
[0m[0m[1m[32m   Compiling[0m quote v1.0.18
[0m[0m[1m[32m   Compiling[0m url v1.7.2
[0m[0m[1m[32m   Compiling[0m crossbeam-channel v0.5.4
[0m[0m[1m[32m   Compiling[0m core-foundation v0.9.0
[0m[0m[1m[32m   Compiling[0m bitmaps v2.1.0
[0m[0m[1m[32m   Compiling[0m rand_core v0.5.1
[0m[0m[1m[32m   Compiling[0m rand_core v0.6.2
[0m[0m[1m[32m   Compiling[0m parking_lot v0.11.2
[0m[0m[1m[32m   Compiling[0m commoncrypto v0.2.0
[0m[0m[1m[32m   Compiling[0m tar v0.4.38
[0m[0m[1m[32m   Compiling[0m dirs-next v2.0.0
[0m[0m[1m[32m   Compiling[0m dirs v4.0.0
[0m[0m[1m[32m   Compiling[0m cc v1.0.69
[0m[0m[1m[32m   Compiling[0m regex v1.5.5
[0m[0m[1m[32m   Compiling[0m sized-chunks v0.6.4
[0m[0m[1m[32m   Compiling[0m rand_chacha v0.2.2
[0m[0m[1m[32m   Compiling[0m rand_xoshiro v0.4.0
[0m[0m[1m[32m   Compiling[0m crossbeam-deque v0.8.1
[0m[0m[1m[32m   Compiling[0m rand_chacha v0.3.0
[0m[0m[1m[32m   Compiling[0m crypto-hash v0.3.4
[0m[0m[1m[32m   Compiling[0m term v0.7.0
[0m[0m[1m[32m   Compiling[0m libz-sys v1.1.3
[0m[0m[1m[32m   Compiling[0m openssl-sys v0.9.72
[0m[0m[1m[32m   Compiling[0m libnghttp2-sys v0.1.4+1.41.0
[0m[0m[1m[32m   Compiling[0m libssh2-sys v0.2.23
[0m[0m[1m[32m   Compiling[0m curl-sys v0.4.55+curl-7.83.1
[0m[0m[1m[32m   Compiling[0m libgit2-sys v0.13.2+1.4.2
[0m[0m[1m[32m   Compiling[0m globset v0.4.5
[0m[0m[1m[32m   Compiling[0m env_logger v0.9.0
[0m[0m[1m[32m   Compiling[0m env_logger v0.7.1
[0m[0m[1m[32m   Compiling[0m rand v0.7.3
[0m[0m[1m[32m   Compiling[0m tokio-util v0.6.7
[0m[0m[1m[32m   Compiling[0m tokio-stream v0.1.7
[0m[0m[1m[32m   Compiling[0m rand v0.8.5
[0m[0m[1m[32m   Compiling[0m ignore v0.4.17
[0m[0m[1m[32m   Compiling[0m futures-macro v0.3.19
[0m[0m[1m[32m   Compiling[0m derive_more v0.99.9
[0m[0m[1m[32m   Compiling[0m thiserror-impl v1.0.30
[0m[0m[1m[32m   Compiling[0m derive-new v0.5.8
[0m[0m[1m[32m   Compiling[0m rustfmt-config_proc_macro v0.2.0 (/private/tmp/nix-build-rls-1.63.0.drv-0/rustc-1.63.0-src/src/tools/rustfmt/config_proc_macro)
[0m[0m[1m[32m   Compiling[0m serde_repr v0.1.6
[0m[0m[1m[32m   Compiling[0m tempfile v3.2.0
[0m[0m[1m[32m   Compiling[0m clap_derive v3.2.5
[0m[0m[1m[32m   Compiling[0m thiserror v1.0.30
[0m[0m[1m[32m   Compiling[0m flate2 v1.0.16
[0m[0m[1m[32m   Compiling[0m cargo-util v0.2.1 (/private/tmp/nix-build-rls-1.63.0.drv-0/rustc-1.63.0-src/src/tools/cargo/crates/cargo-util)
[0m[0m[1m[32m   Compiling[0m clap v3.2.5
[0m[0m[1m[32m   Compiling[0m cargo v0.64.0 (/private/tmp/nix-build-rls-1.63.0.drv-0/rustc-1.63.0-src/src/tools/cargo)
[0m[0m[1m[32m   Compiling[0m futures-executor v0.3.19
[0m[0m[1m[32m   Compiling[0m futures v0.3.19
[0m[0m[1m[32m   Compiling[0m toml v0.5.7
[0m[0m[1m[32m   Compiling[0m url v2.2.2
[0m[0m[1m[32m   Compiling[0m rls-span v0.5.3
[0m[0m[1m[32m   Compiling[0m racer-interner v0.1.0 (/private/tmp/nix-build-rls-1.63.0.drv-0/rustc-1.63.0-src/src/tools/rls/racer/interner)
[0m[0m[1m[32m   Compiling[0m cargo-platform v0.1.2
[0m[0m[1m[32m   Compiling[0m toml_edit v0.14.3
[0m[0m[1m[32m   Compiling[0m os_info v3.0.7
[0m[0m[1m[32m   Compiling[0m cargo-platform v0.1.2 (/private/tmp/nix-build-rls-1.63.0.drv-0/rustc-1.63.0-src/src/tools/cargo/crates/cargo-platform)
[0m[0m[1m[32m   Compiling[0m serde_ignored v0.1.2
[0m[0m[1m[32m   Compiling[0m parity-tokio-ipc v0.9.0
[0m[0m[1m[32m   Compiling[0m jsonrpc-core v18.0.0
[0m[0m[1m[32m   Compiling[0m rustc-workspace-hack v1.0.0 (/private/tmp/nix-build-rls-1.63.0.drv-0/rustc-1.63.0-src/src/tools/rustc-workspace-hack)
[0m[0m[1m[32m   Compiling[0m rustfix v0.6.1
[0m[0m[1m[32m   Compiling[0m lsp-types v0.60.0
[0m[0m[1m[32m   Compiling[0m proc-macro-crate v0.1.5
[0m[0m[1m[32m   Compiling[0m rls-data v0.19.1
[0m[0m[1m[32m   Compiling[0m rls-vfs v0.8.0
[0m[0m[1m[32m   Compiling[0m racer-cargo-metadata v0.1.2 (/private/tmp/nix-build-rls-1.63.0.drv-0/rustc-1.63.0-src/src/tools/rls/racer/metadata)
[0m[0m[1m[32m   Compiling[0m cargo_metadata v0.14.0
[0m[0m[1m[32m   Compiling[0m jsonrpc-server-utils v18.0.0
[0m[0m[1m[32m   Compiling[0m jsonrpc-pubsub v18.0.0
[0m[0m[1m[32m   Compiling[0m jsonrpc-derive v18.0.0
[0m[0m[1m[32m   Compiling[0m rls-analysis v0.18.3 (/private/tmp/nix-build-rls-1.63.0.drv-0/rustc-1.63.0-src/src/tools/rls/rls-analysis)
[0m[0m[1m[32m   Compiling[0m racer v2.2.2 (/private/tmp/nix-build-rls-1.63.0.drv-0/rustc-1.63.0-src/src/tools/rls/racer)
[0m[0m[1m[32m   Compiling[0m jsonrpc-ipc-server v18.0.0
[0m[0m[1m[32m   Compiling[0m jsonrpc-client-transports v18.0.0
[0m[0m[1m[32m   Compiling[0m jsonrpc-core-client v18.0.0
[0m[0m[1m[32m   Compiling[0m rls-ipc v0.1.0 (/private/tmp/nix-build-rls-1.63.0.drv-0/rustc-1.63.0-src/src/tools/rls/rls-ipc)
[0m[0m[1m[32m   Compiling[0m rls-rustc v0.6.0 (/private/tmp/nix-build-rls-1.63.0.drv-0/rustc-1.63.0-src/src/tools/rls/rls-rustc)
[0m[0m[1m[32m   Compiling[0m crates-io v0.34.0 (/private/tmp/nix-build-rls-1.63.0.drv-0/rustc-1.63.0-src/src/tools/cargo/crates/crates-io)
[0m[0m[1m[32m   Compiling[0m git2 v0.14.2
[0m[0m[1m[32m   Compiling[0m git2-curl v0.15.0
[0m[1m[33mwarning[0m[0m[1m: field `clippy_preference` is never read[0m
[0m   [0m[0m[1m[38;5;12m--> [0m[0msrc/tools/rls/rls/src/build/rustc.rs:215:5[0m
[0m    [0m[0m[1m[38;5;12m|[0m
[0m[1m[38;5;12m212[0m[0m [0m[0m[1m[38;5;12m|[0m[0m [0m[0mstruct RlsRustcCalls {[0m
[0m    [0m[0m[1m[38;5;12m| [0m[0m       [0m[0m[1m[38;5;12m-------------[0m[0m [0m[0m[1m[38;5;12mfield in this struct[0m
[0m[1m[38;5;12m...[0m
[0m[1m[38;5;12m215[0m[0m [0m[0m[1m[38;5;12m|[0m[0m [0m[0m    clippy_preference: ClippyPreference,[0m
[0m    [0m[0m[1m[38;5;12m| [0m[0m    [0m[0m[1m[33m^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^[0m
[0m    [0m[0m[1m[38;5;12m|[0m
[0m    [0m[0m[1m[38;5;12m= [0m[0m[1mnote[0m[0m: `#[warn(dead_code)]` on by default[0m
[0m    [0m[0m[1m[38;5;12m= [0m[0m[1mnote[0m[0m: `RlsRustcCalls` has a derived impl for the trait `Clone`, but this is intentionally ignored during dead code analysis[0m

[0m[0m[1m[33mwarning[0m[1m:[0m `rls` (lib) generated 1 warning
[0m[0m[1m[32m    Finished[0m release [optimized] target(s) in 1m 52s
/private/tmp/nix-build-rls-1.63.0.drv-0/rustc-1.63.0-src
Executing cargoInstallPostBuildHook
Finished cargoInstallPostBuildHook
Finished cargoBuildHook
buildPhase completed in 1 minutes 53 seconds
@nix { "action": "setPhase", "phase": "checkPhase" }
running tests
Executing cargoCheckHook
/private/tmp/nix-build-rls-1.63.0.drv-0/rustc-1.63.0-src/src/tools/rls /private/tmp/nix-build-rls-1.63.0.drv-0/rustc-1.63.0-src
++ cargo test -j 8 --release --target aarch64-apple-darwin --frozen -- --test-threads=8
[0m[0m[1m[32m   Compiling[0m difference v2.0.0
[0m[0m[1m[32m   Compiling[0m lsp-codec v0.3.0
[0m[1m[33mwarning[0m[0m[1m: field `clippy_preference` is never read[0m
[0m   [0m[0m[1m[38;5;12m--> [0m[0msrc/tools/rls/rls/src/build/rustc.rs:215:5[0m
[0m    [0m[0m[1m[38;5;12m|[0m
[0m[1m[38;5;12m212[0m[0m [0m[0m[1m[38;5;12m|[0m[0m [0m[0mstruct RlsRustcCalls {[0m
[0m    [0m[0m[1m[38;5;12m| [0m[0m       [0m[0m[1m[38;5;12m-------------[0m[0m [0m[0m[1m[38;5;12mfield in this struct[0m
[0m[1m[38;5;12m...[0m
[0m[1m[38;5;12m215[0m[0m [0m[0m[1m[38;5;12m|[0m[0m [0m[0m    clippy_preference: ClippyPreference,[0m
[0m    [0m[0m[1m[38;5;12m| [0m[0m    [0m[0m[1m[33m^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^[0m
[0m    [0m[0m[1m[38;5;12m|[0m
[0m    [0m[0m[1m[38;5;12m= [0m[0m[1mnote[0m[0m: `#[warn(dead_code)]` on by default[0m
[0m    [0m[0m[1m[38;5;12m= [0m[0m[1mnote[0m[0m: `RlsRustcCalls` has a derived impl for the trait `Clone`, but this is intentionally ignored during dead code analysis[0m

[0m[0m[1m[33mwarning[0m[1m:[0m `rls` (lib) generated 1 warning
[0m[0m[1m[32m   Compiling[0m rls v1.41.0 (/private/tmp/nix-build-rls-1.63.0.drv-0/rustc-1.63.0-src/src/tools/rls)
[0m[0m[1m[33mwarning[0m[1m:[0m `rls` (lib test) generated 1 warning (1 duplicate)
[0m[0m[1m[32m    Finished[0m release [optimized] target(s) in 12.15s
[0m[0m[1m[32m     Running[0m unittests rls/src/lib.rs (/private/tmp/nix-build-rls-1.63.0.drv-0/rustc-1.63.0-src/target/aarch64-apple-darwin/release/deps/rls-0acb5ccf928b7a86)

running 69 tests
test actions::diagnostics::diagnostic_message_test::macro_expected_token_nested_expansion ... [32mok(B[m
test actions::diagnostics::diagnostic_message_test::message_consider_borrowing ... [32mok(B[m
test actions::diagnostics::diagnostic_message_test::message_mismatched_types ... [32mok(B[m
test actions::diagnostics::diagnostic_message_test::macro_error_no_trait ... [32mok(B[m
test actions::diagnostics::diagnostic_message_test::message_move_out_of_borrow ... [32mok(B[m
test actions::diagnostics::diagnostic_message_test::message_cannot_find_type ... [32mok(B[m
test actions::diagnostics::diagnostic_message_test::message_not_mutable ... [32mok(B[m
test actions::diagnostics::diagnostic_message_test::message_clippy_identity_op ... [32mok(B[m
test actions::diagnostics::diagnostic_message_test::message_unused_use ... [32mok(B[m
test actions::diagnostics::diagnostic_suggestion_test::suggest_macro_error_no_trait ... [32mok(B[m
test actions::diagnostics::diagnostic_suggestion_test::suggest_use_when_cannot_find_type ... [32mok(B[m
test actions::diagnostics::diagnostic_message_test::message_use_after_move ... [32mok(B[m
test actions::diagnostics::diagnostic_message_test::message_type_annotations_needed ... [32mok(B[m
test actions::diagnostics::diagnostic_suggestion_test::suggest_mut_when_not_mut ... [32mok(B[m
test actions::diagnostics::diagnostic_suggestion_test::suggest_clippy_const_static ... [32mok(B[m
test actions::format::tests::no_empty_file_lines ... [32mok(B[m
test actions::hover::test::test_extract_decl_multiline_empty_function ... [32mok(B[m
test actions::hover::test::test_extract_decl ... [32mok(B[m
test actions::hover::test::test_extract_docs_attributes ... [32mok(B[m
test actions::hover::test::test_extract_docs_comment_first_line ... [32mok(B[m
test actions::hover::test::test_extract_docs_empty_line_before_decl ... [32mok(B[m
test actions::hover::test::test_extract_docs_comment_block ... [32mok(B[m
test actions::hover::test::test_extract_docs_module_docs ... [32mok(B[m
test actions::hover::test::test_extract_docs_module_docs_with_attribute ... [32mok(B[m
test actions::hover::test::test_noindent ... [32mok(B[m
test actions::hover::test::test_extract_docs_module_docs_no_copyright ... [32mok(B[m
test actions::hover::test::test_process_docs_bash_block ... [32mok(B[m
test actions::hover::test::test_process_docs_racer_returns_extra_slashes ... [32mok(B[m
test actions::hover::test::test_process_docs_rust_blocks ... [32mok(B[m
test actions::requests::test::test_sort_deglob_str ... [32mok(B[m
test actions::test::did_save_relevant_files ... [32mok(B[m
test actions::test::test_find_word_at_pos ... [32mok(B[m
test build::auto_tune_build_wait_no_config ... [32mok(B[m
test actions::test::file_watch_relevant_files ... [32mok(B[m
test build::cargo::test::test_dedup_flags ... [32mok(B[m
test build::cargo::test::test_filter_arg ... [32mok(B[m
test build::dont_auto_tune_build_wait_configured ... [32mok(B[m
test actions::test::explicit_edition_from_manifest ... [32mok(B[m
test actions::notifications::test::learn_client_use_change_watched ... [32mok(B[m
test build::external::tests::dirty_units_path_heuristics ... [32mok(B[m
test build::external::tests::topological_sort ... [32mok(B[m
test build::external::tests::dirties_transitive ... [32mok(B[m
test cmd::url_workaround_unc_canonicals ... [32mok(B[m
test config::clippy_preference_from_str ... [32mok(B[m
test config::blacklist_default ... [32mok(B[m
test server::io::tests::read_message_fails_on_empty_input ... [32mok(B[m
test server::io::tests::read_message_fails_when_content_is_not_valid_utf8 ... [32mok(B[m
test server::io::tests::read_message_fails_when_content_type_is_invalid ... [32mok(B[m
test server::io::tests::read_message_fails_when_header_line_is_invalid ... [32mok(B[m
test server::io::tests::read_message_fails_when_input_contains_only_header ... [32mok(B[m
test server::io::tests::read_message_fails_when_length_header_is_missing ... [32mok(B[m
test server::io::tests::read_message_fails_when_length_is_not_numeric ... [32mok(B[m
test server::io::tests::read_message_fails_when_length_is_too_large_integer ... [32mok(B[m
test server::io::tests::read_message_returns_message_from_input_with_multiple_headers ... [32mok(B[m
test server::io::tests::read_message_returns_message_from_valid_lsr_input ... [32mok(B[m
test server::io::tests::read_message_returns_message_from_input_with_unknown_headers ... [32mok(B[m
test server::message::test::deserialize_message_empty_params ... [32mok(B[m
test server::message::test::raw_message_parses_valid_jsonrpc_request_with_numeric_id ... [32mok(B[m
test server::message::test::raw_message_parses_valid_jsonrpc_request_with_string_id ... [32mok(B[m
test server::message::test::raw_message_with_string_id_parses_into_request ... [32mok(B[m
test server::message::test::serialize_message_empty_params ... [32mok(B[m
test server::message::test::serialize_message_no_params ... [32mok(B[m
test server::message::test::test_parse_as_notification ... [32mok(B[m
test server::test::parse_shutdown_object_params ... [32mok(B[m
test server::test::test_use_root_path ... [32mok(B[m
test server::test::test_use_root_uri ... [32mok(B[m
test actions::format::tests::calc_text_edits ... [32mok(B[m
test actions::hover::test::test_format_object ... [32mok(B[m
test actions::hover::test::test_format_method ... [32mok(B[m

test result: [32mok(B[m. 69 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.02s

[0m[0m[1m[32m     Running[0m tests/tooltip.rs (/private/tmp/nix-build-rls-1.63.0.drv-0/rustc-1.63.0-src/target/aarch64-apple-darwin/release/deps/tooltip-d938b75184a53bd2)

running 4 tests
test test_tooltip ... [33mignored(B[m
test test_tooltip_racer ... [33mignored(B[m
test test_tooltip_std ... [33mignored(B[m
test test_tooltip_std_racer ... [33mignored(B[m

test result: [32mok(B[m. 0 passed; 0 failed; 4 ignored; 0 measured; 0 filtered out; finished in 0.00s

/private/tmp/nix-build-rls-1.63.0.drv-0/rustc-1.63.0-src
Finished cargoCheckHook
@nix { "action": "setPhase", "phase": "installPhase" }
installing
Executing cargoInstallHook
Finished cargoInstallHook
@nix { "action": "setPhase", "phase": "fixupPhase" }
post-installation fixup
strip is /nix/store/j8w19vhk1yazy96zm22apalqm1jvvlrg-clang-wrapper-11.1.0/bin/strip
stripping (with command strip and flags -S) in  /nix/store/15rnwgdbvdjgrr9icdf6hp3isl5xinmn-rls-1.63.0/bin
patching script interpreter paths in /nix/store/15rnwgdbvdjgrr9icdf6hp3isl5xinmn-rls-1.63.0
@nix { "action": "setPhase", "phase": "installCheckPhase" }
running install tests
dyld[51343]: Library not loaded: '@rpath/librustc_driver-1033b5af5bf2a3ba.dylib'
  Referenced from: '/nix/store/15rnwgdbvdjgrr9icdf6hp3isl5xinmn-rls-1.63.0/bin/.rls-wrapped'
  Reason: tried: '/nix/store/q5wxadlvfpc6cpfnp8iphcb8zr63iw4n-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/librustc_driver-1033b5af5bf2a3ba.dylib' (no such file), '/nix/store/q5wxadlvfpc6cpfnp8iphcb8zr63iw4n-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/librustc_driver-1033b5af5bf2a3ba.dylib' (no such file), '/usr/local/lib/librustc_driver-1033b5af5bf2a3ba.dylib' (no such file), '/usr/lib/librustc_driver-1033b5af5bf2a3ba.dylib' (no such file)
/nix/store/n0bj0im39g6nagjav9l59hya8rbh2wl6-stdenv-darwin/setup: line 1405: 51343 Abort trap: 6           $out/bin/rls --version
```

### Additional context
Add any other context about the problem here.

### Notify maintainers
@symphorien (maintainer)
@jwiegley ([latest change in the `rls` package](https://github.com/NixOS/nixpkgs/commit/96c0f7e4ddf2104da88ff5a098163b73677d5b2d))

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.6.0, macOS 12.5.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.11.0`
 - channels(ar3s3ru): `"darwin"`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/190019
