From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cargo-fuzz fails to build
Date: Tue, 04 Aug 2020 23:38:38 +0000
Message-ID: <94690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94690
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`cargo-fuzz` fails to build, apparently from trying to use a nightly-Rust-only `-Z` option with a non-nightly `rustc`, as seen in the following log:

cargo-fuzz build log
<pre>`
building '/nix/store/qrkzwq9irkz9kg324gz236siq60pp76r-cargo-fuzz-0.8.0.drv'...
unpacking sources
unpacking source archive /nix/store/1ac93gws50qaxls4d2p1pi6r5kc9f7mk-source
source root is source
unpacking source archive /nix/store/i3ag8kx7r74qh711ycjpl6mbibhqmyqf-cargo-fuzz-0.8.0-vendor.tar.gz
patching sources
Validating consistency between /build/source/Cargo.lock and /build/cargo-fuzz-0.8.0-vendor.tar.gz/Cargo.lock
configuring
building
++ env CC_x86_64-unknown-linux-gnu=/nix/store/q4xzgxvcbdy30cyd609y2cs5a50fwdrk-gcc-wrapper-9.3.0/bin/cc CXX_x86_64-unknown-linux-gnu=/nix/store/q4xzgxvcbdy30cyd609y2cs5a50fwdrk-gcc-wrapper-9.3.0/bin/c++ CC_x86_64-unknown-linux-gnu=/nix/store/q4xzgxvcbdy30cyd609y2cs5a50fwdrk-gcc-wrapper-9.3.0/bin/cc CXX_x86_64-unknown-linux-gnu=/nix/store/q4xzgxvcbdy30cyd609y2cs5a50fwdrk-gcc-wrapper-9.3.0/bin/c++ cargo build --release --target x86_64-unknown-linux-gnu --frozen
   Compiling proc-macro2 v1.0.18
   Compiling unicode-xid v0.2.0
   Compiling syn v1.0.30
   Compiling libc v0.2.71
   Compiling version_check v0.9.2
   Compiling getrandom v0.1.14
   Compiling cfg-if v0.1.10
   Compiling bitflags v1.2.1
   Compiling ppv-lite86 v0.2.8
   Compiling unicode-segmentation v1.6.0
   Compiling serde v1.0.111
   Compiling unicode-width v0.1.7
   Compiling vec_map v0.8.2
   Compiling anyhow v1.0.31
   Compiling ansi_term v0.11.0
   Compiling strsim v0.8.0
   Compiling lazy_static v1.4.0
   Compiling remove_dir_all v0.5.2
   Compiling proc-macro-error-attr v1.0.2
   Compiling proc-macro-error v1.0.2
   Compiling textwrap v0.11.0
   Compiling heck v0.3.1
   Compiling quote v1.0.7
   Compiling atty v0.2.14
   Compiling rand_core v0.5.1
   Compiling clap v2.33.1
   Compiling rand_chacha v0.2.2
   Compiling rand v0.7.3
   Compiling tempfile v3.1.0
   Compiling syn-mid v0.5.0
   Compiling serde_derive v1.0.111
   Compiling structopt-derive v0.4.7
   Compiling structopt v0.3.14
   Compiling toml v0.5.6
   Compiling cargo-fuzz v0.8.0 (/build/source)
    Finished release [optimized] target(s) in 1m 33s
running tests
Running cargo test --release --target x86_64-unknown-linux-gnu --frozen --
   Compiling memchr v2.3.3
   Compiling autocfg v1.0.0
   Compiling ryu v1.0.5
   Compiling log v0.4.8
   Compiling escargot v0.5.0
   Compiling predicates-core v1.0.0
   Compiling itoa v0.4.5
   Compiling regex-syntax v0.6.18
   Compiling doc-comment v0.3.3
   Compiling difference v2.0.0
   Compiling normalize-line-endings v0.3.0
   Compiling treeline v0.1.0
   Compiling thread_local v1.0.1
   Compiling predicates-tree v1.0.0
   Compiling num-traits v0.2.11
   Compiling wait-timeout v0.2.0
   Compiling aho-corasick v0.7.10
   Compiling serde_json v1.0.54
   Compiling regex v1.3.9
   Compiling float-cmp v0.6.0
   Compiling predicates v1.0.4
   Compiling assert_cmd v0.12.2
   Compiling cargo-fuzz v0.8.0 (/build/source)
    Finished release [optimized] target(s) in 29.83s
     Running target/x86_64-unknown-linux-gnu/release/deps/cargo_fuzz-eef16f8da9cf53d0

running 0 tests

test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out

     Running target/x86_64-unknown-linux-gnu/release/deps/tests-a3d98caa2bc9d452

running 22 tests
test add_twice ... ok
test add ... FAILED
test build_all ... FAILED
test build_dev ... FAILED
test build_one ... FAILED
test help ... ok
test init_finds_parent_project ... ok
test init_twice ... ok
test debug_fmt ... FAILED
test cmin ... FAILED
test init ... FAILED
test list ... ok
test init_with_target ... FAILED
test run_alt_corpus ... FAILED
test run_a_few_inputs ... FAILED
test run_one_input ... FAILED
test run_no_crash ... FAILED
test run_with_msan_no_crash ... FAILED
test run_with_crash ... FAILED
test run_with_msan_with_crash ... FAILED
test run_without_sanitizer_with_crash ... FAILED
test tmin ... FAILED

failures:

---- add stdout ----
 ============ /build/source/target/x86_64-unknown-linux-gnu/tests/t0 ===============
thread 'add' panicked at 'Unexpected failure.
code-1
stderr=```error: failed to run `rustc` to learn about target-specific information

Caused by:
  process didn't exit successfully: `rustc - --crate-name ___ --print=file-names --cfg fuzzing -Cpasses=sancov -Cllvm-args=-sanitizer-coverage-level=4 -Cllvm-args=-sanitizer-coverage-trace-compares -Cllvm-args=-sanitizer-coverage-inline-8bit-counters -Cllvm-args=-sanitizer-coverage-pc-table -Clink-dead-code -Zsanitizer=address -Cllvm-args=-sanitizer-coverage-stack-depth -Cdebug-assertions -C codegen-units=1 --target x86_64-unknown-linux-gnu --crate-type bin --crate-type rlib --crate-type dylib --crate-type cdylib --crate-type staticlib --crate-type proc-macro --print=sysroot --print=cfg` (exit code: 1)
--- stderr
error: the option `Z` is only accepted on the nightly compiler


Error: failed to build fuzz script: "cargo" "build" "--manifest-path" "/build/source/target/x86_64-unknown-linux-gnu/tests/t0/fuzz/Cargo.toml" "--target" "x86_64-unknown-linux-gnu" "--release" "--bin" "new_fuzz_target"
```
command=`"/build/source/target/x86_64-unknown-linux-gnu/release/cargo-fuzz" "run" "new_fuzz_target" "--" "-runs=1"`
code=1
stdout=``````
stderr=```error: failed to run `rustc` to learn about target-specific information

Caused by:
  process didn't exit successfully: `rustc - --crate-name ___ --print=file-names --cfg fuzzing -Cpasses=sancov -Cllvm-args=-sanitizer-coverage-level=4 -Cllvm-args=-sanitizer-coverage-trace-compares -Cllvm-args=-sanitizer-coverage-inline-8bit-counters -Cllvm-args=-sanitizer-coverage-pc-table -Clink-dead-code -Zsanitizer=address -Cllvm-args=-sanitizer-coverage-stack-depth -Cdebug-assertions -C codegen-units=1 --target x86_64-unknown-linux-gnu --crate-type bin --crate-type rlib --crate-type dylib --crate-type cdylib --crate-type staticlib --crate-type proc-macro --print=sysroot --print=cfg` (exit code: 1)
--- stderr
error: the option `Z` is only accepted on the nightly compiler


