From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.bindgenHook: use the same clang/libclang as rustc
Date: Tue, 07 Feb 2023 02:57:35 +0000
Message-ID: <207352.c1420124250@nixpkgs.nixlore.dev>
In-Reply-To: <207352@nixpkgs.nixlore.dev>
References: <207352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207352#issuecomment-1420124250
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also causes build failures when cross-compiling to armv6l (and probably others):
```
Running rustc --crate-name build_script_build build.rs --crate-type bin -C opt-level=3 -C codegen-units=1 --edition 2021 --cfg feature="default" --out-dir target/build/r2r_rcl --emit=dep-info,link -L dependency=target/buildDeps --extern bindgen=/nix/store/iq3q6cgzx4blrd7icjl1smhhybv5gjw7-rust_bindgen-0.63.0-lib/lib/libbindgen-e82a3757df.rlib --extern r2r_common=/nix/store/mq61wjl2ckmikc21s5mxyycvn6bgqnwl-rust_r2r_common-0.3.4-lib/lib/libr2r_common-51083e258c.rlib --cap-lints allow --color always
Generate bindings file '/build/r2r_rcl-0.3.4/target/build/r2r_rcl.out/287eb9d48069f6c0c366f5ed178c6dab3fd779e321319a3c1c1b1173cb01720f/rcl_bindings.rs'
/nix/store/nasgvbblxi25r6y1s82il4m0m4ghib68-glibc-2.35-224-dev/include/gnu/stubs.h:7:11: fatal error: 'gnu/stubs-32.h' file not found
thread 'main' panicked at 'Unable to generate bindings: ClangDiagnostic("/nix/store/nasgvbblxi25r6y1s82il4m0m4ghib68-glibc-2.35-224-dev/include/gnu/stubs.h:7:11: fatal error: 'gnu/stubs-32.h' file not found\n")', build.rs:101:10
stack backtrace:
   0: rust_begin_unwind
   1: core::panicking::panic_fmt
   2: core::result::unwrap_failed
   3: build_script_build::main
note: Some details are omitted, run with `RUST_BACKTRACE=full` for a verbose backtrace.
```

This is a splicing problem and can be fixed by adding `rustc` to the `bindgenHook` `callPackage` arguments rather than the top-level arguments.
