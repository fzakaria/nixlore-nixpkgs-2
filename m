From: "futile" <futile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] rustup: 1.22.1 -> 1.23.1
Date: Sat, 01 May 2021 15:51:28 +0000
Message-ID: <118897.c830653071@nixpkgs.nixlore.dev>
In-Reply-To: <118897@nixpkgs.nixlore.dev>
References: <118897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118897#issuecomment-830653071
X-GitHub-Login: futile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kinnison thanks! I cherry-picked the `1.23.1 -> 1.24.1` commit ([link](246f329d53240a4ec82c89da19f87204f312c41f)) in addition to this commit, rebased onto current `release-20.09`, and now run into this error:

  Full build output
```console
$ nix-build -A rustup
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/wm0dgxbsp14fc600r2j774088zjyqh93-source
source root is source
unpacking source archive /nix/store/2pjidhllarang3sc6vkfpvyqicaq87mb-rustup-1.24.1-vendor.tar.gz
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
applying patch /nix/store/07hiq5pi2c4w18bzdjxd6l04fwax79sz-0001-dynamically-patchelf-binaries.patch
patching file src/dist/component/package.rs
Hunk #1 succeeded at 112 (offset -1 lines).
Hunk #2 succeeded at 135 (offset -1 lines).
Validating consistency between /build/source/Cargo.lock and /build/rustup-1.24.1-vendor.tar.gz/Cargo.lock
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
@nix { "action": "setPhase", "phase": "buildPhase" }
building
++ env CC_x86_64-unknown-linux-gnu=/nix/store/ryy81g8zv6c8fh0j10m6fdynrgrn239k-gcc-wrapper-9.3.0/bin/cc CXX_x86_64-unknown-linux-gnu=/nix/store/ryy81g8zv6c8fh0j10m6fdynrgrn239k-gcc-wrapper-9.3.0/bin/c++ CC_x86_64-unknown-linux-gnu=/nix/s>   Compiling libc v0.2.86
   Compiling autocfg v1.0.1
   Compiling cfg-if v1.0.0
   Compiling proc-macro2 v1.0.24
   Compiling unicode-xid v0.2.1
   Compiling syn v1.0.60
   Compiling version_check v0.9.2
   Compiling memchr v2.3.4
   Compiling typenum v1.12.0
   Compiling log v0.4.14
   Compiling pkg-config v0.3.19
   Compiling spin v0.5.2
   Compiling once_cell v1.5.2
   Compiling pin-project-lite v0.2.4
   Compiling opaque-debug v0.3.0
   Compiling bytes v1.0.1
   Compiling serde_derive v1.0.123
   Compiling byteorder v1.4.2
   Compiling serde v1.0.123
   Compiling getrandom v0.1.16
   Compiling proc-macro-hack v0.5.19
   Compiling itoa v0.4.7
   Compiling futures-core v0.3.12
   Compiling ppv-lite86 v0.2.10
   Compiling proc-macro-nested v0.1.7
   Compiling block-padding v0.2.1
   Compiling bitflags v1.2.1
   Compiling untrusted v0.7.1
   Compiling base64 v0.13.0
   Compiling slab v0.4.2
   Compiling pin-utils v0.1.0
   Compiling fnv v1.0.7
   Compiling futures-io v0.3.12
   Compiling adler v0.2.3
   Compiling matches v0.1.8
   Compiling openssl-probe v0.1.2
   Compiling crc32fast v1.2.1
   Compiling httparse v1.3.5
   Compiling openssl v0.10.32
   Compiling either v1.6.1
   Compiling ryu v1.0.5
   Compiling tinyvec_macros v0.1.0
   Compiling hashbrown v0.9.1
   Compiling futures-sink v0.3.12
   Compiling foreign-types-shared v0.1.1
   Compiling percent-encoding v2.1.0
   Compiling glob v0.3.0
   Compiling strsim v0.9.3
   Compiling getrandom v0.2.2
   Compiling native-tls v0.2.7
   Compiling try-lock v0.2.3
   Compiling ident_case v1.0.1
   Compiling tower-service v0.3.1
   Compiling cpuid-bool v0.1.2
   Compiling libm v0.2.1
   Compiling autocfg v0.1.7
   Compiling httpdate v0.3.2
   Compiling subtle v2.4.0
   Compiling encoding_rs v0.8.28
   Compiling regex-syntax v0.6.22
   Compiling gimli v0.23.0
   Compiling version_check v0.1.5
   Compiling object v0.23.0
   Compiling rustc-demangle v0.1.18
   Compiling signature v1.3.0
   Compiling zstd-safe v3.0.0+zstd.1.4.8
   Compiling cfg-if v0.1.10
   Compiling smallvec v1.6.1
   Compiling curl v0.4.34
   Compiling derive_builder v0.9.0
   Compiling crc24 v0.1.6
   Compiling ucd-trie v0.1.3
   Compiling serde_json v1.0.62
   Compiling anyhow v1.0.38
   Compiling keccak v0.1.0
   Compiling safemem v0.3.3
   Compiling mime v0.3.16
   Compiling ipnet v2.3.0
   Compiling unicode-width v0.1.8
   Compiling pulldown-cmark v0.8.0
   Compiling bitfield v0.13.2
   Compiling hex v0.4.2
   Compiling remove_dir_all v0.5.3
   Compiling base64 v0.12.3
   Compiling strsim v0.8.0
   Compiling ansi_term v0.11.0
   Compiling circular v0.3.0
   Compiling vec_map v0.8.2
   Compiling opener v0.4.1
   Compiling same-file v1.0.6
   Compiling remove_dir_all v0.6.1
   Compiling scopeguard v1.1.0
   Compiling strsim v0.10.0
   Compiling home v0.5.3 (https://github.com/rbtcollins/home?rev=a243ee2fbee6022c57d56f5aa79aefe194eabe53#a243ee2f)
   Compiling generic-array v0.14.4
   Compiling unicase v2.6.0
   Compiling error-chain v0.12.4
   Compiling num-traits v0.2.14
   Compiling num-integer v0.1.44
   Compiling tokio v1.2.0
   Compiling miniz_oxide v0.4.3
   Compiling indexmap v1.6.1
   Compiling num-iter v0.1.42
   Compiling num-bigint v0.2.6
   Compiling lazy_static v1.4.0
   Compiling futures-task v0.3.12
   Compiling thread_local v1.1.3
   Compiling term v0.5.1
   Compiling futures-channel v0.3.12
   Compiling http v0.2.3
   Compiling unicode-bidi v0.3.4
   Compiling tinyvec v1.1.1
   Compiling itertools v0.9.0
   Compiling foreign-types v0.3.2
   Compiling form_urlencoded v1.0.1
   Compiling ed25519 v1.0.3
   Compiling num-bigint-dig v0.6.1
   Compiling try_from v0.3.2
   Compiling nom v4.2.3
   Compiling pest v2.1.3
   Compiling textwrap v0.11.0
   Compiling addr2line v0.14.1
   Compiling tracing-core v0.1.17
   Compiling unicode-normalization v0.1.17
   Compiling http-body v0.4.0
   Compiling want v0.3.0
   Compiling semver-parser v0.10.2
   Compiling aho-corasick v0.7.15
   Compiling buf_redux v0.8.4
   Compiling num_cpus v1.13.0
   Compiling mio v0.7.8
   Compiling socket2 v0.3.19
   Compiling time v0.1.43
   Compiling filetime v0.2.14
   Compiling atty v0.2.14
   Compiling xattr v0.2.2
   Compiling wait-timeout v0.2.0
   Compiling quote v1.0.9
   Compiling jobserver v0.1.21
   Compiling tracing v0.1.24
   Compiling idna v0.2.2
   Compiling semver v0.11.0
   Compiling threadpool v1.8.1
   Compiling regex v1.4.3
   Compiling rand_core v0.5.1
   Compiling rand_core v0.6.2
   Compiling clap v2.33.3
   Compiling tar v0.4.33
   Compiling cc v1.0.67
   Compiling flate2 v1.0.20
   Compiling backtrace v0.3.56
   Compiling digest v0.9.0
   Compiling block-cipher v0.8.0
   Compiling block-buffer v0.9.0
   Compiling url v2.2.1
   Compiling rand_chacha v0.2.2
   Compiling pem v0.8.3
   Compiling rand_chacha v0.3.0
   Compiling tokio-util v0.6.3
   Compiling openssl-sys v0.9.60
   Compiling ring v0.16.20
   Compiling libz-sys v1.1.2
   Compiling curl-sys v0.4.40+curl-7.75.0
   Compiling zstd-sys v1.4.19+zstd.1.4.8
...skipping...
   Compiling git-testament v0.1.9
   Compiling zeroize v1.2.0
   Compiling tracing-futures v0.2.5
   Compiling thiserror v1.0.24
   Compiling curve25519-dalek v3.0.2
   Compiling darling v0.10.2
   Compiling derive_builder_core v0.9.0
   Compiling sct v0.6.0
   Compiling webpki v0.21.4
   Compiling x25519-dalek v1.1.0
   Compiling rustls v0.19.0
   Compiling h2 v0.3.0
   Compiling tokio-socks v0.5.1
   Compiling tokio-native-tls v0.3.0
   Compiling tokio-rustls v0.22.0
   Compiling rustls-native-certs v0.5.0
   Compiling effective-limits v0.5.2
   Compiling serde_urlencoded v0.7.0
   Compiling ed25519-dalek v1.0.1
   Compiling toml v0.5.8
   Compiling rsa v0.3.0
   Compiling rs_tracing v1.0.1
   Compiling pgp v0.7.1
   Compiling hyper v0.14.4
   Compiling zstd v0.6.0+zstd.1.4.8
   Compiling xz2 v0.1.6
   Compiling hyper-tls v0.5.0
   Compiling hyper-rustls v0.22.1
   Compiling reqwest v0.11.1
   Compiling download v0.6.9 (/build/source/download)
error[E0658]: `match` is not allowed in a `const fn`
  --> src/dist/manifest.rs:71:9
   |
71 | /         match self {
72 | |             Self::GZip => "",
73 | |             Self::XZ => "xz_",
74 | |             Self::ZStd => "zst_",
75 | |         }
   | |_________^
   |
   = note: see issue #49146 <https://github.com/rust-lang/rust/issues/49146> for more information

error: aborting due to previous error

For more information about this error, try `rustc --explain E0658`.
error: could not compile `rustup`.

To learn more, run the command again with --verbose.
warning: build failed, waiting for other jobs to finish...
error: build failed
```
Error portion of the build:
```console
[...]
error[E0658]: `match` is not allowed in a `const fn`
  --> src/dist/manifest.rs:71:9
   |
71 | /         match self {
72 | |             Self::GZip => "",
73 | |             Self::XZ => "xz_",
74 | |             Self::ZStd => "zst_",
75 | |         }
   | |_________^
   |
   = note: see issue #49146 <https://github.com/rust-lang/rust/issues/49146> for more information

error: aborting due to previous error

For more information about this error, try `rustc --explain E0658`.
error: could not compile `rustup`.

To learn more, run the command again with --verbose.
warning: build failed, waiting for other jobs to finish...
error: build failed
```
I _guess_ this is because the version of rust used for building is too old and thus doesn't yet allow/enable `match` in `const fn`s? Would this mean a rust-upgrade is required for making this build? Thanks!