Error: failed to build fuzz script: "cargo" "build" "--manifest-path" "/build/source/target/x86_64-unknown-linux-gnu/tests/t0/fuzz/Cargo.toml" "--target" "x86_64-unknown-linux-gnu" "--release" "--bin" "new_fuzz_target"
```
', /build/cargo-fuzz-0.8.0-vendor.tar.gz/assert_cmd/src/assert.rs:154:13
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- build_all stdout ----
 ============ /build/source/target/x86_64-unknown-linux-gnu/tests/t2 ===============
thread 'build_all' panicked at 'Unexpected failure.
code-1
stderr=```error: failed to run `rustc` to learn about target-specific information

Caused by:
  process didn't exit successfully: `rustc - --crate-name ___ --print=file-names --cfg fuzzing -Cpasses=sancov -Cllvm-args=-sanitizer-coverage-level=4 -Cllvm-args=-sanitizer-coverage-trace-compares -Cllvm-args=-sanitizer-coverage-inline-8bit-counters -Cllvm-args=-sanitizer-coverage-pc-table -Clink-dead-code -Zsanitizer=address -Cllvm-args=-sanitizer-coverage-stack-depth -Cdebug-assertions -C codegen-units=1 --target x86_64-unknown-linux-gnu --crate-type bin --crate-type rlib --crate-type dylib --crate-type cdylib --crate-type staticlib --crate-type proc-macro --print=sysroot --print=cfg` (exit code: 1)
--- stderr
error: the option `Z` is only accepted on the nightly compiler


Error: failed to build fuzz script: "cargo" "build" "--manifest-path" "/build/source/target/x86_64-unknown-linux-gnu/tests/t2/fuzz/Cargo.toml" "--target" "x86_64-unknown-linux-gnu" "--release" "--bins"
```
command=`"/build/source/target/x86_64-unknown-linux-gnu/release/cargo-fuzz" "build"`
code=1
stdout=``````
stderr=```error: failed to run `rustc` to learn about target-specific information

Caused by:
  process didn't exit successfully: `rustc - --crate-name ___ --print=file-names --cfg fuzzing -Cpasses=sancov -Cllvm-args=-sanitizer-coverage-level=4 -Cllvm-args=-sanitizer-coverage-trace-compares -Cllvm-args=-sanitizer-coverage-inline-8bit-counters -Cllvm-args=-sanitizer-coverage-pc-table -Clink-dead-code -Zsanitizer=address -Cllvm-args=-sanitizer-coverage-stack-depth -Cdebug-assertions -C codegen-units=1 --target x86_64-unknown-linux-gnu --crate-type bin --crate-type rlib --crate-type dylib --crate-type cdylib --crate-type staticlib --crate-type proc-macro --print=sysroot --print=cfg` (exit code: 1)
--- stderr
error: the option `Z` is only accepted on the nightly compiler


Error: failed to build fuzz script: "cargo" "build" "--manifest-path" "/build/source/target/x86_64-unknown-linux-gnu/tests/t2/fuzz/Cargo.toml" "--target" "x86_64-unknown-linux-gnu" "--release" "--bins"
```
', /build/cargo-fuzz-0.8.0-vendor.tar.gz/assert_cmd/src/assert.rs:154:13

---- build_dev stdout ----
 ============ /build/source/target/x86_64-unknown-linux-gnu/tests/t3 ===============
thread 'build_dev' panicked at 'Unexpected failure.
code-1
stderr=```error: failed to run `rustc` to learn about target-specific information

Caused by:
  process didn't exit successfully: `rustc - --crate-name ___ --print=file-names --cfg fuzzing -Cpasses=sancov -Cllvm-args=-sanitizer-coverage-level=4 -Cllvm-args=-sanitizer-coverage-trace-compares -Cllvm-args=-sanitizer-coverage-inline-8bit-counters -Cllvm-args=-sanitizer-coverage-pc-table -Clink-dead-code -Zsanitizer=address -Cllvm-args=-sanitizer-coverage-stack-depth -Cdebug-assertions --target x86_64-unknown-linux-gnu --crate-type bin --crate-type rlib --crate-type dylib --crate-type cdylib --crate-type staticlib --crate-type proc-macro --print=sysroot --print=cfg` (exit code: 1)
--- stderr
error: the option `Z` is only accepted on the nightly compiler


Error: failed to build fuzz script: "cargo" "build" "--manifest-path" "/build/source/target/x86_64-unknown-linux-gnu/tests/t3/fuzz/Cargo.toml" "--target" "x86_64-unknown-linux-gnu" "--bins"
```
command=`"/build/source/target/x86_64-unknown-linux-gnu/release/cargo-fuzz" "build" "--dev"`
code=1
stdout=``````
stderr=```error: failed to run `rustc` to learn about target-specific information

Caused by:
  process didn't exit successfully: `rustc - --crate-name ___ --print=file-names --cfg fuzzing -Cpasses=sancov -Cllvm-args=-sanitizer-coverage-level=4 -Cllvm-args=-sanitizer-coverage-trace-compares -Cllvm-args=-sanitizer-coverage-inline-8bit-counters -Cllvm-args=-sanitizer-coverage-pc-table -Clink-dead-code -Zsanitizer=address -Cllvm-args=-sanitizer-coverage-stack-depth -Cdebug-assertions --target x86_64-unknown-linux-gnu --crate-type bin --crate-type rlib --crate-type dylib --crate-type cdylib --crate-type staticlib --crate-type proc-macro --print=sysroot --print=cfg` (exit code: 1)
--- stderr
error: the option `Z` is only accepted on the nightly compiler


Error: failed to build fuzz script: "cargo" "build" "--manifest-path" "/build/source/target/x86_64-unknown-linux-gnu/tests/t3/fuzz/Cargo.toml" "--target" "x86_64-unknown-linux-gnu" "--bins"
```
', /build/cargo-fuzz-0.8.0-vendor.tar.gz/assert_cmd/src/assert.rs:154:13

---- build_one stdout ----
 ============ /build/source/target/x86_64-unknown-linux-gnu/tests/t4 ===============
thread 'build_one' panicked at 'Unexpected failure.
code-1
stderr=```error: failed to run `rustc` to learn about target-specific information

Caused by:
  process didn't exit successfully: `rustc - --crate-name ___ --print=file-names --cfg fuzzing -Cpasses=sancov -Cllvm-args=-sanitizer-coverage-level=4 -Cllvm-args=-sanitizer-coverage-trace-compares -Cllvm-args=-sanitizer-coverage-inline-8bit-counters -Cllvm-args=-sanitizer-coverage-pc-table -Clink-dead-code -Zsanitizer=address -Cllvm-args=-sanitizer-coverage-stack-depth -Cdebug-assertions -C codegen-units=1 --target x86_64-unknown-linux-gnu --crate-type bin --crate-type rlib --crate-type dylib --crate-type cdylib --crate-type staticlib --crate-type proc-macro --print=sysroot --print=cfg` (exit code: 1)
--- stderr
error: the option `Z` is only accepted on the nightly compiler


Error: failed to build fuzz script: "cargo" "build" "--manifest-path" "/build/source/target/x86_64-unknown-linux-gnu/tests/t4/fuzz/Cargo.toml" "--target" "x86_64-unknown-linux-gnu" "--release" "--bins"
```
command=`"/build/source/target/x86_64-unknown-linux-gnu/release/cargo-fuzz" "build"`
code=1
stdout=``````
stderr=```error: failed to run `rustc` to learn about target-specific information

Caused by:
  process didn't exit successfully: `rustc - --crate-name ___ --print=file-names --cfg fuzzing -Cpasses=sancov -Cllvm-args=-sanitizer-coverage-level=4 -Cllvm-args=-sanitizer-coverage-trace-compares -Cllvm-args=-sanitizer-coverage-inline-8bit-counters -Cllvm-args=-sanitizer-coverage-pc-table -Clink-dead-code -Zsanitizer=address -Cllvm-args=-sanitizer-coverage-stack-depth -Cdebug-assertions -C codegen-units=1 --target x86_64-unknown-linux-gnu --crate-type bin --crate-type rlib --crate-type dylib --crate-type cdylib --crate-type staticlib --crate-type proc-macro --print=sysroot --print=cfg` (exit code: 1)
