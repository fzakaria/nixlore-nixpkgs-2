From: "jhvst" <jhvst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: himalaya v0.8.4 on darwin wants pkgs.darwin.Security
Date: Sat, 26 Aug 2023 19:20:13 +0000
Message-ID: <251656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251656
X-GitHub-Login: jhvst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `programs.himalaya.enable = true;`
2. himalaya fails to build

### Build log

```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/sfpkcyaik8wa50wf2p3kvb5jp2b5631v-source
source root is source
Executing cargoSetupPostUnpackHook
unpacking source archive /nix/store/0mpxwa7g0iy337dzircizmjp11614dpi-himalaya-0.8.4-vendor.tar.gz
Finished cargoSetupPostUnpackHook
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
Executing cargoSetupPostPatchHook
Validating consistency between /private/tmp/nix-build-himalaya-0.8.4.drv-1/source/Cargo.lock and /private/tmp/nix-build-himalaya-0.8.4.drv-1/himalaya-0.8.4-vendor.tar.gz/Cargo.lock
Finished cargoSetupPostPatchHook
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
@nix { "action": "setPhase", "phase": "buildPhase" }
building
Executing cargoBuildHook
++ env CC_aarch64-apple-darwin=/nix/store/y432q34aj5h9qn5qzm4w066j5l5dhmd2-clang-wrapper-11.1.0/bin/cc CXX_aarch64-apple-darwin=/nix/store/y432q34aj5h9qn5qzm4w066j5l5dhmd2-clang-wrapper-11.1.0/bin/c++ CC_aarch64-apple-darwin=/nix/store/y432q34aj5h9qn5qzm4w066j5l5dhmd2-clang-wrapper-11.1.0/bin/cc CXX_aarch64-apple-darwin=/nix/store/y432q34aj5h9qn5qzm4w066j5l5dhmd2-clang-wrapper-11.1.0/bin/c++ cargo build -j 8 --target aarch64-apple-darwin --frozen --release --no-default-features --features=imap-backend,smtp-sender
[0m[0m[1m[32m   Compiling[0m libc v0.2.137
[0m[0m[1m[32m   Compiling[0m cfg-if v1.0.0
[0m[0m[1m[32m   Compiling[0m proc-macro2 v1.0.56
[0m[0m[1m[32m   Compiling[0m quote v1.0.26
[0m[0m[1m[32m   Compiling[0m unicode-ident v1.0.5
[0m[0m[1m[32m   Compiling[0m autocfg v1.1.0
[0m[0m[1m[32m   Compiling[0m version_check v0.9.4
[0m[0m[1m[32m   Compiling[0m syn v1.0.104
[0m[0m[1m[32m   Compiling[0m memchr v2.5.0
[0m[0m[1m[32m   Compiling[0m log v0.4.17
[0m[0m[1m[32m   Compiling[0m once_cell v1.16.0
[0m[0m[1m[32m   Compiling[0m serde_derive v1.0.160
[0m[0m[1m[32m   Compiling[0m serde v1.0.160
[0m[0m[1m[32m   Compiling[0m syn v2.0.15
[0m[0m[1m[32m   Compiling[0m jobserver v0.1.26
[0m[0m[1m[32m   Compiling[0m cc v1.0.77
[0m[0m[1m[32m   Compiling[0m pin-project-lite v0.2.9
[0m[0m[1m[32m   Compiling[0m untrusted v0.7.1
[0m[0m[1m[32m   Compiling[0m bytes v1.4.0
[0m[0m[1m[32m   Compiling[0m tokio v1.25.0
[0m[0m[1m[32m   Compiling[0m ahash v0.7.6
[0m[0m[1m[32m   Compiling[0m typenum v1.16.0
[0m[0m[1m[32m   Compiling[0m generic-array v0.14.7
[0m[0m[1m[32m   Compiling[0m futures-core v0.3.25
[0m[0m[1m[32m   Compiling[0m pkg-config v0.3.26
[0m[0m[1m[32m   Compiling[0m scopeguard v1.1.0
[0m[0m[1m[32m   Compiling[0m getrandom v0.2.8
[0m[0m[1m[32m   Compiling[0m slab v0.4.7
[0m[0m[1m[32m   Compiling[0m futures-sink v0.3.28
[0m[0m[1m[32m   Compiling[0m futures-task v0.3.25
[0m[0m[1m[32m   Compiling[0m futures-channel v0.3.25
[0m[0m[1m[32m   Compiling[0m ring v0.16.20
[0m[0m[1m[32m   Compiling[0m num_cpus v1.15.0
[0m[0m[1m[32m   Compiling[0m mio v0.8.5
[0m[0m[1m[32m   Compiling[0m socket2 v0.4.7
[0m[0m[1m[32m   Compiling[0m signal-hook-registry v1.4.1
[0m[0m[1m[32m   Compiling[0m hashbrown v0.12.3
[0m[0m[1m[32m   Compiling[0m smallvec v1.10.0
[0m[0m[1m[32m   Compiling[0m core-foundation-sys v0.8.3
[0m[0m[1m[32m   Compiling[0m futures-util v0.3.25
[0m[0m[1m[32m   Compiling[0m thiserror v1.0.40
[0m[0m[1m[32m   Compiling[0m indexmap v1.9.2
[0m[0m[1m[32m   Compiling[0m futures-io v0.3.25
[0m[0m[1m[32m   Compiling[0m lazy_static v1.4.0
[0m[0m[1m[32m   Compiling[0m pin-utils v0.1.0
[0m[0m[1m[32m   Compiling[0m rustls v0.20.8
[0m[0m[1m[32m   Compiling[0m tinyvec_macros v0.1.0
[0m[0m[1m[32m   Compiling[0m tracing-core v0.1.30
[0m[0m[1m[32m   Compiling[0m tinyvec v1.6.0
[0m[0m[1m[32m   Compiling[0m crypto-common v0.1.6
[0m[0m[1m[32m   Compiling[0m encoding_rs v0.8.31
[0m[0m[1m[32m   Compiling[0m itoa v1.0.4
[0m[0m[1m[32m   Compiling[0m bitflags v1.3.2
[0m[0m[1m[32m   Compiling[0m rand_core v0.6.4
[0m[0m[1m[32m   Compiling[0m base64 v0.21.0
[0m[0m[1m[32m   Compiling[0m subtle v2.4.1
[0m[0m[1m[32m   Compiling[0m percent-encoding v2.2.0
[0m[0m[1m[32m   Compiling[0m unicode-bidi v0.3.8
[0m[0m[1m[32m   Compiling[0m rustls-pemfile v1.0.2
[0m[0m[1m[32m   Compiling[0m form_urlencoded v1.1.0
[0m[0m[1m[32m   Compiling[0m block-buffer v0.10.4
[0m[0m[1m[32m   Compiling[0m lock_api v0.4.9
[0m[0m[1m[32m   Compiling[0m parking_lot_core v0.9.5
[0m[0m[1m[32m   Compiling[0m ppv-lite86 v0.2.17
[0m[0m[1m[32m   Compiling[0m fnv v1.0.7
[0m[0m[1m[32m   Compiling[0m unicode-normalization v0.1.22
[0m[0m[1m[32m   Compiling[0m rand_chacha v0.3.1
[0m[0m[1m[32m   Compiling[0m digest v0.10.6
[0m[0m[1m[32m   Compiling[0m cpufeatures v0.2.7
[0m[0m[1m[32m   Compiling[0m siphasher v0.3.10
[0m[0m[1m[32m   Compiling[0m rand v0.8.5
[0m[0m[1m[32m   Compiling[0m phf_shared v0.10.0
[0m[0m[1m[32m   Compiling[0m zstd-sys v2.0.8+zstd.1.5.5
[0m[0m[1m[32m   Compiling[0m idna v0.3.0
[0m[0m[1m[32m   Compiling[0m crunchy v0.2.2
[0m[0m[1m[32m   Compiling[0m phf_generator v0.10.0
[0m[0m[1m[32m   Compiling[0m parking_lot v0.12.1
[0m[0m[1m[32m   Compiling[0m http v0.2.9
[0m[0m[1m[32m   Compiling[0m tokio-macros v1.8.2
[0m[0m[1m[32m   Compiling[0m futures-macro v0.3.25
[0m[0m[1m[32m   Compiling[0m thiserror-impl v1.0.40
[0m[0m[1m[32m   Compiling[0m tracing-attributes v0.1.24
[0m[0m[1m[32m   Compiling[0m security-framework-sys v2.6.1
[0m[0m[1m[32m   Compiling[0m core-foundation v0.9.3
[0m[0m[1m[32m   Compiling[0m num-traits v0.2.15
[0m[0m[1m[32m   Compiling[0m httparse v1.8.0
[0m[0m[1m[32m   Compiling[0m proc-macro-hack v0.5.19
[0m[0m[1m[32m   Compiling[0m ryu v1.0.11
[0m[0m[1m[32m   Compiling[0m tiny-keccak v2.0.2
[0m[0m[1m[32m   Compiling[0m crossbeam-utils v0.8.14
[0m[0m[1m[32m   Compiling[0m ipnet v2.7.2
[0m[0m[1m[32m   Compiling[0m tracing v0.1.37
[0m[0m[1m[32m   Compiling[0m security-framework v2.7.0
[0m[0m[1m[32m   Compiling[0m sha2 v0.10.6
[0m[0m[1m[32m   Compiling[0m bzip2-sys v0.1.11+1.0.8
[0m[0m[1m[32m   Compiling[0m num-integer v0.1.45
[0m[0m[1m[32m   Compiling[0m memoffset v0.7.1
[0m[0m[1m[32m   Compiling[0m proc-macro-error-attr v1.0.4
[0m[0m[1m[32m   Compiling[0m crc32fast v1.3.2
[0m[0m[1m[32m   Compiling[0m zstd-safe v5.0.2+zstd.1.5.2
[0m[0m[1m[32m   Compiling[0m io-lifetimes v1.0.3
[0m[0m[1m[32m   Compiling[0m tokio-util v0.7.8
[0m[0m[1m[32m   Compiling[0m serde_json v1.0.89
[0m[0m[1m[32m   Compiling[0m async-trait v0.1.68
[0m[0m[1m[32m   Compiling[0m try-lock v0.2.4
[0m[0m[1m[32m   Compiling[0m new_debug_unreachable v1.0.4
[0m[0m[1m[32m   Compiling[0m want v0.3.0
[0m[0m[1m[32m   Compiling[0m h2 v0.3.18
[0m[0m[1m[32m   Compiling[0m sct v0.7.0
[0m[0m[1m[32m   Compiling[0m webpki v0.22.0
[0m[0m[1m[32m   Compiling[0m webpki-roots v0.22.6
[0m[0m[1m[32m   Compiling[0m http-body v0.4.5
[0m[0m[1m[32m   Compiling[0m string_cache_codegen v0.5.2
[0m[0m[1m[32m   Compiling[0m phf_codegen v0.10.0
[0m[0m[1m[32m   Compiling[0m inout v0.1.3
[0m[0m[1m[32m   Compiling[0m gethostname v0.4.1
[0m[0m[1m[32m   Compiling[0m psm v0.1.21
[0m[0m[1m[32m   Compiling[0m crossbeam-epoch v0.9.13
[0m[0m[1m[32m   Compiling[0m proc-macro-error v1.0.4
[0m[0m[1m[32m   Compiling[0m heck v0.4.1
[0m[0m[1m[32m   Compiling[0m mac v0.1.1
[0m[0m[1m[32m   Compiling[0m tower-service v0.3.2
[0m[0m[1m[32m   Compiling[0m rustix v0.36.5
[0m[0m[1m[32m   Compiling[0m base64ct v1.6.0
[0m[0m[1m[32m   Compiling[0m matches v0.1.10
[0m[0m[1m[32m   Compiling[0m url v2.3.1
[0m[0m[1m[32m   Compiling[0m match_cfg v0.1.0
[0m[0m[1m[32m   Compiling[0m adler v1.0.2
[0m[0m[1m[32m   Compiling[0m httpdate v1.0.2
[0m[0m[1m[32m   Compiling[0m base64 v0.13.1
[0m[0m[1m[32m   Compiling[0m const-random-macro v0.1.15
[0m[0m[1m[32m   Compiling[0m miniz_oxide v0.7.1
[0m[0m[1m[32m   Compiling[0m hostname v0.3.1
[0m[0m[1m[32m   Compiling[0m password-hash v0.4.2
[0m[0m[1m[32m   Compiling[0m idna v0.2.3
[0m[0m[1m[32m   Compiling[0m tokio-rustls v0.23.4
[0m[0m[1m[32m   Compiling[0m hyper v0.14.26
[0m[0m[1m[32m   Compiling[0m enum-as-inner v0.5.1
[0m[0m[1m[32m   Compiling[0m futf v0.1.5
[0m[0m[1m[32m   Compiling[0m cipher v0.4.4
[0m[0m[1m[32m   Compiling[0m markup5ever v0.11.0
[0m[0m[1m[32m   Compiling[0m rustls-webpki v0.100.1
[0m[0m[1m[32m   Compiling[0m hmac v0.12.1
[0m[0m[1m[32m   Compiling[0m iana-time-zone v0.1.53
[0m[0m[1m[32m   Compiling[0m errno v0.2.8
[0m[0m[1m[32m   Compiling[0m time v0.1.45
[0m[0m[1m[32m   Compiling[0m stacker v0.1.15
[0m[0m[1m[32m   Compiling[0m aho-corasick v1.0.1
[0m[0m[1m[32m   Compiling[0m ahash v0.8.3
[0m[0m[1m[32m   Compiling[0m rustls v0.21.1
[0m[0m[1m[32m   Compiling[0m time-core v0.1.1
[0m[0m[1m[32m   Compiling[0m data-encoding v2.3.3
[0m[0m[1m[32m   Compiling[0m vcpkg v0.2.15
[0m[0m[1m[32m   Compiling[0m regex-syntax v0.7.2
[0m[0m[1m[32m   Compiling[0m quick-error v1.2.3
[0m[0m[1m[32m   Compiling[0m cfg-if v0.1.10
[0m[0m[1m[32m   Compiling[0m linked-hash-map v0.5.6
[0m[0m[1m[32m   Compiling[0m precomputed-hash v0.1.1
[0m[0m[1m[32m   Compiling[0m utf-8 v0.7.6
[0m[0m[1m[32m   Compiling[0m tendril v0.4.3
[0m[0m[1m[32m   Compiling[0m string_cache v0.8.4
[0m[0m[1m[32m   Compiling[0m lru-cache v0.1.2
[0m[0m[1m[32m   Compiling[0m parking_lot_core v0.7.2
[0m[0m[1m[32m   Compiling[0m resolv-conf v0.7.0
[0m[0m[1m[32m   Compiling[0m libsqlite3-sys v0.26.0
[0m[0m[1m[32m   Compiling[0m trust-dns-proto v0.22.0
[0m[0m[1m[32m   Compiling[0m time v0.3.21
[0m[0m[1m[32m   Compiling[0m regex v1.8.3
[0m[0m[1m[32m   Compiling[0m hyper-rustls v0.23.2
[0m[0m[1m[32m   Compiling[0m chrono v0.4.24
[0m[0m[1m[32m   Compiling[0m pbkdf2 v0.11.0
[0m[0m[1m[32m   Compiling[0m flate2 v1.0.26
[0m[0m[1m[32m   Compiling[0m aes v0.8.2
[0m[0m[1m[32m   Compiling[0m const-random v0.1.15
[0m[0m[1m[32m   Compiling[0m serde_urlencoded v0.7.1
[0m[0m[1m[32m   Compiling[0m mail-builder v0.3.0
[0m[0m[1m[32m   Compiling[0m phf v0.10.1
[0m[0m[1m[32m   Compiling[0m html5ever v0.26.0
[0m[0m[1m[32m   Compiling[0m mail-parser v0.8.2
[0m[0m[1m[32m   Compiling[0m sha1 v0.10.5
[0m[0m[1m[32m   Compiling[0m memchr v1.0.2
[0m[0m[1m[32m   Compiling[0m dirs-sys v0.3.7
[0m[0m[1m[32m   Compiling[0m lock_api v0.3.4
[0m[0m[1m[32m   Compiling[0m byteorder v1.4.3
[0m[0m[1m[32m   Compiling[0m Inflector v0.11.4
[0m[0m[1m[32m   Compiling[0m rayon-core v1.10.2
[0m[0m[1m[32m   Compiling[0m termcolor v1.1.3
[0m[0m[1m[32m   Compiling[0m fixedbitset v0.2.0
[0m[0m[1m[32m   Compiling[0m os_str_bytes v6.4.1
[0m[0m[1m[32m   Compiling[0m constant_time_eq v0.1.5
[0m[0m[1m[32m   Compiling[0m mime v0.3.16
[0m[0m[1m[32m   Compiling[0m minimal-lexical v0.2.1
[0m[0m[1m[32m   Compiling[0m reqwest v0.11.17
[0m[0m[1m[32m   Compiling[0m nom v7.1.1
[0m[0m[1m[32m   Compiling[0m clap_lex v0.3.0
[0m[0m[1m[32m   Compiling[0m petgraph v0.5.1
[0m[0m[1m[32m   Compiling[0m ouroboros_macro v0.15.5
[0m[0m[1m[32m   Compiling[0m parking_lot v0.10.2
[0m[0m[1m[32m   Compiling[0m dirs v4.0.0
[0m[0m[1m[32m   Compiling[0m nom v3.2.1
[0m[0m[1m[32m   Compiling[0m trust-dns-resolver v0.22.0
[0m[0m[1m[32m   Compiling[0m ahash v0.3.8
[0m[0m[1m[32m   Compiling[0m crossbeam-deque v0.8.2
[0m[0m[1m[32m   Compiling[0m is-terminal v0.4.1
[0m[0m[1m[32m   Compiling[0m serde_path_to_error v0.1.11
[0m[0m[1m[32m   Compiling[0m crossbeam-channel v0.5.6
[0m[0m[1m[32m   Compiling[0m pimalaya-process v0.0.5
[0m[0m[1m[32m   Compiling[0m rustls-native-certs v0.6.2
[0m[0m[1m[32m   Compiling[0m keyring v2.0.4
[0m[0m[1m[32m   Compiling[0m terminal_size v0.1.17
[0m[0m[1m[32m   Compiling[0m quick-xml v0.28.2
[0m[0m[1m[32m   Compiling[0m strsim v0.10.0
[0m[0m[1m[32m   Compiling[0m aliasable v0.1.3
[0m[0m[1m[32m   Compiling[0m portable-atomic v0.3.19
[0m[0m[1m[32m   Compiling[0m unicode-width v0.1.10
[0m[0m[1m[32m   Compiling[0m console v0.15.2
[0m[0m[1m[32m   Compiling[0m tokio-rustls v0.24.0
[0m[0m[1m[32m   Compiling[0m ouroboros v0.15.5
[0m[0m[1m[32m   Compiling[0m clap v4.1.4
[0m[0m[1m[32m   Compiling[0m pimalaya-keyring v0.0.5
[0m[0m[1m[32m   Compiling[0m rustls-connector v0.16.1
[0m[0m[1m[32m   Compiling[0m oauth2 v4.3.0
[0m[0m[1m[32m   Compiling[0m chumsky v0.8.0
[0m[0m[1m[32m   Compiling[0m tree_magic v0.2.3
[0m[0m[1m[32m   Compiling[0m shellexpand v2.1.2
[0m[0m[1m[32m   Compiling[0m imap-proto v0.16.2
[0m[0m[1m[32m   Compiling[0m webpki-roots v0.23.1
[0m[0m[1m[32m   Compiling[0m charset v0.1.3
[0m[0m[1m[32m   Compiling[0m toml_datetime v0.6.2
[0m[0m[1m[32m   Compiling[0m serde_spanned v0.6.2
[0m[0m[1m[32m   Compiling[0m futures-executor v0.3.25
[0m[0m[1m[32m   Compiling[0m async-recursion v1.0.4
[0m[0m[1m[32m   Compiling[0m hashlink v0.8.1
[0m[0m[1m[32m   Compiling[0m utf8-width v0.1.6
[0m[0m[1m[32m   Compiling[0m nanohtml2text v0.1.4
[0m[0m[1m[32m   Compiling[0m fallible-streaming-iterator v0.1.9
[0m[0m[1m[32m   Compiling[0m winnow v0.4.6
[0m[0m[1m[32m   Compiling[0m base64 v0.20.0
[0m[0m[1m[32m   Compiling[0m erased-serde v0.3.23
[0m[0m[1m[32m   Compiling[0m md5 v0.7.0
[0m[0m[1m[32m   Compiling[0m remove_dir_all v0.5.3
[0m[0m[1m[32m   Compiling[0m fallible-iterator v0.2.0
[0m[0m[1m[32m   Compiling[0m quoted_printable v0.4.6
[0m[0m[1m[32m   Compiling[0m anyhow v1.0.66
[0m[0m[1m[32m   Compiling[0m smtp-proto v0.1.1
[0m[0m[1m[32m   Compiling[0m maplit v1.0.2
[0m[0m[1m[32m   Compiling[0m bufstream v0.1.4
[0m[0m[1m[32m   Compiling[0m fastrand v1.8.0
[0m[0m[1m[32m   Compiling[0m either v1.8.1
[0m[0m[1m[32m   Compiling[0m bitflags v2.2.1
[0m[0m[1m[32m   Compiling[0m rayon v1.6.1
[0m[0m[1m[32m   Compiling[0m tempfile v3.3.0
[0m[0m[1m[32m   Compiling[0m imap v3.0.0-alpha.10
[0m[0m[1m[32m   Compiling[0m ammonia v3.3.0
[0m[0m[1m[32m   Compiling[0m toml_edit v0.19.9
[0m[0m[1m[32m   Compiling[0m rfc2047-decoder v0.2.0
[0m[0m[1m[32m   Compiling[0m html-escape v0.2.12
[0m[0m[1m[32m   Compiling[0m futures v0.3.25
[0m[0m[1m[32m   Compiling[0m pimalaya-oauth2 v0.0.3
[0m[0m[1m[32m   Compiling[0m pimalaya-secret v0.0.5
[0m[0m[1m[32m   Compiling[0m utf7-imap v0.3.2
[0m[0m[1m[32m   Compiling[0m maildirpp v0.0.2
[0m[0m[1m[32m   Compiling[0m uuid v0.8.2
[0m[0m[1m[32m   Compiling[0m atty v0.2.14
[0m[0m[1m[32m   Compiling[0m advisory-lock v0.3.0
[0m[0m[1m[32m   Compiling[0m zeroize v1.5.7
[0m[0m[1m[32m   Compiling[0m humantime v2.1.0
[0m[0m[1m[32m   Compiling[0m roff v0.2.1
[0m[0m[1m[32m   Compiling[0m convert_case v0.5.0
[0m[0m[1m[32m   Compiling[0m number_prefix v0.4.0
[0m[0m[1m[32m   Compiling[0m urlencoding v2.1.2
[0m[0m[1m[32m   Compiling[0m indicatif v0.17.3
[0m[0m[1m[32m   Compiling[0m clap_mangen v0.2.5
[0m[0m[1m[32m   Compiling[0m env_logger v0.8.4
[0m[0m[1m[32m   Compiling[0m dialoguer v0.10.2
[0m[0m[1m[32m   Compiling[0m toml v0.7.4
[0m[0m[1m[32m   Compiling[0m clap_complete v4.0.6
[0m[0m[1m[32m   Compiling[0m email_address v0.2.4
[0m[0m[1m[32m   Compiling[0m coredump v0.1.2
[0m[0m[1m[32m   Compiling[0m chumsky v0.9.0
[0m[0m[1m[32m   Compiling[0m bzip2 v0.4.4
[0m[0m[1m[32m   Compiling[0m pimalaya-email-tpl v0.3.1
[0m[0m[1m[32m   Compiling[0m zstd v0.11.2+zstd.1.5.2
[0m[0m[1m[32m   Compiling[0m zip v0.6.6
[0m[0m[1m[32m   Compiling[0m mail-auth v0.3.2
[0m[0m[1m[32m   Compiling[0m mail-send v0.4.0
[0m[0m[1m[32m   Compiling[0m rusqlite v0.29.0
[0m[0m[1m[32m   Compiling[0m pimalaya-email v0.14.0
[0m[0m[1m[32m   Compiling[0m himalaya v0.8.4 (/private/tmp/nix-build-himalaya-0.8.4.drv-1/source)
[0m[1m[38;5;9merror[0m[0m[1m: linking with `/nix/store/y432q34aj5h9qn5qzm4w066j5l5dhmd2-clang-wrapper-11.1.0/bin/cc` failed: exit status: 1[0m
[0m  [0m[0m[1m[38;5;12m|[0m
[0m  [0m[0m[1m[38;5;12m= [0m[0m[1mnote[0m[0m: LC_ALL="C" PATH="/nix/store/0dmqvyh822vjgfw0a3bzm6s69xi2cc09-rustc-1.70.0/lib/rustlib/aarch64-apple-darwin/bin:/nix/store/9khqdmxhx495mrc8jkw25a9jl09ld6bf-cargo-1.70.0/bin:/nix/store/ry2l69yc6zqfhdnlr4gp0jfhkgxn4hr4-cargo-auditable-0.6.1/bin:/nix/store/5x5pvhfv1p9ar10ql45snyjnvhwmq81r-auditable-cargo-1.70.0/bin:/nix/store/9khqdmxhx495mrc8jkw25a9jl09ld6bf-cargo-1.70.0/bin:/nix/store/0dmqvyh822vjgfw0a3bzm6s69xi2cc09-rustc-1.70.0/bin:/nix/store/y432q34aj5h9qn5qzm4w066j5l5dhmd2-clang-wrapper-11.1.0/bin:/nix/store/gcbmg7a0fhdcda42g7qp7ngqcix7bax5-clang-11.1.0/bin:/nix/store/xyagncilqx57cljac32w9ld3kkn276d3-coreutils-9.3/bin:/nix/store/qridnykybxbk74v5akvbpmyz66rhkxzk-cctools-binutils-darwin-wrapper-11.1.0-973.0.1/bin:/nix/store/0i2sn40fp7mncwzah2mryjkdy3wx4z8r-cctools-binutils-darwin-11.1.0-973.0.1/bin:/nix/store/xyagncilqx57cljac32w9ld3kkn276d3-coreutils-9.3/bin:/nix/store/9fy9qpcgdvg407pmkhfmh9afpw88vzxq-findutils-4.9.0/bin:/nix/store/qvl0kczzl4s2379bw2v4kp80zi5yhqc9-diffutils-3.10/bin:/nix/store/bcwjrxn6zl1pbxqkif4gifwv29msr5yf-gnused-4.9/bin:/nix/store/y6gkihd76zvaby3givk27s5mmbr027s1-gnugrep-3.11/bin:/nix/store/f6lixwd5dn5lynd759ff50r9zy71ndsh-gawk-5.2.2/bin:/nix/store/dz9j69sf1fgf7z2p4pbssf9agbi9b06z-gnutar-1.34/bin:/nix/store/6k108njfvixbyj3yaxpk6051jpla4y2s-gzip-1.12/bin:/nix/store/1dcf69y0bbmnzbrmvhn7kmwlss5hjbk7-bzip2-1.0.8-bin/bin:/nix/store/p68hd006asnl478cwvqls77wkn9dqi9k-gnumake-4.4.1/bin:/nix/store/0hhqhyxj34z4bjzy8r37zl05nqjlvjrm-bash-5.2-p15/bin:/nix/store/a7iv26ilaalw8qd1zh6wmgcm2b1mhqxy-patch-2.7.6/bin:/nix/store/dc9z0p1r7ifi73kjk4wn4jivdax43q3z-xz-5.4.3-bin/bin:/nix/store/k3i8aqcj4izfwn701i68xnclgz1hdz4x-file-5.44/bin" VSLANG="1033" ZERO_AR_DATE="1" "/nix/store/y432q34aj5h9qn5qzm4w066j5l5dhmd2-clang-wrapper-11.1.0/bin/cc" "-arch" "arm64" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/rustc9BUiRY/symbols.o" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/himalaya-025f9437d6dc36d5.himalaya.09560ea0-cgu.0.rcgu.o" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/himalaya-025f9437d6dc36d5.himalaya.09560ea0-cgu.1.rcgu.o" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/himalaya-025f9437d6dc36d5.himalaya.09560ea0-cgu.10.rcgu.o" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/himalaya-025f9437d6dc36d5.himalaya.09560ea0-cgu.11.rcgu.o" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/himalaya-025f9437d6dc36d5.himalaya.09560ea0-cgu.12.rcgu.o" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/himalaya-025f9437d6dc36d5.himalaya.09560ea0-cgu.13.rcgu.o" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/himalaya-025f9437d6dc36d5.himalaya.09560ea0-cgu.14.rcgu.o" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/himalaya-025f9437d6dc36d5.himalaya.09560ea0-cgu.15.rcgu.o" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/himalaya-025f9437d6dc36d5.himalaya.09560ea0-cgu.2.rcgu.o" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/himalaya-025f9437d6dc36d5.himalaya.09560ea0-cgu.3.rcgu.o" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/himalaya-025f9437d6dc36d5.himalaya.09560ea0-cgu.4.rcgu.o" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/himalaya-025f9437d6dc36d5.himalaya.09560ea0-cgu.5.rcgu.o" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/himalaya-025f9437d6dc36d5.himalaya.09560ea0-cgu.6.rcgu.o" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/himalaya-025f9437d6dc36d5.himalaya.09560ea0-cgu.7.rcgu.o" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/himalaya-025f9437d6dc36d5.himalaya.09560ea0-cgu.8.rcgu.o" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/himalaya-025f9437d6dc36d5.himalaya.09560ea0-cgu.9.rcgu.o" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/himalaya-025f9437d6dc36d5.5rs874aylh9zpc8.rcgu.o" "-L" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps" "-L" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/release/deps" "-L" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/build/ring-56054efe25a6889f/out" "-L" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/build/bzip2-sys-77b76436ca598188/out/lib" "-L" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/build/zstd-sys-174bca44ff1ce85a/out" "-L" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/build/psm-2315f88cd4959dcc/out" "-L" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/build/libsqlite3-sys-baa676f4a47e3b16/out" "-L" "/nix/store/0dmqvyh822vjgfw0a3bzm6s69xi2cc09-rustc-1.70.0/lib/rustlib/aarch64-apple-darwin/lib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libenv_logger-e632fd3c1be31767.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libhumantime-587379c39db960d2.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libcoredump-809dfbfcf36d11c0.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libhimalaya-861b1035af326fa5.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/liberased_serde-975b378468ef5d42.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libclap_mangen-649f92e3375fa35d.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libroff-c11daee9c2ced97e.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libuuid-797b52b1d0d4816d.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libatty-adba496dc62c2eb0.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libemail_address-697afab70f61c613.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libindicatif-53699b3e733aa923.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libportable_atomic-3ff7756d3e092206.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libnumber_prefix-03b3b2dede77c0e1.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libtoml-7d696aeca640dc74.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libtoml_edit-4410166a0c2df3bd.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libserde_spanned-97948b61c79cbf90.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libwinnow-7729c557c8b77464.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libtoml_datetime-6a9b6682835d1eb4.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libdialoguer-f269abd85c9e2330.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libtempfile-56dcfdeb522546dd.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libfastrand-648b60243813be40.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libremove_dir_all-a856a92e2acd8b13.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libzeroize-7e36dc814710e0b3.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libconsole-c64cb2bcc90fc2d0.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libterminal_size-49c9e1f7e9bb8023.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libunicode_width-f5a546c2be53b638.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libclap_complete-75032833db3c1146.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libpimalaya_email-7c3a19c65377cdb8.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/liburlencoding-ca249a1c63f8a76f.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/librfc2047_decoder-142c892abdc183dc.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libquoted_printable-2e136ee38b7ba930.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libchumsky-699b13b09cc7f6ad.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libahash-032edeca54fde1a7.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libconst_random-d91d325d3f414c58.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libcharset-e8dc4195a27870db.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libmail_send-61fd769022bea84f.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libwebpki_roots-2ae7201a8830ef61.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libmd5-ea00fd8081fbc603.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libbase64-64a795d95f0db240.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libmail_auth-9e896c42412c3376.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libahash-db0a2f6070c9bc00.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libzip-80397a9265431490.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libpbkdf2-9dc7f05e3b141db8.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libpassword_hash-ce821516289f4d71.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libbase64ct-30147d8196a505ca.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libtime-53c4ff3ba96873dd.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libtime_core-5885149e29fa0d46.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libzstd-5b93c6b27a2f2cfa.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libzstd_safe-9746361a83f4c470.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libzstd_sys-4537960b12db4166.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libbzip2-ad77402d53db8d51.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libbzip2_sys-6c41566b1caf0cf6.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libbyteorder-de912b8797eb6f2b.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libaes-edf24a64b7c55109.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libcipher-637305c2c1016879.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libinout-2444752b84f91dc5.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libsha1-13555ed7b7d8d78f.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libhmac-d840e0bdf588fd0d.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libconstant_time_eq-92ed24a27813b1db.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libquick_xml-921b6325bedbb1d0.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libflate2-c8099d8e60e841f0.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libminiz_oxide-1e59b2465bf019b2.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libadler-c87f7d2ad9a88746.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libcrc32fast-ffe39ec9d2feacfa.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libtrust_dns_resolver-62287992f35f1d24.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libresolv_conf-915c198c9c9f48ac.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libhostname-4d99fd821dc6416b.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libmatch_cfg-da2c2725ac0934fe.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libquick_error-755376ebbd33218f.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/liblru_cache-835dbc6c26175e10.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/liblinked_hash_map-219b8ce6e3bf913e.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libtrust_dns_proto-93e0f846886a7351.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libdata_encoding-61d67295a767143d.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libidna-ef83f7faf28ca76c.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libmatches-7a04fcd46f33e1cd.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libparking_lot-527cfb876537dce6.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libparking_lot_core-78ec08f92b94cbfa.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/liblock_api-20d3f4a48291ed8f.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libtokio_rustls-34e23fcacdb295c0.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libsmtp_proto-8105e45febe6cd3e.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/librusqlite-3e67a7a2c8501bd4.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libbitflags-8520bcc80cf36c99.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libfallible_streaming_iterator-f88494aba454bc42.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libfallible_iterator-5c945e70a8ead693.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libhashlink-27a0418a9cc2faa6.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/liblibsqlite3_sys-5ea515866dc997f0.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/librayon-133d1723b53a85ec.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/librayon_core-bae16139b1234a9d.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libcrossbeam_deque-a118b7f415ed5a32.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libcrossbeam_epoch-2d9e6d86d3cb8deb.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libmemoffset-433ac8268f0eaea6.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libcrossbeam_channel-9925e4cd6e0e2aff.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libcrossbeam_utils-080a93b48b9bced4.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libeither-e70bc44f1baa92a3.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libmaildirpp-cfa924d9dca346b3.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libutf7_imap-9bbcc9da826d941c.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/librustls-bce5d067bf5fc904.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libwebpki-df620b4299348848.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libimap-df3f5871c95f28b8.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/librustls_connector-77d8e2e61664debd.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/librustls_native_certs-34c024c06bbba0b6.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libbufstream-541d24523205fd13.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libouroboros-2facbdec9849244a.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libaliasable-465b66ffa947a8ea.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libregex-e5ba2846ffb9730b.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libaho_corasick-57f729fb474d7674.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libregex_syntax-ec92ee34fc769a7f.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libimap_proto-fc24a7d10e9277b5.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libnom-390503e8c375ebd5.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libfutures-3a3210cd6ade5554.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libfutures_executor-5401dc0686b9248d.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libadvisory_lock-089327ccbf99251a.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libpimalaya_email_tpl-20f55df7c072fad1.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libshellexpand-fd67baf36994fea0.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libtree_magic-74cfc542fa34ff7e.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libparking_lot-4ec1ca771763a393.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libparking_lot_core-42dff2ef75c06d5a.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libsmallvec-8bb464b3b073a185.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libcfg_if-2695e52531cea2b6.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/liblock_api-fdc57c548e85427a.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libscopeguard-cfeb7caf46e5d55e.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libpetgraph-68c404858ad47d57.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libfixedbitset-b118f60bad61d1ba.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libnom-523a05066c04c821.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libmemchr-714bf822eabc6bee.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libchumsky-8660347b79da10cf.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libstacker-d030b1e11f008dc0.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libpsm-602a1f8969ce0dbf.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libnanohtml2text-155331b92ba79301.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libmail_parser-ac46591730769776.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libmail_builder-ea8816622b5310f8.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libgethostname-28d7d5b01e20dddb.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libdirs-317ece6c825c13b1.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libdirs_sys-88a774d70dc34a89.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libpimalaya_secret-f576b0bef5f714ec.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libpimalaya_process-ef28233839c86ad4.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libpimalaya_keyring-fbd17e5cc7cd5fa4.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libkeyring-ab0b01a4b3f61c39.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/liblazy_static-3c748d044cb72c0e.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libsecurity_framework-74f640a4c2e764f5.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libsecurity_framework_sys-15cf2e5f47e73dc9.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libcore_foundation-51728b77e9427235.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libpimalaya_oauth2-3b21bf21fedfb6dc.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/liboauth2-bc1800560690e42a.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libserde_path_to_error-25ad58729b45bc4c.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libbase64-dbf52af25bb49a8a.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libsha2-72a57e0296c190a2.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libdigest-bd274288b4244f8f.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libsubtle-bdd70611a3434b85.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libblock_buffer-fe273b033929e9c9.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libcrypto_common-dc35434ab6afc3cf.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libgeneric_array-03a3db8695998989.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libtypenum-65c40b4bfae18534.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/librand-41fac053ff3218b8.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/librand_chacha-a675cdb41c074ff4.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libppv_lite86-bcce3dd9279dbffc.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/librand_core-949fad940850ec42.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libreqwest-caff6c247313ca96.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/librustls_pemfile-73307a7c5a6a00c4.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libhyper_rustls-0041a34485fb353c.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libwebpki_roots-96ff1d1dcfa48aff.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libbase64-5b1d2c447ad9e79b.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libipnet-06a497794d17cc3e.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libtokio_rustls-7c4cdf64cb1d9205.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libserde_urlencoded-38626d62142003b7.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libmime-29a0abfb5ba72928.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libencoding_rs-1cd792c2f38c6501.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/librustls-9f88eee61b064acf.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libsct-0bb44f729da3447e.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libwebpki-ddc5a11c9edf5b82.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libring-7034ac4bb86d83d8.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libuntrusted-de5d85cc2db2ce94.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libhyper-2e765e3226b7deb1.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libwant-ed373ca27ecad2b6.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libtry_lock-525e31ea85dc621d.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libhttparse-1c9db1e4b167cab4.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libh2-027f160206748e46.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libindexmap-be8c103c548712da.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libhashbrown-5cd7723b6cd1f36e.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libahash-c0f0c17f5466e8a8.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libgetrandom-42b2e77b93e3a3b6.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libtokio_util-2929d7083bd1310c.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libtower_service-19edc9090b74995c.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libtracing-cf74b724d865b3e0.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libtracing_core-134603654100e388.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libonce_cell-962c2aa151263c23.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libtokio-67678df664bb8e8f.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libsignal_hook_registry-c09da3b63bd8485f.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libnum_cpus-c777e2c39229f1dd.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libsocket2-ac90332f92f3b2b5.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libmio-0e9f7223f9b444d2.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libhttp_body-45d55b63dd9e3650.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libfutures_util-9a202e2405fc3ebf.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libmemchr-94a78cfd9fb63afb.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libfutures_io-e431fec0c3cf97e3.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libslab-8264b5d5757e0136.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libfutures_channel-feaae3ae93917195.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libpin_project_lite-ab0a6b4d8d1e69c2.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libfutures_sink-08e2a0338a869fba.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libfutures_task-b007785cbf6a5f08.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libpin_utils-c9ba132d31461b6c.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libfutures_core-fcbcdd40681ffef4.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/liburl-79c3ef1b0195f486.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libidna-6298ad0b6b601e30.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libunicode_normalization-e7105cc68807f3fe.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libtinyvec-5197637239607ed1.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libtinyvec_macros-f0c30eb70e48d00b.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libunicode_bidi-89564d6dff85e570.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libform_urlencoded-788340d7b83b7977.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libpercent_encoding-8c679b6a159f0262.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libhttp-5156e970a8994f74.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libbytes-fc78e6af7464c9b0.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libfnv-42039345ef2c240b.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libthiserror-18d0e320f08abeaf.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libserde_json-f218b2fcfe8f1ce8.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libryu-edc29607677b99e5.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libitoa-5e06bbb2dbc1bb28.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libchrono-e41d1e7892214b56.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libiana_time_zone-e847fd851ab63648.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libcore_foundation_sys-507bad65ab8651c9.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libnum_integer-88a94f46ea6f4945.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libnum_traits-0202bebaf6c5542e.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libserde-fc167cbc693d4492.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libtime-80b49787d48664d5.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/liblog-d1bf58b4dc4b9f5a.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libcfg_if-63b97a15a71273ac.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libclap-966d1df75d4487cd.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libstrsim-0610863a6065cac7.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libis_terminal-5498d51905cbb2a0.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/librustix-1eda24ecf2269baf.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/liberrno-84dec496fddaface.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libio_lifetimes-437e2430b4ad7550.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/liblibc-66945b1d84ea06ad.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libclap_lex-f33d193477efc74f.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libos_str_bytes-cd81163502b6a5e6.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libtermcolor-6e0663661faa0558.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libbitflags-cbd14e4b0a30ca83.rlib" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/libanyhow-54d56c59c73268dc.rlib" "/nix/store/0dmqvyh822vjgfw0a3bzm6s69xi2cc09-rustc-1.70.0/lib/rustlib/aarch64-apple-darwin/lib/libstd-90371e8104359f34.rlib" "/nix/store/0dmqvyh822vjgfw0a3bzm6s69xi2cc09-rustc-1.70.0/lib/rustlib/aarch64-apple-darwin/lib/libpanic_unwind-555cdc116cb12f27.rlib" "/nix/store/0dmqvyh822vjgfw0a3bzm6s69xi2cc09-rustc-1.70.0/lib/rustlib/aarch64-apple-darwin/lib/libobject-1503d56cacf74e6e.rlib" "/nix/store/0dmqvyh822vjgfw0a3bzm6s69xi2cc09-rustc-1.70.0/lib/rustlib/aarch64-apple-darwin/lib/libmemchr-653f338131e40bc5.rlib" "/nix/store/0dmqvyh822vjgfw0a3bzm6s69xi2cc09-rustc-1.70.0/lib/rustlib/aarch64-apple-darwin/lib/libaddr2line-69cb7fcf76d83aac.rlib" "/nix/store/0dmqvyh822vjgfw0a3bzm6s69xi2cc09-rustc-1.70.0/lib/rustlib/aarch64-apple-darwin/lib/libgimli-2fac2876da6071b7.rlib" "/nix/store/0dmqvyh822vjgfw0a3bzm6s69xi2cc09-rustc-1.70.0/lib/rustlib/aarch64-apple-darwin/lib/librustc_demangle-382da693a1a16007.rlib" "/nix/store/0dmqvyh822vjgfw0a3bzm6s69xi2cc09-rustc-1.70.0/lib/rustlib/aarch64-apple-darwin/lib/libstd_detect-b3bd3d7973bac7d1.rlib" "/nix/store/0dmqvyh822vjgfw0a3bzm6s69xi2cc09-rustc-1.70.0/lib/rustlib/aarch64-apple-darwin/lib/libhashbrown-3762b830a8c02bde.rlib" "/nix/store/0dmqvyh822vjgfw0a3bzm6s69xi2cc09-rustc-1.70.0/lib/rustlib/aarch64-apple-darwin/lib/libminiz_oxide-111affd577971750.rlib" "/nix/store/0dmqvyh822vjgfw0a3bzm6s69xi2cc09-rustc-1.70.0/lib/rustlib/aarch64-apple-darwin/lib/libadler-e2aeb09dc598b82f.rlib" "/nix/store/0dmqvyh822vjgfw0a3bzm6s69xi2cc09-rustc-1.70.0/lib/rustlib/aarch64-apple-darwin/lib/librustc_std_workspace_alloc-389a647ad4817673.rlib" "/nix/store/0dmqvyh822vjgfw0a3bzm6s69xi2cc09-rustc-1.70.0/lib/rustlib/aarch64-apple-darwin/lib/libunwind-fac506f5ccca198a.rlib" "/nix/store/0dmqvyh822vjgfw0a3bzm6s69xi2cc09-rustc-1.70.0/lib/rustlib/aarch64-apple-darwin/lib/libcfg_if-93ff01ba1f6e3129.rlib" "/nix/store/0dmqvyh822vjgfw0a3bzm6s69xi2cc09-rustc-1.70.0/lib/rustlib/aarch64-apple-darwin/lib/liblibc-253e455a0368f29b.rlib" "/nix/store/0dmqvyh822vjgfw0a3bzm6s69xi2cc09-rustc-1.70.0/lib/rustlib/aarch64-apple-darwin/lib/liballoc-e81b81a9d2afe6c6.rlib" "/nix/store/0dmqvyh822vjgfw0a3bzm6s69xi2cc09-rustc-1.70.0/lib/rustlib/aarch64-apple-darwin/lib/librustc_std_workspace_core-10b8a21088fd7e05.rlib" "/nix/store/0dmqvyh822vjgfw0a3bzm6s69xi2cc09-rustc-1.70.0/lib/rustlib/aarch64-apple-darwin/lib/libcore-1be95ea53ce75d51.rlib" "/nix/store/0dmqvyh822vjgfw0a3bzm6s69xi2cc09-rustc-1.70.0/lib/rustlib/aarch64-apple-darwin/lib/libcompiler_builtins-a614cb001909100d.rlib" "-framework" "Security" "-framework" "Security" "-framework" "CoreFoundation" "-liconv" "-lSystem" "-lc" "-lm" "-L" "/nix/store/0dmqvyh822vjgfw0a3bzm6s69xi2cc09-rustc-1.70.0/lib/rustlib/aarch64-apple-darwin/lib" "-o" "/private/tmp/nix-build-himalaya-0.8.4.drv-1/source/target/aarch64-apple-darwin/release/deps/himalaya-025f9437d6dc36d5" "-Wl,-dead_strip" "-nodefaultlibs"[0m
[0m  [0m[0m[1m[38;5;12m= [0m[0m[1mnote[0m[0m: ld: framework not found Security[0m
[0m          clang-11: error: linker command failed with exit code 1 (use -v to see invocation)[0m
[0m          [0m

[0m[0m[1m[31merror[0m[1m:[0m could not compile `himalaya` (bin "himalaya") due to previous error

```

### Additional context

The following overlay fixes the build problem:

```
    himalaya = prev.himalaya.overrideAttrs (oldAttrs: {
      buildInputs = oldAttrs.buildInputs ++ optionals prev.stdenv.hostPlatform.isDarwin [ prev.pkgs.darwin.Security ];
    });
```

Weirdly, the build error does not exist when building `himalaya` from its canonical flake.

### Notify maintainers

@soywod 

### Metadata

```console
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.6.0, macOS 13.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.15.1`
 - channels(root): `"nixpkgs"`
 - channels(juuso): `"darwin, home-manager, nixpkgs"`
 - nixpkgs: `/Users/juuso/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/251656
