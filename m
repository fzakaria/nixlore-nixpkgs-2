From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: 1.50.0 -> 1.51.0
Date: Mon, 29 Mar 2021 22:50:25 +0000
Message-ID: <117605.c809769148@nixpkgs.nixlore.dev>
In-Reply-To: <117605@nixpkgs.nixlore.dev>
References: <117605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117605#issuecomment-809769148
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this breaks the rav1e build, which breaks calibre and a few other things.

```
building '/nix/store/sv5gcsiw25caxrlkflg9n8hkgvq84pia-rav1e-0.4.0.drv'...
unpacking sources
unpacking source archive /nix/store/jv7qg97sa178arf18nsfyvhdj3qim020-rav1e-0.4.0-source
source root is rav1e-0.4.0-source
Executing cargoSetupPostUnpackHook
unpacking source archive /nix/store/fc7d35ai9hcn0ackyj4irg0gly3vmm8h-rav1e-0.4.0-vendor.tar.gz
Finished cargoSetupPostUnpackHook
patching sources
Executing cargoSetupPostPatchHook
Validating consistency between /build/rav1e-0.4.0-source//Cargo.lock and /build/rav1e-0.4.0-vendor.tar.gz/Cargo.lock
Finished cargoSetupPostPatchHook
configuring
building
Executing cargoBuildHook
++ env CC_x86_64-unknown-linux-gnu=/nix/store/pqiwg1jw0s7qzdi4m9xbps2jb98fsxbx-gcc-wrapper-10.2.0/bin/cc CXX_x86_64-unknown-linux-gnu=/nix/store/pqiwg1jw0s7qzdi4m9xbps2jb98fsxbx-gcc-wrapper-10.2.0/bin/c++ CC_x86_64-unknown-linux-gnu=/nix/store/pqiwg1jw0s7qzdi4m9xbps2jb98fsxbx-gcc-wrapper-10.2.0/bin/cc CXX_x86_64-unknown-linux-gnu=/nix/store/pqiwg1jw0s7qzdi4m9xbps2jb98fsxbx-gcc-wrapper-10.2.0/bin/c++ cargo build -j 8 --target x86_64-unknown-linux-gnu --frozen --release
   Compiling autocfg v1.0.1
   Compiling libc v0.2.82
   Compiling const_fn v0.4.5
   Compiling lazy_static v1.4.0
   Compiling rayon-core v1.9.0
   Compiling memchr v2.3.4
   Compiling proc-macro2 v1.0.24
   Compiling cfg-if v1.0.0
   Compiling unicode-xid v0.2.1
   Compiling bitflags v1.2.1
   Compiling syn v1.0.58
   Compiling scopeguard v1.1.0
   Compiling ucd-trie v0.1.3
   Compiling either v1.6.1
   Compiling regex-syntax v0.6.22
   Compiling arrayvec v0.5.2
   Compiling unicode-width v0.1.8
   Compiling log v0.4.13
   Compiling cfg-if v0.1.10
   Compiling signal-hook v0.3.3
   Compiling noop_proc_macro v0.3.0
   Compiling lab v0.8.2
   Compiling rust_hawktracer_proc_macro v0.4.1
   Compiling rust_hawktracer_normal_macro v0.4.1
   Compiling bitstream-io v1.0.0
   Compiling y4m v0.7.0
   Compiling scan_fmt v0.2.5
   Compiling paste v1.0.4
   Compiling thread_local v1.1.0
   Compiling pest v2.1.3
   Compiling textwrap v0.11.0
   Compiling crossbeam-utils v0.8.1
   Compiling memoffset v0.6.1
   Compiling num-traits v0.2.14
   Compiling rayon v1.5.0
   Compiling num-integer v0.1.44
   Compiling itertools v0.10.0
   Compiling ivf v0.1.1 (/build/rav1e-0.4.0-source/ivf)
   Compiling rust_hawktracer v0.7.0
   Compiling semver-parser v0.10.2
   Compiling aho-corasick v0.7.15
   Compiling clap v2.33.3
   Compiling time v0.1.43
   Compiling num_cpus v1.13.0
   Compiling jobserver v0.1.21
   Compiling quote v1.0.8
   Compiling terminal_size v0.1.15
   Compiling signal-hook-registry v1.3.0
   Compiling fern v0.6.0
   Compiling semver v0.11.0
   Compiling regex v1.4.3
   Compiling cc v1.0.66
   Compiling simd_helpers v0.1.0
   Compiling crossbeam-epoch v0.9.1
   Compiling crossbeam-channel v0.5.0
   Compiling crossbeam-queue v0.3.1
   Compiling rustc_version v0.3.2
   Compiling console v0.14.0
   Compiling crossbeam-deque v0.8.0
   Compiling chrono v0.4.19
   Compiling crossbeam v0.8.0
   Compiling vergen v3.0.4 (/build/rav1e-0.4.0-source/crates/vergen)
   Compiling nasm-rs v0.2.0
   Compiling thiserror-impl v1.0.23
   Compiling num-derive v0.3.3
   Compiling arg_enum_proc_macro v0.3.0
   Compiling rav1e v0.4.0 (/build/rav1e-0.4.0-source)
   Compiling v_frame v0.2.0 (/build/rav1e-0.4.0-source/v_frame)
error: failed to run custom build command for `rav1e v0.4.0 (/build/rav1e-0.4.0-source)`

Caused by:
  process didn't exit successfully: `/build/rav1e-0.4.0-source/target/release/build/rav1e-87ceffaae9988664/build-script-build` (exit code: 101)
  --- stderr
  thread 'main' panicked at 'called `Result::unwrap()` on an `Err` value: LlvmVersionError(MinorVersionMustBeZeroAfter4)', build.rs:179:16
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...
error: build failed
builder for '/nix/store/sv5gcsiw25caxrlkflg9n8hkgvq84pia-rav1e-0.4.0.drv' failed with exit code 101
error: build of '/nix/store/sv5gcsiw25caxrlkflg9n8hkgvq84pia-rav1e-0.4.0.drv' failed
```