--- stderr
error: the option `Z` is only accepted on the nightly compiler


Error: failed to build fuzz script: "cargo" "build" "--manifest-path" "/build/source/target/x86_64-unknown-linux-gnu/tests/t4/fuzz/Cargo.toml" "--target" "x86_64-unknown-linux-gnu" "--release" "--bins"
```
', /build/cargo-fuzz-0.8.0-vendor.tar.gz/assert_cmd/src/assert.rs:154:13

---- debug_fmt stdout ----
 ============ /build/source/target/x86_64-unknown-linux-gnu/tests/t7 ===============
thread 'debug_fmt' panicked at 'Unexpected stderr, failed var.contains("\nRgb {\n    r: 49,\n    g: 49,\n    b: 49,\n}")
└── var as str: Error: failed to run `cargo fuzz fmt` on input: fuzz/corpus/debugfmt/0

Caused by:
    Fuzz target 'debugfmt' exited with failure when attemping to debug formatting an interesting input that we discovered!

    Artifact: fuzz/corpus/debugfmt/0

    Command: "cargo" "run" "--manifest-path" "/build/source/target/x86_64-unknown-linux-gnu/tests/t7/fuzz/Cargo.toml" "--target" "x86_64-unknown-linux-gnu" "--release" "--bin" "debugfmt" "--" "-artifact_prefix=/build/source/target/x86_64-unknown-linux-gnu/tests/t7/fuzz/artifacts/debugfmt/" "fuzz/corpus/debugfmt/0"

    Status: exit code: 101

    === stdout ===

    === stderr ===
    error: failed to run `rustc` to learn about target-specific information

    Caused by:
      process didn't exit successfully: `rustc - --crate-name ___ --print=file-names --cfg fuzzing -Cpasses=sancov -Cllvm-args=-sanitizer-coverage-level=4 -Cllvm-args=-sanitizer-coverage-trace-compares -Cllvm-args=-sanitizer-coverage-inline-8bit-counters -Cllvm-args=-sanitizer-coverage-pc-table -Clink-dead-code -Zsanitizer=address -Cllvm-args=-sanitizer-coverage-stack-depth -Cdebug-assertions -C codegen-units=1 --target x86_64-unknown-linux-gnu --crate-type bin --crate-type rlib --crate-type dylib --crate-type cdylib --crate-type staticlib --crate-type proc-macro --print=sysroot --print=cfg` (exit code: 1)
    --- stderr
    error: the option `Z` is only accepted on the nightly compiler

command=`"/build/source/target/x86_64-unknown-linux-gnu/release/cargo-fuzz" "fmt" "debugfmt" "fuzz/corpus/debugfmt/0"`
code=1
stdout=``````
stderr=```Error: failed to run `cargo fuzz fmt` on input: fuzz/corpus/debugfmt/0

Caused by:
    Fuzz target 'debugfmt' exited with failure when attemping to debug formatting an interesting input that we discovered!

    Artifact: fuzz/corpus/debugfmt/0

    Command: "cargo" "run" "--manifest-path" "/build/source/target/x86_64-unknown-linux-gnu/tests/t7/fuzz/Cargo.toml" "--target" "x86_64-unknown-linux-gnu" "--release" "--bin" "debugfmt" "--" "-artifact_prefix=/build/source/target/x86_64-unknown-linux-gnu/tests/t7/fuzz/artifacts/debugfmt/" "fuzz/corpus/debugfmt/0"

    Status: exit code: 101

    === stdout ===


    === stderr ===
    error: failed to run `rustc` to learn about target-specific information

    Caused by:
      process didn't exit successfully: `rustc - --crate-name ___ --print=file-names --cfg fuzzing -Cpasses=sancov -Cllvm-args=-sanitizer-coverage-level=4 -Cllvm-args=-sanitizer-coverage-trace-compares -Cllvm-args=-sanitizer-coverage-inline-8bit-counters -Cllvm-args=-sanitizer-coverage-pc-table -Clink-dead-code -Zsanitizer=address -Cllvm-args=-sanitizer-coverage-stack-depth -Cdebug-assertions -C codegen-units=1 --target x86_64-unknown-linux-gnu --crate-type bin --crate-type rlib --crate-type dylib --crate-type cdylib --crate-type staticlib --crate-type proc-macro --print=sysroot --print=cfg` (exit code: 1)
    --- stderr
    error: the option `Z` is only accepted on the nightly compiler



```
', /build/cargo-fuzz-0.8.0-vendor.tar.gz/assert_cmd/src/assert.rs:445:17

---- cmin stdout ----
 ============ /build/source/target/x86_64-unknown-linux-gnu/tests/t5 ===============
thread 'cmin' panicked at 'Unexpected failure.
code-1
stderr=```error: failed to run `rustc` to learn about target-specific information

Caused by:
  process didn't exit successfully: `rustc - --crate-name ___ --print=file-names --cfg fuzzing -Cpasses=sancov -Cllvm-args=-sanitizer-coverage-level=4 -Cllvm-args=-sanitizer-coverage-trace-compares -Cllvm-args=-sanitizer-coverage-inline-8bit-counters -Cllvm-args=-sanitizer-coverage-pc-table -Clink-dead-code -Zsanitizer=address -Cllvm-args=-sanitizer-coverage-stack-depth -Cdebug-assertions -C codegen-units=1 --target x86_64-unknown-linux-gnu --crate-type bin --crate-type rlib --crate-type dylib --crate-type cdylib --crate-type staticlib --crate-type proc-macro --print=sysroot --print=cfg` (exit code: 1)
--- stderr
error: the option `Z` is only accepted on the nightly compiler


Error: failed to build fuzz script: "cargo" "build" "--manifest-path" "/build/source/target/x86_64-unknown-linux-gnu/tests/t5/fuzz/Cargo.toml" "--target" "x86_64-unknown-linux-gnu" "--release" "--bin" "foo"
```
command=`"/build/source/target/x86_64-unknown-linux-gnu/release/cargo-fuzz" "cmin" "foo"`
code=1
stdout=``````
stderr=```error: failed to run `rustc` to learn about target-specific information

Caused by:
  process didn't exit successfully: `rustc - --crate-name ___ --print=file-names --cfg fuzzing -Cpasses=sancov -Cllvm-args=-sanitizer-coverage-level=4 -Cllvm-args=-sanitizer-coverage-trace-compares -Cllvm-args=-sanitizer-coverage-inline-8bit-counters -Cllvm-args=-sanitizer-coverage-pc-table -Clink-dead-code -Zsanitizer=address -Cllvm-args=-sanitizer-coverage-stack-depth -Cdebug-assertions -C codegen-units=1 --target x86_64-unknown-linux-gnu --crate-type bin --crate-type rlib --crate-type dylib --crate-type cdylib --crate-type staticlib --crate-type proc-macro --print=sysroot --print=cfg` (exit code: 1)
--- stderr
error: the option `Z` is only accepted on the nightly compiler


Error: failed to build fuzz script: "cargo" "build" "--manifest-path" "/build/source/target/x86_64-unknown-linux-gnu/tests/t5/fuzz/Cargo.toml" "--target" "x86_64-unknown-linux-gnu" "--release" "--bin" "foo"
```
', /build/cargo-fuzz-0.8.0-vendor.tar.gz/assert_cmd/src/assert.rs:154:13

---- init stdout ----
 ============ /build/source/target/x86_64-unknown-linux-gnu/tests/t6 ===============
thread 'init' panicked at 'Unexpected failure.
code-1
stderr=```error: failed to run `rustc` to learn about target-specific information

Caused by:
  process didn't exit successfully: `rustc - --crate-name ___ --print=file-names --cfg fuzzing -Cpasses=sancov -Cllvm-args=-sanitizer-coverage-level=4 -Cllvm-args=-sanitizer-coverage-trace-compares -Cllvm-args=-sanitizer-coverage-inline-8bit-counters -Cllvm-args=-sanitizer-coverage-pc-table -Clink-dead-code -Zsanitizer=address -Cllvm-args=-sanitizer-coverage-stack-depth -Cdebug-assertions -C codegen-units=1 --target x86_64-unknown-linux-gnu --crate-type bin --crate-type rlib --crate-type dylib --crate-type cdylib --crate-type staticlib --crate-type proc-macro --print=sysroot --print=cfg` (exit code: 1)
--- stderr
error: the option `Z` is only accepted on the nightly compiler


Error: failed to build fuzz script: "cargo" "build" "--manifest-path" "/build/source/target/x86_64-unknown-linux-gnu/tests/t6/fuzz/Cargo.toml" "--target" "x86_64-unknown-linux-gnu" "--release" "--bin" "fuzz_target_1"
```
command=`"/build/source/target/x86_64-unknown-linux-gnu/release/cargo-fuzz" "run" "fuzz_target_1" "--" "-runs=1"`
code=1
stdout=``````
stderr=```error: failed to run `rustc` to learn about target-specific information

Caused by:
  process didn't exit successfully: `rustc - --crate-name ___ --print=file-names --cfg fuzzing -Cpasses=sancov -Cllvm-args=-sanitizer-coverage-level=4 -Cllvm-args=-sanitizer-coverage-trace-compares -Cllvm-args=-sanitizer-coverage-inline-8bit-counters -Cllvm-args=-sanitizer-coverage-pc-table -Clink-dead-code -Zsanitizer=address -Cllvm-args=-sanitizer-coverage-stack-depth -Cdebug-assertions -C codegen-units=1 --target x86_64-unknown-linux-gnu --crate-type bin --crate-type rlib --crate-type dylib --crate-type cdylib --crate-type staticlib --crate-type proc-macro --print=sysroot --print=cfg` (exit code: 1)
--- stderr
error: the option `Z` is only accepted on the nightly compiler


Error: failed to build fuzz script: "cargo" "build" "--manifest-path" "/build/source/target/x86_64-unknown-linux-gnu/tests/t6/fuzz/Cargo.toml" "--target" "x86_64-unknown-linux-gnu" "--release" "--bin" "fuzz_target_1"
```
', /build/cargo-fuzz-0.8.0-vendor.tar.gz/assert_cmd/src/assert.rs:154:13

---- init_with_target stdout ----
 ============ /build/source/target/x86_64-unknown-linux-gnu/tests/t10 ===============
thread 'init_with_target' panicked at 'Unexpected failure.
code-1
stderr=```error: failed to run `rustc` to learn about target-specific information

Caused by:
  process didn't exit successfully: `rustc - --crate-name ___ --print=file-names --cfg fuzzing -Cpasses=sancov -Cllvm-args=-sanitizer-coverage-level=4 -Cllvm-args=-sanitizer-coverage-trace-compares -Cllvm-args=-sanitizer-coverage-inline-8bit-counters -Cllvm-args=-sanitizer-coverage-pc-table -Clink-dead-code -Zsanitizer=address -Cllvm-args=-sanitizer-coverage-stack-depth -Cdebug-assertions -C codegen-units=1 --target x86_64-unknown-linux-gnu --crate-type bin --crate-type rlib --crate-type dylib --crate-type cdylib --crate-type staticlib --crate-type proc-macro --print=sysroot --print=cfg` (exit code: 1)
--- stderr
error: the option `Z` is only accepted on the nightly compiler


Error: failed to build fuzz script: "cargo" "build" "--manifest-path" "/build/source/target/x86_64-unknown-linux-gnu/tests/t10/fuzz/Cargo.toml" "--target" "x86_64-unknown-linux-gnu" "--release" "--bin" "custom_target_name"
```
command=`"/build/source/target/x86_64-unknown-linux-gnu/release/cargo-fuzz" "run" "custom_target_name" "--" "-runs=1"`
code=1
stdout=``````
stderr=```error: failed to run `rustc` to learn about target-specific information

Caused by:
  process didn't exit successfully: `rustc - --crate-name ___ --print=file-names --cfg fuzzing -Cpasses=sancov -Cllvm-args=-sanitizer-coverage-level=4 -Cllvm-args=-sanitizer-coverage-trace-compares -Cllvm-args=-sanitizer-coverage-inline-8bit-counters -Cllvm-args=-sanitizer-coverage-pc-table -Clink-dead-code -Zsanitizer=address -Cllvm-args=-sanitizer-coverage-stack-depth -Cdebug-assertions -C codegen-units=1 --target x86_64-unknown-linux-gnu --crate-type bin --crate-type rlib --crate-type dylib --crate-type cdylib --crate-type staticlib --crate-type proc-macro --print=sysroot --print=cfg` (exit code: 1)
--- stderr
error: the option `Z` is only accepted on the nightly compiler


Error: failed to build fuzz script: "cargo" "build" "--manifest-path" "/build/source/target/x86_64-unknown-linux-gnu/tests/t10/fuzz/Cargo.toml" "--target" "x86_64-unknown-linux-gnu" "--release" "--bin" "custom_target_name"
```
', /build/cargo-fuzz-0.8.0-vendor.tar.gz/assert_cmd/src/assert.rs:154:13

---- run_alt_corpus stdout ----
 ============ /build/source/target/x86_64-unknown-linux-gnu/tests/t13 ===============
thread 'run_alt_corpus' panicked at 'Unexpected stderr, failed ((var.contains("3 files found in fuzz/alt-corpus/run_alt") && (! var.contains("fuzz/corpus/run_alt"))) && var.contains("Done 4 runs in"))
├── var as str: error: failed to run `rustc` to learn about target-specific information

Caused by:
  process didn't exit successfully: `rustc - --crate-name ___ --print=file-names --cfg fuzzing -Cpasses=sancov -Cllvm-args=-sanitizer-coverage-level=4 -Cllvm-args=-sanitizer-coverage-trace-compares -Cllvm-args=-sanitizer-coverage-inline-8bit-counters -Cllvm-args=-sanitizer-coverage-pc-table -Clink-dead-code -Zsanitizer=address -Cllvm-args=-sanitizer-coverage-stack-depth -Cdebug-assertions -C codegen-units=1 --target x86_64-unknown-linux-gnu --crate-type bin --crate-type rlib --crate-type dylib --crate-type cdylib --crate-type staticlib --crate-type proc-macro --print=sysroot --print=cfg` (exit code: 1)
--- stderr
error: the option `Z` is only accepted on the nightly compiler

Error: failed to build fuzz script: "cargo" "build" "--manifest-path" "/build/source/target/x86_64-unknown-linux-gnu/tests/t13/fuzz/Cargo.toml" "--target" "x86_64-unknown-linux-gnu" "--release" "--bin" "run_alt"

└── (var.contains("3 files found in fuzz/alt-corpus/run_alt") && (! var.contains("fuzz/corpus/run_alt")))
    └── var.contains("3 files found in fuzz/alt-corpus/run_alt")

command=`"/build/source/target/x86_64-unknown-linux-gnu/release/cargo-fuzz" "run" "run_alt" "fuzz/alt-corpus/run_alt" "--" "-runs=0"`
code=1
stdout=``````
stderr=```error: failed to run `rustc` to learn about target-specific information

Caused by:
  process didn't exit successfully: `rustc - --crate-name ___ --print=file-names --cfg fuzzing -Cpasses=sancov -Cllvm-args=-sanitizer-coverage-level=4 -Cllvm-args=-sanitizer-coverage-trace-compares -Cllvm-args=-sanitizer-coverage-inline-8bit-counters -Cllvm-args=-sanitizer-coverage-pc-table -Clink-dead-code -Zsanitizer=address -Cllvm-args=-sanitizer-coverage-stack-depth -Cdebug-assertions -C codegen-units=1 --target x86_64-unknown-linux-gnu --crate-type bin --crate-type rlib --crate-type dylib --crate-type cdylib --crate-type staticlib --crate-type proc-macro --print=sysroot --print=cfg` (exit code: 1)
--- stderr
error: the option `Z` is only accepted on the nightly compiler


Error: failed to build fuzz script: "cargo" "build" "--manifest-path" "/build/source/target/x86_64-unknown-linux-gnu/tests/t13/fuzz/Cargo.toml" "--target" "x86_64-unknown-linux-gnu" "--release" "--bin" "run_alt"
```
', /build/cargo-fuzz-0.8.0-vendor.tar.gz/assert_cmd/src/assert.rs:445:17

---- run_a_few_inputs stdout ----
 ============ /build/source/target/x86_64-unknown-linux-gnu/tests/t12 ===============
thread 'run_a_few_inputs' panicked at 'Unexpected stderr, failed (var.contains("Running 4 inputs 1 time(s) each.") && var.contains("Running: fuzz/corpus/run_few/pass"))
├── var as str: error: failed to run `rustc` to learn about target-specific information

Caused by:
  process didn't exit successfully: `rustc - --crate-name ___ --print=file-names --cfg fuzzing -Cpasses=sancov -Cllvm-args=-sanitizer-coverage-level=4 -Cllvm-args=-sanitizer-coverage-trace-compares -Cllvm-args=-sanitizer-coverage-inline-8bit-counters -Cllvm-args=-sanitizer-coverage-pc-table -Clink-dead-code -Zsanitizer=address -Cllvm-args=-sanitizer-coverage-stack-depth -Cdebug-assertions -C codegen-units=1 --target x86_64-unknown-linux-gnu --crate-type bin --crate-type rlib --crate-type dylib --crate-type cdylib --crate-type staticlib --crate-type proc-macro --print=sysroot --print=cfg` (exit code: 1)
--- stderr
error: the option `Z` is only accepted on the nightly compiler

Error: failed to build fuzz script: "cargo" "build" "--manifest-path" "/build/source/target/x86_64-unknown-linux-gnu/tests/t12/fuzz/Cargo.toml" "--target" "x86_64-unknown-linux-gnu" "--release" "--bin" "run_few"

└── var.contains("Running 4 inputs 1 time(s) each.")

command=`"/build/source/target/x86_64-unknown-linux-gnu/release/cargo-fuzz" "run" "run_few" "fuzz/corpus/run_few/pass-0" "fuzz/corpus/run_few/pass-1" "fuzz/corpus/run_few/pass-2" "fuzz/corpus/run_few/pass-3"`
code=1
stdout=``````
stderr=```error: failed to run `rustc` to learn about target-specific information

Caused by:
  process didn't exit successfully: `rustc - --crate-name ___ --print=file-names --cfg fuzzing -Cpasses=sancov -Cllvm-args=-sanitizer-coverage-level=4 -Cllvm-args=-sanitizer-coverage-trace-compares -Cllvm-args=-sanitizer-coverage-inline-8bit-counters -Cllvm-args=-sanitizer-coverage-pc-table -Clink-dead-code -Zsanitizer=address -Cllvm-args=-sanitizer-coverage-stack-depth -Cdebug-assertions -C codegen-units=1 --target x86_64-unknown-linux-gnu --crate-type bin --crate-type rlib --crate-type dylib --crate-type cdylib --crate-type staticlib --crate-type proc-macro --print=sysroot --print=cfg` (exit code: 1)
--- stderr
error: the option `Z` is only accepted on the nightly compiler


Error: failed to build fuzz script: "cargo" "build" "--manifest-path" "/build/source/target/x86_64-unknown-linux-gnu/tests/t12/fuzz/Cargo.toml" "--target" "x86_64-unknown-linux-gnu" "--release" "--bin" "run_few"
```
', /build/cargo-fuzz-0.8.0-vendor.tar.gz/assert_cmd/src/assert.rs:445:17

---- run_one_input stdout ----
 ============ /build/source/target/x86_64-unknown-linux-gnu/tests/t15 ===============
thread 'run_one_input' panicked at 'Unexpected stderr, failed (var.contains("Running 1 inputs 1 time(s) each.") && var.contains("Running: fuzz/corpus/run_one/pass"))
├── var as str: error: failed to run `rustc` to learn about target-specific information

Caused by:
  process didn't exit successfully: `rustc - --crate-name ___ --print=file-names --cfg fuzzing -Cpasses=sancov -Cllvm-args=-sanitizer-coverage-level=4 -Cllvm-args=-sanitizer-coverage-trace-compares -Cllvm-args=-sanitizer-coverage-inline-8bit-counters -Cllvm-args=-sanitizer-coverage-pc-table -Clink-dead-code -Zsanitizer=address -Cllvm-args=-sanitizer-coverage-stack-depth -Cdebug-assertions -C codegen-units=1 --target x86_64-unknown-linux-gnu --crate-type bin --crate-type rlib --crate-type dylib --crate-type cdylib --crate-type staticlib --crate-type proc-macro --print=sysroot --print=cfg` (exit code: 1)
--- stderr
error: the option `Z` is only accepted on the nightly compiler

Error: failed to build fuzz script: "cargo" "build" "--manifest-path" "/build/source/target/x86_64-unknown-linux-gnu/tests/t15/fuzz/Cargo.toml" "--target" "x86_64-unknown-linux-gnu" "--release" "--bin" "run_one"

└── var.contains("Running 1 inputs 1 time(s) each.")

command=`"/build/source/target/x86_64-unknown-linux-gnu/release/cargo-fuzz" "run" "run_one" "fuzz/corpus/run_one/pass"`
code=1
stdout=``````
stderr=```error: failed to run `rustc` to learn about target-specific information

Caused by:
  process didn't exit successfully: `rustc - --crate-name ___ --print=file-names --cfg fuzzing -Cpasses=sancov -Cllvm-args=-sanitizer-coverage-level=4 -Cllvm-args=-sanitizer-coverage-trace-compares -Cllvm-args=-sanitizer-coverage-inline-8bit-counters -Cllvm-args=-sanitizer-coverage-pc-table -Clink-dead-code -Zsanitizer=address -Cllvm-args=-sanitizer-coverage-stack-depth -Cdebug-assertions -C codegen-units=1 --target x86_64-unknown-linux-gnu --crate-type bin --crate-type rlib --crate-type dylib --crate-type cdylib --crate-type staticlib --crate-type proc-macro --print=sysroot --print=cfg` (exit code: 1)
--- stderr
error: the option `Z` is only accepted on the nightly compiler


Error: failed to build fuzz script: "cargo" "build" "--manifest-path" "/build/source/target/x86_64-unknown-linux-gnu/tests/t15/fuzz/Cargo.toml" "--target" "x86_64-unknown-linux-gnu" "--release" "--bin" "run_one"
```
', /build/cargo-fuzz-0.8.0-vendor.tar.gz/assert_cmd/src/assert.rs:445:17

---- run_no_crash stdout ----
 ============ /build/source/target/x86_64-unknown-linux-gnu/tests/t14 ===============
thread 'run_no_crash' panicked at 'Unexpected stderr, failed var.contains("Done 1000 runs")
└── var as str: error: failed to run `rustc` to learn about target-specific information

Caused by:
  process didn't exit successfully: `rustc - --crate-name ___ --print=file-names --cfg fuzzing -Cpasses=sancov -Cllvm-args=-sanitizer-coverage-level=4 -Cllvm-args=-sanitizer-coverage-trace-compares -Cllvm-args=-sanitizer-coverage-inline-8bit-counters -Cllvm-args=-sanitizer-coverage-pc-table -Clink-dead-code -Zsanitizer=address -Cllvm-args=-sanitizer-coverage-stack-depth -Cdebug-assertions -C codegen-units=1 --target x86_64-unknown-linux-gnu --crate-type bin --crate-type rlib --crate-type dylib --crate-type cdylib --crate-type staticlib --crate-type proc-macro --print=sysroot --print=cfg` (exit code: 1)
--- stderr
error: the option `Z` is only accepted on the nightly compiler

Error: failed to build fuzz script: "cargo" "build" "--manifest-path" "/build/source/target/x86_64-unknown-linux-gnu/tests/t14/fuzz/Cargo.toml" "--target" "x86_64-unknown-linux-gnu" "--release" "--bin" "no_crash"

command=`"/build/source/target/x86_64-unknown-linux-gnu/release/cargo-fuzz" "run" "no_crash" "--" "-runs=1000"`
code=1
stdout=``````
stderr=```error: failed to run `rustc` to learn about target-specific information

Caused by:
  process didn't exit successfully: `rustc - --crate-name ___ --print=file-names --cfg fuzzing -Cpasses=sancov -Cllvm-args=-sanitizer-coverage-level=4 -Cllvm-args=-sanitizer-coverage-trace-compares -Cllvm-args=-sanitizer-coverage-inline-8bit-counters -Cllvm-args=-sanitizer-coverage-pc-table -Clink-dead-code -Zsanitizer=address -Cllvm-args=-sanitizer-coverage-stack-depth -Cdebug-assertions -C codegen-units=1 --target x86_64-unknown-linux-gnu --crate-type bin --crate-type rlib --crate-type dylib --crate-type cdylib --crate-type staticlib --crate-type proc-macro --print=sysroot --print=cfg` (exit code: 1)
--- stderr
error: the option `Z` is only accepted on the nightly compiler


Error: failed to build fuzz script: "cargo" "build" "--manifest-path" "/build/source/target/x86_64-unknown-linux-gnu/tests/t14/fuzz/Cargo.toml" "--target" "x86_64-unknown-linux-gnu" "--release" "--bin" "no_crash"
```
', /build/cargo-fuzz-0.8.0-vendor.tar.gz/assert_cmd/src/assert.rs:445:17

---- run_with_msan_no_crash stdout ----
 ============ /build/source/target/x86_64-unknown-linux-gnu/tests/t17 ===============
thread 'run_with_msan_no_crash' panicked at 'Unexpected stderr, failed var.contains("Done 1000 runs")
└── var as str: error: failed to run `rustc` to learn about target-specific information

Caused by:
  process didn't exit successfully: `rustc - --crate-name ___ --print=file-names --cfg fuzzing -Cpasses=sancov -Cllvm-args=-sanitizer-coverage-level=4 -Cllvm-args=-sanitizer-coverage-trace-compares -Cllvm-args=-sanitizer-coverage-inline-8bit-counters -Cllvm-args=-sanitizer-coverage-pc-table -Clink-dead-code -Zsanitizer=memory -Zsanitizer-memory-track-origins -Cllvm-args=-sanitizer-coverage-stack-depth -Cdebug-assertions -C codegen-units=1 --target x86_64-unknown-linux-gnu --crate-type bin --crate-type rlib --crate-type dylib --crate-type cdylib --crate-type staticlib --crate-type proc-macro --print=sysroot --print=cfg` (exit code: 1)
--- stderr
error: the option `Z` is only accepted on the nightly compiler

Error: failed to build fuzz script: "cargo" "build" "--manifest-path" "/build/source/target/x86_64-unknown-linux-gnu/tests/t17/fuzz/Cargo.toml" "--target" "x86_64-unknown-linux-gnu" "--release" "-Z" "build-std" "--bin" "msan_no_crash"

command=`"/build/source/target/x86_64-unknown-linux-gnu/release/cargo-fuzz" "run" "--sanitizer=memory" "msan_no_crash" "--" "-runs=1000"`
code=1
stdout=``````
stderr=```error: failed to run `rustc` to learn about target-specific information

Caused by:
  process didn't exit successfully: `rustc - --crate-name ___ --print=file-names --cfg fuzzing -Cpasses=sancov -Cllvm-args=-sanitizer-coverage-level=4 -Cllvm-args=-sanitizer-coverage-trace-compares -Cllvm-args=-sanitizer-coverage-inline-8bit-counters -Cllvm-args=-sanitizer-coverage-pc-table -Clink-dead-code -Zsanitizer=memory -Zsanitizer-memory-track-origins -Cllvm-args=-sanitizer-coverage-stack-depth -Cdebug-assertions -C codegen-units=1 --target x86_64-unknown-linux-gnu --crate-type bin --crate-type rlib --crate-type dylib --crate-type cdylib --crate-type staticlib --crate-type proc-macro --print=sysroot --print=cfg` (exit code: 1)
--- stderr
error: the option `Z` is only accepted on the nightly compiler


Error: failed to build fuzz script: "cargo" "build" "--manifest-path" "/build/source/target/x86_64-unknown-linux-gnu/tests/t17/fuzz/Cargo.toml" "--target" "x86_64-unknown-linux-gnu" "--release" "-Z" "build-std" "--bin" "msan_no_crash"
```
', /build/cargo-fuzz-0.8.0-vendor.tar.gz/assert_cmd/src/assert.rs:445:17

---- run_with_crash stdout ----
 ============ /build/source/target/x86_64-unknown-linux-gnu/tests/t16 ===============
thread 'run_with_crash' panicked at 'Unexpected stderr, failed ((((((var.contains("panicked at \'I\'m afraid of number 7\'") && var.contains("ERROR: libFuzzer: deadly signal")) && var.contains("run_with_crash::fail_fuzzing")) && var.contains("────────────────────────────────────────────────────────────────────────────────\n\nFailing input:\n\n\tfuzz/artifacts/yes_crash/crash-")) && var.contains("Output of `std::fmt::Debug`:")) && var.contains("Reproduce with:\n\n\tcargo fuzz run yes_crash fuzz/artifacts/yes_crash/crash-")) && var.contains("Minimize test case with:\n\n\tcargo fuzz tmin yes_crash fuzz/artifacts/yes_crash/crash-"))
├── var as str: error: failed to run `rustc` to learn about target-specific information

Caused by:
  process didn't exit successfully: `rustc - --crate-name ___ --print=file-names --cfg fuzzing -Cpasses=sancov -Cllvm-args=-sanitizer-coverage-level=4 -Cllvm-args=-sanitizer-coverage-trace-compares -Cllvm-args=-sanitizer-coverage-inline-8bit-counters -Cllvm-args=-sanitizer-coverage-pc-table -Clink-dead-code -Zsanitizer=address -Cllvm-args=-sanitizer-coverage-stack-depth -Cdebug-assertions -C codegen-units=1 --target x86_64-unknown-linux-gnu --crate-type bin --crate-type rlib --crate-type dylib --crate-type cdylib --crate-type staticlib --crate-type proc-macro --print=sysroot --print=cfg` (exit code: 1)
--- stderr
error: the option `Z` is only accepted on the nightly compiler

Error: failed to build fuzz script: "cargo" "build" "--manifest-path" "/build/source/target/x86_64-unknown-linux-gnu/tests/t16/fuzz/Cargo.toml" "--target" "x86_64-unknown-linux-gnu" "--release" "--bin" "yes_crash"

└── (((((var.contains("panicked at \'I\'m afraid of number 7\'") && var.contains("ERROR: libFuzzer: deadly signal")) && var.contains("run_with_crash::fail_fuzzing")) && var.contains("────────────────────────────────────────────────────────────────────────────────\n\nFailing input:\n\n\tfuzz/artifacts/yes_crash/crash-")) && var.contains("Output of `std::fmt::Debug`:")) && var.contains("Reproduce with:\n\n\tcargo fuzz run yes_crash fuzz/artifacts/yes_crash/crash-"))
    └── ((((var.contains("panicked at \'I\'m afraid of number 7\'") && var.contains("ERROR: libFuzzer: deadly signal")) && var.contains("run_with_crash::fail_fuzzing")) && var.contains("────────────────────────────────────────────────────────────────────────────────\n\nFailing input:\n\n\tfuzz/artifacts/yes_crash/crash-")) && var.contains("Output of `std::fmt::Debug`:"))
        └── (((var.contains("panicked at \'I\'m afraid of number 7\'") && var.contains("ERROR: libFuzzer: deadly signal")) && var.contains("run_with_crash::fail_fuzzing")) && var.contains("────────────────────────────────────────────────────────────────────────────────\n\nFailing input:\n\n\tfuzz/artifacts/yes_crash/crash-"))
            └── ((var.contains("panicked at \'I\'m afraid of number 7\'") && var.contains("ERROR: libFuzzer: deadly signal")) && var.contains("run_with_crash::fail_fuzzing"))
                └── (var.contains("panicked at \'I\'m afraid of number 7\'") && var.contains("ERROR: libFuzzer: deadly signal"))
                    └── var.contains("panicked at \'I\'m afraid of number 7\'")

command=`"/build/source/target/x86_64-unknown-linux-gnu/release/cargo-fuzz" "run" "yes_crash" "--" "-runs=1000"`
code=1
stdout=``````
stderr=```error: failed to run `rustc` to learn about target-specific information

Caused by:
  process didn't exit successfully: `rustc - --crate-name ___ --print=file-names --cfg fuzzing -Cpasses=sancov -Cllvm-args=-sanitizer-coverage-level=4 -Cllvm-args=-sanitizer-coverage-trace-compares -Cllvm-args=-sanitizer-coverage-inline-8bit-counters -Cllvm-args=-sanitizer-coverage-pc-table -Clink-dead-code -Zsanitizer=address -Cllvm-args=-sanitizer-coverage-stack-depth -Cdebug-assertions -C codegen-units=1 --target x86_64-unknown-linux-gnu --crate-type bin --crate-type rlib --crate-type dylib --crate-type cdylib --crate-type staticlib --crate-type proc-macro --print=sysroot --print=cfg` (exit code: 1)
--- stderr
error: the option `Z` is only accepted on the nightly compiler


Error: failed to build fuzz script: "cargo" "build" "--manifest-path" "/build/source/target/x86_64-unknown-linux-gnu/tests/t16/fuzz/Cargo.toml" "--target" "x86_64-unknown-linux-gnu" "--release" "--bin" "yes_crash"
```
', /build/cargo-fuzz-0.8.0-vendor.tar.gz/assert_cmd/src/assert.rs:445:17

---- run_with_msan_with_crash stdout ----
 ============ /build/source/target/x86_64-unknown-linux-gnu/tests/t18 ===============
thread 'run_with_msan_with_crash' panicked at 'Unexpected stderr, failed var.contains("MemorySanitizer: use-of-uninitialized-value")
└── var as str: error: failed to run `rustc` to learn about target-specific information

Caused by:
  process didn't exit successfully: `rustc - --crate-name ___ --print=file-names --cfg fuzzing -Cpasses=sancov -Cllvm-args=-sanitizer-coverage-level=4 -Cllvm-args=-sanitizer-coverage-trace-compares -Cllvm-args=-sanitizer-coverage-inline-8bit-counters -Cllvm-args=-sanitizer-coverage-pc-table -Clink-dead-code -Zsanitizer=memory -Zsanitizer-memory-track-origins -Cllvm-args=-sanitizer-coverage-stack-depth -Cdebug-assertions -C codegen-units=1 --target x86_64-unknown-linux-gnu --crate-type bin --crate-type rlib --crate-type dylib --crate-type cdylib --crate-type staticlib --crate-type proc-macro --print=sysroot --print=cfg` (exit code: 1)
--- stderr
error: the option `Z` is only accepted on the nightly compiler

Error: failed to build fuzz script: "cargo" "build" "--manifest-path" "/build/source/target/x86_64-unknown-linux-gnu/tests/t18/fuzz/Cargo.toml" "--target" "x86_64-unknown-linux-gnu" "--release" "-Z" "build-std" "--bin" "msan_with_crash"

command=`"/build/source/target/x86_64-unknown-linux-gnu/release/cargo-fuzz" "run" "--sanitizer=memory" "msan_with_crash" "--" "-runs=1000"`
code=1
stdout=``````
stderr=```error: failed to run `rustc` to learn about target-specific information

Caused by:
  process didn't exit successfully: `rustc - --crate-name ___ --print=file-names --cfg fuzzing -Cpasses=sancov -Cllvm-args=-sanitizer-coverage-level=4 -Cllvm-args=-sanitizer-coverage-trace-compares -Cllvm-args=-sanitizer-coverage-inline-8bit-counters -Cllvm-args=-sanitizer-coverage-pc-table -Clink-dead-code -Zsanitizer=memory -Zsanitizer-memory-track-origins -Cllvm-args=-sanitizer-coverage-stack-depth -Cdebug-assertions -C codegen-units=1 --target x86_64-unknown-linux-gnu --crate-type bin --crate-type rlib --crate-type dylib --crate-type cdylib --crate-type staticlib --crate-type proc-macro --print=sysroot --print=cfg` (exit code: 1)
--- stderr
error: the option `Z` is only accepted on the nightly compiler


Error: failed to build fuzz script: "cargo" "build" "--manifest-path" "/build/source/target/x86_64-unknown-linux-gnu/tests/t18/fuzz/Cargo.toml" "--target" "x86_64-unknown-linux-gnu" "--release" "-Z" "build-std" "--bin" "msan_with_crash"
```
', /build/cargo-fuzz-0.8.0-vendor.tar.gz/assert_cmd/src/assert.rs:445:17

---- run_without_sanitizer_with_crash stdout ----
 ============ /build/source/target/x86_64-unknown-linux-gnu/tests/t19 ===============
thread 'run_without_sanitizer_with_crash' panicked at 'Unexpected stderr, failed ((((((var.contains("panicked at \'I\'m afraid of number 7\'") && var.contains("ERROR: libFuzzer: deadly signal")) && var.contains("run_without_sanitizer_with_crash::fail_fuzzing")) && var.contains("────────────────────────────────────────────────────────────────────────────────\n\nFailing input:\n\n\tfuzz/artifacts/yes_crash/crash-")) && var.contains("Output of `std::fmt::Debug`:")) && var.contains("Reproduce with:\n\n\tcargo fuzz run yes_crash fuzz/artifacts/yes_crash/crash-")) && var.contains("Minimize test case with:\n\n\tcargo fuzz tmin yes_crash fuzz/artifacts/yes_crash/crash-"))
├── var as str: error: failed to run `rustc` to learn about target-specific information

Caused by:
  process didn't exit successfully: `rustc - --crate-name ___ --print=file-names --cfg fuzzing -Cpasses=sancov -Cllvm-args=-sanitizer-coverage-level=4 -Cllvm-args=-sanitizer-coverage-trace-compares -Cllvm-args=-sanitizer-coverage-inline-8bit-counters -Cllvm-args=-sanitizer-coverage-pc-table -Clink-dead-code -Zsanitizer=address -Cllvm-args=-sanitizer-coverage-stack-depth -Cdebug-assertions -C codegen-units=1 --target x86_64-unknown-linux-gnu --crate-type bin --crate-type rlib --crate-type dylib --crate-type cdylib --crate-type staticlib --crate-type proc-macro --print=sysroot --print=cfg` (exit code: 1)
--- stderr
error: the option `Z` is only accepted on the nightly compiler

Error: failed to build fuzz script: "cargo" "build" "--manifest-path" "/build/source/target/x86_64-unknown-linux-gnu/tests/t19/fuzz/Cargo.toml" "--target" "x86_64-unknown-linux-gnu" "--release" "--bin" "yes_crash"

└── (((((var.contains("panicked at \'I\'m afraid of number 7\'") && var.contains("ERROR: libFuzzer: deadly signal")) && var.contains("run_without_sanitizer_with_crash::fail_fuzzing")) && var.contains("────────────────────────────────────────────────────────────────────────────────\n\nFailing input:\n\n\tfuzz/artifacts/yes_crash/crash-")) && var.contains("Output of `std::fmt::Debug`:")) && var.contains("Reproduce with:\n\n\tcargo fuzz run yes_crash fuzz/artifacts/yes_crash/crash-"))
    └── ((((var.contains("panicked at \'I\'m afraid of number 7\'") && var.contains("ERROR: libFuzzer: deadly signal")) && var.contains("run_without_sanitizer_with_crash::fail_fuzzing")) && var.contains("────────────────────────────────────────────────────────────────────────────────\n\nFailing input:\n\n\tfuzz/artifacts/yes_crash/crash-")) && var.contains("Output of `std::fmt::Debug`:"))
        └── (((var.contains("panicked at \'I\'m afraid of number 7\'") && var.contains("ERROR: libFuzzer: deadly signal")) && var.contains("run_without_sanitizer_with_crash::fail_fuzzing")) && var.contains("────────────────────────────────────────────────────────────────────────────────\n\nFailing input:\n\n\tfuzz/artifacts/yes_crash/crash-"))
            └── ((var.contains("panicked at \'I\'m afraid of number 7\'") && var.contains("ERROR: libFuzzer: deadly signal")) && var.contains("run_without_sanitizer_with_crash::fail_fuzzing"))
                └── (var.contains("panicked at \'I\'m afraid of number 7\'") && var.contains("ERROR: libFuzzer: deadly signal"))
                    └── var.contains("panicked at \'I\'m afraid of number 7\'")

command=`"/build/source/target/x86_64-unknown-linux-gnu/release/cargo-fuzz" "run" "yes_crash" "--" "-runs=1000" "-sanitizer=none"`
code=1
stdout=``````
stderr=```error: failed to run `rustc` to learn about target-specific information

Caused by:
  process didn't exit successfully: `rustc - --crate-name ___ --print=file-names --cfg fuzzing -Cpasses=sancov -Cllvm-args=-sanitizer-coverage-level=4 -Cllvm-args=-sanitizer-coverage-trace-compares -Cllvm-args=-sanitizer-coverage-inline-8bit-counters -Cllvm-args=-sanitizer-coverage-pc-table -Clink-dead-code -Zsanitizer=address -Cllvm-args=-sanitizer-coverage-stack-depth -Cdebug-assertions -C codegen-units=1 --target x86_64-unknown-linux-gnu --crate-type bin --crate-type rlib --crate-type dylib --crate-type cdylib --crate-type staticlib --crate-type proc-macro --print=sysroot --print=cfg` (exit code: 1)
--- stderr
error: the option `Z` is only accepted on the nightly compiler


Error: failed to build fuzz script: "cargo" "build" "--manifest-path" "/build/source/target/x86_64-unknown-linux-gnu/tests/t19/fuzz/Cargo.toml" "--target" "x86_64-unknown-linux-gnu" "--release" "--bin" "yes_crash"
```
', /build/cargo-fuzz-0.8.0-vendor.tar.gz/assert_cmd/src/assert.rs:445:17

---- tmin stdout ----
 ============ /build/source/target/x86_64-unknown-linux-gnu/tests/t20 ===============
thread 'tmin' panicked at 'Unexpected stderr, failed (((var.contains("CRASH_MIN: minimizing crash input: ") && var.contains("(1 bytes) caused a crash")) && var.contains("────────────────────────────────────────────────────────────────────────────────\n\nMinimized artifact:\n\n\tfuzz/artifacts/i_hate_zed/minimized-from-")) && var.contains("Reproduce with:\n\n\tcargo fuzz run i_hate_zed fuzz/artifacts/i_hate_zed/minimized-from-"))
├── var as str: error: failed to run `rustc` to learn about target-specific information

Caused by:
  process didn't exit successfully: `rustc - --crate-name ___ --print=file-names --cfg fuzzing -Cpasses=sancov -Cllvm-args=-sanitizer-coverage-level=4 -Cllvm-args=-sanitizer-coverage-trace-compares -Cllvm-args=-sanitizer-coverage-inline-8bit-counters -Cllvm-args=-sanitizer-coverage-pc-table -Clink-dead-code -Zsanitizer=address -Cllvm-args=-sanitizer-coverage-stack-depth -Cdebug-assertions -C codegen-units=1 --target x86_64-unknown-linux-gnu --crate-type bin --crate-type rlib --crate-type dylib --crate-type cdylib --crate-type staticlib --crate-type proc-macro --print=sysroot --print=cfg` (exit code: 1)
--- stderr
error: the option `Z` is only accepted on the nightly compiler

Error: failed to build fuzz script: "cargo" "build" "--manifest-path" "/build/source/target/x86_64-unknown-linux-gnu/tests/t20/fuzz/Cargo.toml" "--target" "x86_64-unknown-linux-gnu" "--release" "--bin" "i_hate_zed"

└── ((var.contains("CRASH_MIN: minimizing crash input: ") && var.contains("(1 bytes) caused a crash")) && var.contains("────────────────────────────────────────────────────────────────────────────────\n\nMinimized artifact:\n\n\tfuzz/artifacts/i_hate_zed/minimized-from-"))
    └── (var.contains("CRASH_MIN: minimizing crash input: ") && var.contains("(1 bytes) caused a crash"))
        └── var.contains("CRASH_MIN: minimizing crash input: ")

command=`"/build/source/target/x86_64-unknown-linux-gnu/release/cargo-fuzz" "tmin" "i_hate_zed" "/build/source/target/x86_64-unknown-linux-gnu/tests/t20/fuzz/corpus/i_hate_zed/test-case"`
code=1
stdout=``````
stderr=```error: failed to run `rustc` to learn about target-specific information

Caused by:
  process didn't exit successfully: `rustc - --crate-name ___ --print=file-names --cfg fuzzing -Cpasses=sancov -Cllvm-args=-sanitizer-coverage-level=4 -Cllvm-args=-sanitizer-coverage-trace-compares -Cllvm-args=-sanitizer-coverage-inline-8bit-counters -Cllvm-args=-sanitizer-coverage-pc-table -Clink-dead-code -Zsanitizer=address -Cllvm-args=-sanitizer-coverage-stack-depth -Cdebug-assertions -C codegen-units=1 --target x86_64-unknown-linux-gnu --crate-type bin --crate-type rlib --crate-type dylib --crate-type cdylib --crate-type staticlib --crate-type proc-macro --print=sysroot --print=cfg` (exit code: 1)
--- stderr
error: the option `Z` is only accepted on the nightly compiler


Error: failed to build fuzz script: "cargo" "build" "--manifest-path" "/build/source/target/x86_64-unknown-linux-gnu/tests/t20/fuzz/Cargo.toml" "--target" "x86_64-unknown-linux-gnu" "--release" "--bin" "i_hate_zed"
```
', /build/cargo-fuzz-0.8.0-vendor.tar.gz/assert_cmd/src/assert.rs:445:17

failures:
    add
    build_all
    build_dev
    build_one
    cmin
    debug_fmt
    init
    init_with_target
    run_a_few_inputs
    run_alt_corpus
    run_no_crash
    run_one_input
    run_with_crash
    run_with_msan_no_crash
    run_with_msan_with_crash
    run_without_sanitizer_with_crash
    tmin

test result: FAILED. 5 passed; 17 failed; 0 ignored; 0 measured; 0 filtered out

error: test failed, to rerun pass '--test tests'
builder for '/nix/store/qrkzwq9irkz9kg324gz236siq60pp76r-cargo-fuzz-0.8.0.drv' failed with exit code 101
`</pre>

**Notify maintainers**
@Ekleog

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.49-hardened, NixOS, 20.09pre236721.840c782d507 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixos-20.09pre236721.840c782d507"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: [cargo-fuzz]
# a list of nixos modules affected by the problem
module: []
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/94690
