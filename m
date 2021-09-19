From: "gpanders" <gpanders@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wasmer fails to install on aarch64-darwin
Date: Sun, 19 Sep 2021 15:33:34 +0000
Message-ID: <138538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138538
X-GitHub-Login: gpanders
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
wasmer fails to install on aarch64-darwin

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-env -iA nixpkgs.wasmer` or `nix-shell -p wasmer`

### Expected behavior

Wasmer installs.

### Additional context

Log:
```
these derivations will be built:
  /nix/store/b47g9c2bn4vca5l6w6n8k6p3hc5y4vj7-wasmer-2.0.0.drv
building '/nix/store/b47g9c2bn4vca5l6w6n8k6p3hc5y4vj7-wasmer-2.0.0.drv'...
unpacking sources
unpacking source archive /nix/store/ccpq12264dncqr1z7bif4qyk33gscx86-source
source root is source
Executing cargoSetupPostUnpackHook
unpacking source archive /nix/store/jrpim419qcgpv7gp9gvnn9nnqrgp7bns-wasmer-2.0.0-vendor.tar.gz
Finished cargoSetupPostUnpackHook
patching sources
Executing cargoSetupPostPatchHook
Validating consistency between /private/tmp/nix-build-wasmer-2.0.0.drv-0/source//Cargo.lock and /private/tmp/nix-build-wasmer-2.0.0.drv-0/wasmer-2.0.0-vendor.tar.gz/Cargo.lock
Finished cargoSetupPostPatchHook
updateAutotoolsGnuConfigScriptsPhase
configuring
building
Executing cargoBuildHook
++ env CC_aarch64-apple-darwin=/nix/store/jgaarpq3rdfk7gbm0gm3xlh8hhbw15ay-clang-wrapper-11.1.0/bin/cc CXX_aarch64-apple-darwin=/nix/store/jgaarpq3rdfk7gbm0gm3xlh8hhbw15ay-clang-wrapper-11.1.0/bin/c++ CC_aarch64-apple-darwin=/nix/store/jgaarpq3rdfk7gbm0gm3xlh8hhbw15ay-clang-wrapper-11.1.0/bin/cc CXX_aarch64-apple-darwin=/nix/store/jgaarpq3rdfk7gbm0gm3xlh8hhbw15ay-clang-wrapper-11.1.0/bin/c++ cargo build -j 8 --target aarch64-apple-darwin --frozen --release --features cranelift,jit --manifest-path lib/cli/Cargo.toml --bin wasmer
   Compiling proc-macro2 v1.0.27
   Compiling unicode-xid v0.2.2
   Compiling syn v1.0.72
   Compiling autocfg v1.0.1
   Compiling libc v0.2.95
   Compiling cfg-if v1.0.0
   Compiling serde_derive v1.0.126
   Compiling serde v1.0.126
   Compiling hashbrown v0.9.1
   Compiling cc v1.0.68
   Compiling lazy_static v1.4.0
   Compiling version_check v0.9.3
   Compiling fallible-iterator v0.2.0
   Compiling bitflags v1.2.1
   Compiling rustversion v1.0.5
   Compiling stable_deref_trait v1.2.0
   Compiling rkyv v0.6.6
   Compiling memchr v2.4.0
   Compiling crc32fast v1.2.1
   Compiling fnv v1.0.7
   Compiling ident_case v1.0.1
   Compiling strsim v0.10.0
   Compiling target-lexicon v0.12.0
   Compiling seahash v4.1.0
   Compiling adler v1.0.2
   Compiling smallvec v1.6.1
   Compiling rustc-demangle v0.1.19
   Compiling more-asserts v0.2.1
   Compiling log v0.4.14
   Compiling wasmparser v0.78.2
   Compiling leb128 v0.2.4
   Compiling crossbeam-utils v0.8.5
   Compiling typenum v1.13.0
   Compiling crossbeam-epoch v0.9.5
   Compiling cranelift-entity v0.74.0
   Compiling ppv-lite86 v0.2.10
   Compiling pin-project-lite v0.2.6
   Compiling cranelift-codegen-shared v0.74.0
   Compiling inventory v0.1.10
   Compiling scopeguard v1.1.0
   Compiling erased-serde v0.3.15
   Compiling rayon-core v1.9.1
   Compiling cfg-if v0.1.10
   Compiling rustc-hash v1.1.0
   Compiling either v1.6.1
   Compiling byteorder v1.4.3
   Compiling remove_dir_all v0.5.3
   Compiling subtle v2.4.0
   Compiling anyhow v1.0.40
   Compiling unicode-width v0.1.8
   Compiling unicode-segmentation v1.7.1
   Compiling constant_time_eq v0.1.5
   Compiling ansi_term v0.11.0
   Compiling strsim v0.8.0
   Compiling vec_map v0.8.2
   Compiling arrayref v0.3.6
   Compiling wasmer-compiler-cranelift v2.0.0 (/private/tmp/nix-build-wasmer-2.0.0.drv-0/source/lib/compiler-cranelift)
   Compiling arrayvec v0.5.2
   Compiling hex v0.4.3
   Compiling wasmer-cli v2.0.0 (/private/tmp/nix-build-wasmer-2.0.0.drv-0/source/lib/cli)
   Compiling distance v0.4.0
   Compiling bytesize v1.0.1
   Compiling libloading v0.7.0
   Compiling indexmap v1.6.2
   Compiling memoffset v0.6.4
   Compiling miniz_oxide v0.4.4
   Compiling rayon v1.5.1
   Compiling tracing-core v0.1.18
   Compiling proc-macro-error-attr v1.0.4
   Compiling proc-macro-error v1.0.4
   Compiling generic-array v0.14.4
   Compiling wast v35.0.2
   Compiling backtrace v0.3.60
   Compiling wasmer-vm v2.0.0 (/private/tmp/nix-build-wasmer-2.0.0.drv-0/source/lib/vm)
   Compiling blake3 v0.3.8
   Compiling cranelift-codegen-meta v0.74.0
   Compiling cranelift-bforest v0.74.0
   Compiling textwrap v0.11.0
   Compiling heck v0.3.3
   Compiling quote v1.0.9
   Compiling mach v0.3.2
   Compiling memmap2 v0.2.3
   Compiling getrandom v0.2.3
   Compiling time v0.1.43
   Compiling num_cpus v1.13.0
   Compiling atty v0.2.14
   Compiling which v4.1.0
   Compiling regalloc v0.0.31
   Compiling crossbeam-channel v0.5.1
   Compiling wat v1.0.37
   Compiling rand_core v0.6.2
   Compiling region v2.2.0
   Compiling clap v2.33.3
   Compiling colored v2.0.0
   Compiling crossbeam-deque v0.8.0
   Compiling crypto-mac v0.8.0
   Compiling digest v0.9.0
   Compiling rand_chacha v0.3.0
   Compiling rand v0.8.3
   Compiling cranelift-codegen v0.74.0
   Compiling tempfile v3.2.0
   Compiling darling_core v0.12.4
   Compiling ptr_meta_derive v0.1.2
   Compiling rkyv_derive v0.6.3
   Compiling thiserror-impl v1.0.25
   Compiling loupe-derive v0.1.2
   Compiling tracing-attributes v0.1.15
   Compiling wasmer-derive v2.0.0 (/private/tmp/nix-build-wasmer-2.0.0.drv-0/source/lib/derive)
   Compiling ghost v0.1.2
   Compiling ctor v0.1.20
   Compiling inventory-impl v0.1.10
   Compiling typetag-impl v0.1.7
   Compiling structopt-derive v0.4.14
   Compiling darling_macro v0.12.4
   Compiling ptr_meta v0.1.3
   Compiling thiserror v1.0.25
   Compiling tracing v0.1.26
   Compiling darling v0.12.4
   Compiling structopt v0.3.21
   Compiling enumset_derive v0.5.4
   Compiling enumset v1.0.6
   Compiling serde_bytes v0.11.5
   Compiling bincode v1.3.3
   Compiling generational-arena v0.2.8
   Compiling gimli v0.24.0
   Compiling loupe v0.1.2
   Compiling object v0.25.2
   Compiling typetag v0.1.7
   Compiling wasmer-types v2.0.0 (/private/tmp/nix-build-wasmer-2.0.0.drv-0/source/lib/types)
   Compiling addr2line v0.15.2
   Compiling wasmer-wasi-types v2.0.0 (/private/tmp/nix-build-wasmer-2.0.0.drv-0/source/lib/wasi-types)
   Compiling wasmer-compiler v2.0.0 (/private/tmp/nix-build-wasmer-2.0.0.drv-0/source/lib/compiler)
   Compiling wasmer-engine v2.0.0 (/private/tmp/nix-build-wasmer-2.0.0.drv-0/source/lib/engine)
   Compiling wasmer-object v2.0.0 (/private/tmp/nix-build-wasmer-2.0.0.drv-0/source/lib/object)
   Compiling wasmer v2.0.0 (/private/tmp/nix-build-wasmer-2.0.0.drv-0/source/lib/api)
   Compiling wasmer-engine-universal v2.0.0 (/private/tmp/nix-build-wasmer-2.0.0.drv-0/source/lib/engine-universal)
   Compiling wasmer-engine-staticlib v2.0.0 (/private/tmp/nix-build-wasmer-2.0.0.drv-0/source/lib/engine-staticlib)
   Compiling wasmer-engine-dylib v2.0.0 (/private/tmp/nix-build-wasmer-2.0.0.drv-0/source/lib/engine-dylib)
   Compiling cranelift-frontend v0.74.0
   Compiling wasmer-wasi v2.0.0 (/private/tmp/nix-build-wasmer-2.0.0.drv-0/source/lib/wasi)
   Compiling wasmer-cache v2.0.0 (/private/tmp/nix-build-wasmer-2.0.0.drv-0/source/lib/cache)
   Compiling wasmer-emscripten v2.0.0 (/private/tmp/nix-build-wasmer-2.0.0.drv-0/source/lib/emscripten)
   Compiling wasmer-wast v2.0.0 (/private/tmp/nix-build-wasmer-2.0.0.drv-0/source/tests/lib/wast)
    Finished release [optimized] target(s) in 1m 09s
Executing cargoInstallPostBuildHook
Finished cargoInstallPostBuildHook
Finished cargoBuildHook
running tests
Executing cargoCheckHook
++ cargo test -j 8 --release --target aarch64-apple-darwin --frozen --features test-cranelift -- --test-threads=8
   Compiling ucd-trie v0.1.3
   Compiling ryu v1.0.5
   Compiling serde_json v1.0.64
   Compiling itoa v0.4.7
   Compiling glob v0.3.0
   Compiling plotters-backend v0.3.0
   Compiling regex-automata v0.1.10
   Compiling same-file v1.0.6
   Compiling regex-syntax v0.6.25
   Compiling compiler-test-derive v0.0.1 (/private/tmp/nix-build-wasmer-2.0.0.drv-0/source/tests/lib/compiler-test-derive)
   Compiling half v1.7.1
   Compiling oorandom v11.1.3
   Compiling num-traits v0.2.14
   Compiling instant v0.1.9
   Compiling target-lexicon v0.12.0
   Compiling itertools v0.9.0
   Compiling itertools v0.10.0
   Compiling anyhow v1.0.40
   Compiling lock_api v0.4.4
   Compiling walkdir v2.3.2
   Compiling pest v2.1.3
   Compiling plotters-svg v0.3.0
   Compiling build-deps v0.1.4
   Compiling parking_lot_core v0.8.3
   Compiling csv-core v0.1.10
   Compiling clap v2.33.3
   Compiling regex v1.5.4
   Compiling test-generator v0.1.0 (/private/tmp/nix-build-wasmer-2.0.0.drv-0/source/tests/lib/test-generator)
   Compiling semver-parser v0.10.2
   Compiling parking_lot v0.11.1
   Compiling serial_test_derive v0.5.1
   Compiling semver v0.11.0
   Compiling plotters v0.3.1
   Compiling bstr v0.2.16
   Compiling serde_cbor v0.11.1
   Compiling serial_test v0.5.1
   Compiling rustc_version v0.3.3
   Compiling tinytemplate v1.2.1
   Compiling csv v1.1.6
   Compiling cast v0.2.6
   Compiling wasmer-workspace v2.0.0 (/private/tmp/nix-build-wasmer-2.0.0.drv-0/source)
   Compiling criterion-plot v0.4.3
   Compiling wasmer-engine-dummy v2.0.0 (/private/tmp/nix-build-wasmer-2.0.0.drv-0/source/tests/lib/engine-dummy)
   Compiling criterion v0.3.4
   Compiling wasmer v2.0.0 (/private/tmp/nix-build-wasmer-2.0.0.drv-0/source/lib/api)
   Compiling wasmer-wasi v2.0.0 (/private/tmp/nix-build-wasmer-2.0.0.drv-0/source/lib/wasi)
   Compiling wasmer-cache v2.0.0 (/private/tmp/nix-build-wasmer-2.0.0.drv-0/source/lib/cache)
   Compiling wasmer-middlewares v2.0.0 (/private/tmp/nix-build-wasmer-2.0.0.drv-0/source/lib/middlewares)
   Compiling wasmer-emscripten v2.0.0 (/private/tmp/nix-build-wasmer-2.0.0.drv-0/source/lib/emscripten)
   Compiling wasmer-wast v2.0.0 (/private/tmp/nix-build-wasmer-2.0.0.drv-0/source/tests/lib/wast)
    Finished release [optimized] target(s) in 42.11s
     Running tests/compilers/main.rs (target/aarch64-apple-darwin/release/deps/compilers-43862bfcb5a2fd56)

running 520 tests
test imports::dynamic_function::cranelift::dylib ... FAILED(B
test imports::dynamic_function_with_env::cranelift::dylib ... FAILED(B
test imports::instance_local_memory_lifetime::cranelift::dylib ... FAILED(B
test imports::dynamic_function_with_env_wasmer_env_init_works::cranelift::dylib ... FAILED(B
test imports::multi_use_host_fn_manages_memory_correctly::cranelift::dylib ... FAILED(B
test imports::static_function_that_fails::cranelift::dylib ... FAILED(B
test imports::multi_use_host_fn_manages_memory_correctly::cranelift::universal ... ok(B
test imports::static_function_that_fails::cranelift::universal ... ok(B
test imports::dynamic_function_with_env_wasmer_env_init_works::cranelift::universal ... ok(B
test imports::static_function_with_env::cranelift::dylib ... FAILED(B
test imports::dynamic_function_with_env::cranelift::universal ... ok(B
test imports::instance_local_memory_lifetime::cranelift::universal ... ok(B
test imports::dynamic_function::cranelift::universal ... ok(B
test metering::complex_loop::cranelift::dylib ... FAILED(B
test imports::static_function_with_env::cranelift::universal ... ok(B
test imports::static_function::cranelift::dylib ... FAILED(B
test metering::loop_twice::cranelift::dylib ... FAILED(B
test metering::loop_once::cranelift::dylib ... FAILED(B
test metering::metering_fail::cranelift::dylib ... FAILED(B
test metering::metering_ok::cranelift::dylib ... FAILED(B
test metering::metering_ok::cranelift::universal ... ok(B
test middlewares::middleware_basic::cranelift::dylib ... FAILED(B
test metering::loop_once::cranelift::universal ... ok(B
test metering::metering_fail::cranelift::universal ... ok(B
test metering::loop_twice::cranelift::universal ... ok(B
test middlewares::middleware_chain_order_2::cranelift::dylib ... FAILED(B
test middlewares::middleware_chain_order_1::cranelift::dylib ... FAILED(B
test imports::static_function::cranelift::universal ... ok(B
test metering::complex_loop::cranelift::universal ... ok(B
test middlewares::middleware_chain_order_1::cranelift::universal ... ok(B
test middlewares::middleware_basic::cranelift::universal ... ok(B
test native_functions::dynamic_host_function_with_env::cranelift::dylib ... FAILED(B
test middlewares::middleware_multi_to_one::cranelift::universal ... ok(B
test middlewares::middleware_multi_to_one::cranelift::dylib ... FAILED(B
test middlewares::middleware_one_to_multi::cranelift::universal ... ok(B
test middlewares::middleware_one_to_multi::cranelift::dylib ... FAILED(B
test native_functions::dynamic_host_function_with_env::cranelift::universal ... ok(B
test middlewares::middleware_chain_order_2::cranelift::universal ... ok(B
test native_functions::dynamic_host_function_without_env::cranelift::universal ... ok(B
test native_functions::native_function_works_for_wasm::cranelift::dylib ... FAILED(B
test native_functions::dynamic_host_function_without_env::cranelift::dylib ... FAILED(B
test native_functions::native_function_works_for_wasm_function_manyparams::cranelift::dylib ... FAILED(B
test native_functions::native_function_works_for_wasm_function_manyparams_dynamic::cranelift::dylib ... FAILED(B
test native_functions::native_host_function_closure_panics::cranelift::universal - should panic ... ok(B
test native_functions::native_host_function_closure_panics::cranelift::dylib - should panic ... FAILED(B
test native_functions::native_with_env_host_function_closure_panics::cranelift::universal - should panic ... ok(B
test native_functions::native_with_env_host_function_closure_panics::cranelift::dylib - should panic ... FAILED(B
test native_functions::non_native_functions_and_closures_with_no_env_work::cranelift::dylib ... FAILED(B
test native_functions::static_host_function_with_env::cranelift::dylib ... FAILED(B
test native_functions::static_host_function_with_env::cranelift::universal ... ok(B
test native_functions::static_host_function_without_env::cranelift::universal ... ok(B
test native_functions::static_host_function_without_env::cranelift::dylib ... FAILED(B
test native_functions::native_function_works_for_wasm::cranelift::universal ... ok(B
test serialize::test_deserialize::cranelift::dylib ... FAILED(B
test serialize::test_serialize::cranelift::dylib ... FAILED(B
test traps::call_signature_mismatch::cranelift::dylib ... ignored(B
test traps::call_signature_mismatch::cranelift::universal ... ignored(B
test imports::static_function_with_results::cranelift::universal ... ok(B
test serialize::test_serialize::cranelift::universal ... ok(B
test native_functions::native_function_works_for_wasm_function_manyparams::cranelift::universal ... ok(B
test native_functions::native_function_works_for_wasm_function_manyparams_dynamic::cranelift::universal ... ok(B
test native_functions::non_native_functions_and_closures_with_no_env_work::cranelift::universal ... ok(B
test traps::mismatched_arguments::cranelift::dylib ... FAILED(B
test traps::present_after_module_drop::cranelift::dylib ... FAILED(B
test serialize::test_deserialize::cranelift::universal ... ok(B
test traps::rust_panic_import::cranelift::dylib ... FAILED(B
test imports::static_function_with_results::cranelift::dylib ... FAILED(B
test traps::start_trap_pretty::cranelift::dylib ... ignored(B
test traps::rust_panic_start_function::cranelift::dylib ... FAILED(B
test traps::mismatched_arguments::cranelift::universal ... ok(B
test traps::start_trap_pretty::cranelift::universal ... ignored(B
test traps::present_after_module_drop::cranelift::universal ... ok(B
test traps::test_trap_stack_overflow::cranelift::dylib ... ignored(B
test traps::test_trap_stack_overflow::cranelift::universal ... ignored(B
test traps::test_trap_trace::cranelift::dylib ... ignored(B
test traps::test_trap_trace::cranelift::universal ... ignored(B
test traps::test_trap_trace_cb::cranelift::dylib ... ignored(B
test traps::test_trap_trace_cb::cranelift::universal ... ignored(B
test traps::trap_display_multi_module::cranelift::dylib ... ignored(B
test traps::trap_display_multi_module::cranelift::universal ... ignored(B
test traps::trap_display_pretty::cranelift::dylib ... ignored(B
test traps::trap_display_pretty::cranelift::universal ... ignored(B
test wasi::wasitests::snapshot1::close_preopen_fd::cranelift::dylib ... ignored(B
test wasi::wasitests::snapshot1::close_preopen_fd::cranelift::universal ... ignored(B
test wasi::wasitests::snapshot1::create_dir::cranelift::dylib ... ignored(B
test wasi::wasitests::snapshot1::create_dir::cranelift::universal ... ignored(B
test wasi::wasitests::snapshot1::envvar::cranelift::dylib ... ignored(B
test wasi::wasitests::snapshot1::envvar::cranelift::universal ... ignored(B
test traps::test_trap_return::cranelift::dylib ... FAILED(B
test wasi::wasitests::snapshot1::fd_allocate::cranelift::dylib ... ignored(B
test wasi::wasitests::snapshot1::fd_allocate::cranelift::universal ... ignored(B
test traps::rust_panic_start_function::cranelift::universal ... ok(B
test wasi::wasitests::snapshot1::fd_close::cranelift::dylib ... ignored(B
test wasi::wasitests::snapshot1::fd_close::cranelift::universal ... ignored(B
test wasi::wasitests::snapshot1::fd_pread::cranelift::dylib ... ignored(B
test wasi::wasitests::snapshot1::fd_pread::cranelift::universal ... ignored(B
test wasi::wasitests::snapshot1::fd_read::cranelift::dylib ... ignored(B
test wasi::wasitests::snapshot1::fd_read::cranelift::universal ... ignored(B
test traps::trap_start_function_import::cranelift::dylib ... FAILED(B
test wasi::wasitests::snapshot1::fd_append::cranelift::dylib ... FAILED(B
test traps::test_trap_return::cranelift::universal ... ok(B
test wasi::wasitests::snapshot1::fd_sync::cranelift::dylib ... FAILED(B
test wasi::wasitests::snapshot1::file_metadata::cranelift::dylib ... FAILED(B
test traps::trap_start_function_import::cranelift::universal ... ok(B
test wasi::wasitests::snapshot1::fs_sandbox_test::cranelift::dylib ... FAILED(B
test traps::rust_panic_import::cranelift::universal ... ok(B
test wasi::wasitests::snapshot1::fseek::cranelift::dylib ... FAILED(B
test wasi::wasitests::snapshot1::hello::cranelift::dylib ... FAILED(B
test wasi::wasitests::snapshot1::isatty::cranelift::dylib ... FAILED(B
test wasi::wasitests::snapshot1::mapdir::cranelift::dylib ... FAILED(B
test wasi::wasitests::snapshot1::isatty::cranelift::universal ... ok(B
test wasi::wasitests::snapshot1::mapdir_with_leading_slash::cranelift::dylib ... FAILED(B
test wasi::wasitests::snapshot1::mapdir::cranelift::universal ... ok(B
test wasi::wasitests::snapshot1::path_link::cranelift::dylib ... FAILED(B
test wasi::wasitests::snapshot1::hello::cranelift::universal ... ok(B
test wasi::wasitests::snapshot1::file_metadata::cranelift::universal ... ok(B
test wasi::wasitests::snapshot1::path_rename::cranelift::dylib ... FAILED(B
test wasi::wasitests::snapshot1::path_symlink::cranelift::dylib ... FAILED(B
test wasi::wasitests::snapshot1::fd_append::cranelift::universal ... ok(B
test wasi::wasitests::snapshot1::pipe_reverse::cranelift::dylib ... FAILED(B
test wasi::wasitests::snapshot1::fs_sandbox_test::cranelift::universal ... ok(B
test wasi::wasitests::snapshot1::poll_oneoff::cranelift::dylib ... ignored(B
test wasi::wasitests::snapshot1::poll_oneoff::cranelift::universal ... ignored(B
test wasi::wasitests::snapshot1::quine::cranelift::dylib ... FAILED(B
test wasi::wasitests::snapshot1::fseek::cranelift::universal ... ok(B
test wasi::wasitests::snapshot1::readlink::cranelift::dylib ... ignored(B
test wasi::wasitests::snapshot1::readlink::cranelift::universal ... ignored(B
test wasi::wasitests::snapshot1::unix_open_special_files::cranelift::dylib ... FAILED(B
test wasi::wasitests::snapshot1::fd_sync::cranelift::universal ... ok(B
test wasi::wasitests::snapshot1::wasi_sees_virtual_root::cranelift::dylib ... FAILED(B
test wasi::wasitests::snapshot1::unix_open_special_files::cranelift::universal ... ok(B
test wasi::wasitests::snapshot1::writing::cranelift::dylib ... ignored(B
test wasi::wasitests::snapshot1::writing::cranelift::universal ... ignored(B
test wasi::wasitests::snapshot1::wasi_sees_virtual_root::cranelift::universal ... ok(B
test wasi::wasitests::unstable::close_preopen_fd::cranelift::dylib ... FAILED(B
test wasi::wasitests::unstable::create_dir::cranelift::dylib ... ignored(B
test wasi::wasitests::unstable::create_dir::cranelift::universal ... ignored(B
test wasi::wasitests::unstable::envvar::cranelift::dylib ... FAILED(B
test wasi::wasitests::snapshot1::mapdir_with_leading_slash::cranelift::universal ... ok(B
test wasi::wasitests::unstable::fd_allocate::cranelift::dylib ... FAILED(B
test wasi::wasitests::snapshot1::path_rename::cranelift::universal ... ok(B
test wasi::wasitests::unstable::fd_append::cranelift::dylib ... FAILED(B
test wasi::wasitests::snapshot1::quine::cranelift::universal ... ok(B
test wasi::wasitests::unstable::fd_close::cranelift::dylib ... ignored(B
test wasi::wasitests::unstable::fd_close::cranelift::universal ... ignored(B
test wasi::wasitests::unstable::fd_pread::cranelift::dylib ... FAILED(B
test wasi::wasitests::snapshot1::pipe_reverse::cranelift::universal ... ok(B
test wasi::wasitests::snapshot1::path_link::cranelift::universal ... ok(B
test wasi::wasitests::unstable::fd_read::cranelift::dylib ... FAILED(B
test wasi::wasitests::snapshot1::path_symlink::cranelift::universal ... ok(B
test wasi::wasitests::unstable::fd_sync::cranelift::dylib ... FAILED(B
test wasi::wasitests::unstable::file_metadata::cranelift::dylib ... FAILED(B
test wasi::wasitests::unstable::file_metadata::cranelift::universal ... ok(B
test wasi::wasitests::unstable::fd_pread::cranelift::universal ... ok(B
test wasi::wasitests::unstable::fs_sandbox_test::cranelift::dylib ... FAILED(B
test wasi::wasitests::unstable::fseek::cranelift::dylib ... FAILED(B
test wasi::wasitests::unstable::fd_read::cranelift::universal ... ok(B
test wasi::wasitests::unstable::hello::cranelift::dylib ... FAILED(B
test wasi::wasitests::unstable::envvar::cranelift::universal ... ok(B
test wasi::wasitests::unstable::close_preopen_fd::cranelift::universal ... ok(B
test wasi::wasitests::unstable::isatty::cranelift::dylib ... FAILED(B
test wasi::wasitests::unstable::mapdir::cranelift::dylib ... FAILED(B
test wasi::wasitests::unstable::fd_allocate::cranelift::universal ... ok(B
test wasi::wasitests::unstable::fd_sync::cranelift::universal ... ok(B
test wasi::wasitests::unstable::mapdir_with_leading_slash::cranelift::dylib ... FAILED(B
test wasi::wasitests::unstable::path_link::cranelift::dylib ... FAILED(B
test wasi::wasitests::unstable::fd_append::cranelift::universal ... ok(B
test wasi::wasitests::unstable::path_rename::cranelift::dylib ... FAILED(B
test wasi::wasitests::unstable::path_link::cranelift::universal ... ok(B
test wasi::wasitests::unstable::mapdir_with_leading_slash::cranelift::universal ... ok(B
test wasi::wasitests::unstable::hello::cranelift::universal ... ok(B
test wasi::wasitests::unstable::path_rename::cranelift::universal ... ok(B
test wasi::wasitests::unstable::path_symlink::cranelift::dylib ... FAILED(B
test wasi::wasitests::unstable::pipe_reverse::cranelift::dylib ... FAILED(B
test wasi::wasitests::unstable::poll_oneoff::cranelift::dylib ... ignored(B
test wasi::wasitests::unstable::poll_oneoff::cranelift::universal ... ignored(B
test wasi::wasitests::unstable::quine::cranelift::dylib ... FAILED(B
test wasi::wasitests::unstable::readlink::cranelift::dylib ... ignored(B
test wasi::wasitests::unstable::readlink::cranelift::universal ... ignored(B
test wasi::wasitests::unstable::unix_open_special_files::cranelift::dylib ... FAILED(B
test wasi::wasitests::unstable::isatty::cranelift::universal ... ok(B
test wasi::wasitests::unstable::wasi_sees_virtual_root::cranelift::dylib ... FAILED(B
test wasi::wasitests::unstable::fs_sandbox_test::cranelift::universal ... ok(B
test wasi::wasitests::unstable::writing::cranelift::dylib ... ignored(B
test wasi::wasitests::unstable::writing::cranelift::universal ... ignored(B
test wast::spec::address::cranelift::dylib ... FAILED(B
test wasi::wasitests::unstable::fseek::cranelift::universal ... ok(B
test wasi::wasitests::unstable::mapdir::cranelift::universal ... ok(B
test wast::spec::align::cranelift::dylib ... FAILED(B
test wast::spec::binary::cranelift::dylib ... FAILED(B
test wast::spec::align::cranelift::universal ... ok(B
test wast::spec::binary_leb128::cranelift::dylib ... FAILED(B
test wast::spec::binary::cranelift::universal ... ok(B
test wast::spec::block::cranelift::dylib ... FAILED(B
test wast::spec::binary_leb128::cranelift::universal ... ok(B
test wast::spec::br::cranelift::dylib ... FAILED(B
test wasi::wasitests::unstable::unix_open_special_files::cranelift::universal ... ok(B
test wasi::wasitests::unstable::path_symlink::cranelift::universal ... ok(B
test wast::spec::br_if::cranelift::dylib ... FAILED(B
test wast::spec::br_table::cranelift::dylib ... FAILED(B
test wasi::wasitests::unstable::quine::cranelift::universal ... ok(B
test wast::spec::bulk::cranelift::dylib ... ignored(B
test wasi::wasitests::unstable::wasi_sees_virtual_root::cranelift::universal ... ok(B
test wasi::wasitests::unstable::pipe_reverse::cranelift::universal ... ok(B
test wast::spec::call::cranelift::dylib ... FAILED(B
test wast::spec::call_indirect::cranelift::dylib ... FAILED(B
test wast::spec::call::cranelift::universal ... ok(B
test wast::spec::comments::cranelift::dylib ... FAILED(B
test wast::spec::comments::cranelift::universal ... ok(B
test wast::spec::conversions::cranelift::dylib ... FAILED(B
test wast::spec::call_indirect::cranelift::universal ... ok(B
test wast::spec::custom::cranelift::dylib ... FAILED(B
test wast::spec::custom::cranelift::universal ... ok(B
test wast::spec::br_if::cranelift::universal ... ok(B
test wast::spec::data::cranelift::dylib ... FAILED(B
test wast::spec::elem::cranelift::dylib ... FAILED(B
test wast::spec::block::cranelift::universal ... ok(B
test wast::spec::endianness::cranelift::dylib ... FAILED(B
test wast::spec::br_table::cranelift::universal ... ok(B
test wast::spec::data::cranelift::universal ... ok(B
test wast::spec::exports::cranelift::dylib ... FAILED(B
test wast::spec::f32::cranelift::dylib ... FAILED(B
test wast::spec::address::cranelift::universal ... ok(B
test wast::spec::f32_bitwise::cranelift::dylib ... FAILED(B
test wast::spec::bulk::cranelift::universal ... ok(B
test wast::spec::f32_cmp::cranelift::dylib ... FAILED(B
test wast::spec::endianness::cranelift::universal ... ok(B
test wast::spec::conversions::cranelift::universal ... ok(B
test wast::spec::f64::cranelift::dylib ... FAILED(B
test wast::spec::f64_bitwise::cranelift::dylib ... FAILED(B
test wast::spec::br::cranelift::universal ... ok(B
test wast::spec::f64_cmp::cranelift::dylib ... FAILED(B
test wast::spec::f32_bitwise::cranelift::universal ... ok(B
test wast::spec::exports::cranelift::universal ... ok(B
test wast::spec::fac::cranelift::dylib ... FAILED(B
test wast::spec::float_exprs::cranelift::dylib ... FAILED(B
test wast::spec::f64_bitwise::cranelift::universal ... ok(B
test wast::spec::float_literals::cranelift::dylib ... FAILED(B
test wast::spec::fac::cranelift::universal ... ok(B
test wast::spec::float_memory::cranelift::dylib ... FAILED(B
test wast::spec::f32::cranelift::universal ... ok(B
test wast::spec::float_misc::cranelift::dylib ... FAILED(B
test wast::spec::f32_cmp::cranelift::universal ... ok(B
test wast::spec::forward::cranelift::dylib ... FAILED(B
test wast::spec::float_literals::cranelift::universal ... ok(B
test wast::spec::func::cranelift::dylib ... FAILED(B
test wast::spec::forward::cranelift::universal ... ok(B
test wast::spec::func_ptrs::cranelift::dylib ... FAILED(B
test wast::spec::float_misc::cranelift::universal ... ok(B
test wast::spec::global::cranelift::dylib ... FAILED(B
test wast::spec::elem::cranelift::universal ... ok(B
test wast::spec::f64_cmp::cranelift::universal ... ok(B
test wast::spec::i32::cranelift::dylib ... FAILED(B
test wast::spec::i64::cranelift::dylib ... FAILED(B
test wast::spec::f64::cranelift::universal ... ok(B
test wast::spec::imports::cranelift::dylib ... FAILED(B
test wast::spec::func_ptrs::cranelift::universal ... ok(B
test wast::spec::inline_module::cranelift::dylib ... FAILED(B
test wast::spec::inline_module::cranelift::universal ... ok(B
test wast::spec::float_memory::cranelift::universal ... ok(B
test wast::spec::int_exprs::cranelift::dylib ... FAILED(B
test wast::spec::int_literals::cranelift::dylib ... FAILED(B
test wast::spec::global::cranelift::universal ... ok(B
test wast::spec::func::cranelift::universal ... ok(B
test wast::spec::i32::cranelift::universal ... ok(B
test wast::spec::labels::cranelift::dylib ... FAILED(B
test wast::spec::left_to_right::cranelift::dylib ... FAILED(B
test wast::spec::linking::cranelift::dylib ... ignored(B
test wast::spec::i64::cranelift::universal ... ok(B
test wast::spec::load::cranelift::dylib ... FAILED(B
test wast::spec::int_literals::cranelift::universal ... ok(B
test wast::spec::local_get::cranelift::dylib ... FAILED(B
test wast::spec::local_get::cranelift::universal ... ok(B
test wast::spec::local_set::cranelift::dylib ... FAILED(B
test wast::spec::labels::cranelift::universal ... ok(B
test wast::spec::left_to_right::cranelift::universal ... ok(B
test wast::spec::local_tee::cranelift::dylib ... FAILED(B
test wast::spec::memory::cranelift::dylib ... FAILED(B
test wast::spec::load::cranelift::universal ... ok(B
test wast::spec::memory_copy::cranelift::dylib ... FAILED(B
test wast::spec::local_set::cranelift::universal ... ok(B
test wast::spec::memory_fill::cranelift::dylib ... FAILED(B
test wast::spec::memory::cranelift::universal ... ok(B
test wast::spec::memory_grow::cranelift::dylib ... FAILED(B
test wast::spec::local_tee::cranelift::universal ... ok(B
test wast::spec::memory_init::cranelift::dylib ... FAILED(B
test wast::spec::imports::cranelift::universal ... ok(B
test wast::spec::memory_redundancy::cranelift::dylib ... FAILED(B
test wast::spec::linking::cranelift::universal ... ok(B
test wast::spec::memory_size::cranelift::dylib ... FAILED(B
test wast::spec::memory_grow::cranelift::universal ... ok(B
test wast::spec::memory_trap::cranelift::dylib ... FAILED(B
test wast::spec::memory_redundancy::cranelift::universal ... ok(B
test wast::spec::int_exprs::cranelift::universal ... ok(B
test wast::spec::multi_value::binary::cranelift::dylib ... FAILED(B
test wast::spec::multi_value::block::cranelift::dylib ... FAILED(B
test wast::spec::memory_fill::cranelift::universal ... ok(B
test wast::spec::multi_value::br::cranelift::dylib ... FAILED(B
test wast::spec::multi_value::binary::cranelift::universal ... ok(B
test wast::spec::multi_value::call::cranelift::dylib ... FAILED(B
test wast::spec::memory_size::cranelift::universal ... ok(B
test wast::spec::multi_value::call_indirect::cranelift::dylib ... FAILED(B
test wast::spec::multi_value::br::cranelift::universal ... ok(B
test wast::spec::multi_value::fac::cranelift::dylib ... FAILED(B
test wast::spec::memory_trap::cranelift::universal ... ok(B
test wast::spec::multi_value::block::cranelift::universal ... ok(B
test wast::spec::multi_value::func::cranelift::dylib ... FAILED(B
test wast::spec::multi_value::r#if::cranelift::dylib ... FAILED(B
test wast::spec::multi_value::fac::cranelift::universal ... ok(B
test wast::spec::multi_value::r#loop::cranelift::dylib ... FAILED(B
test wast::spec::multi_value::call_indirect::cranelift::universal ... ok(B
test wast::spec::multi_value::r#type::cranelift::dylib ... FAILED(B
test wast::spec::multi_value::r#type::cranelift::universal ... ok(B
test wast::spec::names::cranelift::dylib ... FAILED(B
test wast::spec::memory_init::cranelift::universal ... ok(B
test wast::spec::nop::cranelift::dylib ... FAILED(B
test wast::spec::multi_value::call::cranelift::universal ... ok(B
test wast::spec::r#const::cranelift::dylib ... FAILED(B
test wast::spec::multi_value::r#if::cranelift::universal ... ok(B
test wast::spec::multi_value::r#loop::cranelift::universal ... ok(B
test wast::spec::r#if::cranelift::dylib ... FAILED(B
test wast::spec::r#loop::cranelift::dylib ... FAILED(B
test wast::spec::nop::cranelift::universal ... ok(B
test wast::spec::r#return::cranelift::dylib ... FAILED(B
test wast::spec::names::cranelift::universal ... ok(B
test wast::spec::multi_value::func::cranelift::universal ... ok(B
test wast::spec::r#loop::cranelift::universal ... ok(B
test wast::spec::r#type::cranelift::dylib ... FAILED(B
test wast::spec::ref_func::cranelift::dylib ... FAILED(B
test wast::spec::ref_is_null::cranelift::dylib ... FAILED(B
test wast::spec::r#if::cranelift::universal ... ok(B
test wast::spec::ref_null::cranelift::dylib ... FAILED(B
test wast::spec::ref_null::cranelift::universal ... ok(B
test wast::spec::r#type::cranelift::universal ... ok(B
test wast::spec::select::cranelift::dylib ... FAILED(B
test wast::spec::simd::simd_address::cranelift::dylib ... FAILED(B
test wast::spec::ref_is_null::cranelift::universal ... ok(B
test wast::spec::r#return::cranelift::universal ... ok(B
test wast::spec::simd::simd_align::cranelift::dylib ... FAILED(B
test wast::spec::ref_func::cranelift::universal ... ok(B
test wast::spec::simd::simd_bit_shift::cranelift::dylib ... FAILED(B
test wast::spec::simd::simd_bitwise::cranelift::dylib ... FAILED(B
test wast::spec::simd::simd_address::cranelift::universal ... ok(B
test wast::spec::simd::simd_boolean::cranelift::dylib ... ignored(B
test wast::spec::simd::simd_boolean::cranelift::universal ... ignored(B
test wast::spec::simd::simd_const::cranelift::dylib ... FAILED(B
test wast::spec::select::cranelift::universal ... ok(B
test wast::spec::simd::simd_conversions::cranelift::dylib ... ignored(B
test wast::spec::simd::simd_conversions::cranelift::universal ... ignored(B
test wast::spec::simd::simd_f32x4::cranelift::dylib ... FAILED(B
test wast::spec::simd::simd_bitwise::cranelift::universal ... ok(B
test wast::spec::simd::simd_bit_shift::cranelift::universal ... ok(B
test wast::spec::simd::simd_f32x4_arith::cranelift::dylib ... FAILED(B
test wast::spec::simd::simd_f32x4_cmp::cranelift::dylib ... FAILED(B
test wast::spec::memory_copy::cranelift::universal ... ok(B
test wast::spec::simd::simd_f32x4_pmin_pmax::cranelift::dylib ... FAILED(B
test wast::spec::simd::simd_align::cranelift::universal ... ok(B
test wast::spec::simd::simd_f32x4_rounding::cranelift::dylib ... FAILED(B
test wast::spec::simd::simd_f32x4::cranelift::universal ... ok(B
test wast::spec::simd::simd_f32x4_rounding::cranelift::universal ... ok(B
test wast::spec::simd::simd_f64x2::cranelift::dylib ... FAILED(B
test wast::spec::simd::simd_f64x2_arith::cranelift::dylib ... FAILED(B
test wast::spec::simd::simd_f64x2::cranelift::universal ... ok(B
test wast::spec::simd::simd_f64x2_cmp::cranelift::dylib ... FAILED(B
test wast::spec::simd::simd_f32x4_arith::cranelift::universal ... ok(B
test wast::spec::simd::simd_f64x2_pmin_pmax::cranelift::dylib ... FAILED(B
test wast::spec::simd::simd_f64x2_arith::cranelift::universal ... ok(B
test wast::spec::simd::simd_f32x4_cmp::cranelift::universal ... ok(B
test wast::spec::simd::simd_f64x2_rounding::cranelift::dylib ... FAILED(B
test wast::spec::simd::simd_i16x8_arith2::cranelift::dylib ... FAILED(B
test wast::spec::simd::simd_f64x2_rounding::cranelift::universal ... ok(B
test wast::spec::simd::simd_i16x8_arith::cranelift::dylib ... FAILED(B
test wast::spec::simd::simd_i16x8_arith2::cranelift::universal ... ok(B
test wast::spec::simd::simd_i16x8_cmp::cranelift::dylib ... FAILED(B
test wast::spec::simd::simd_i16x8_arith::cranelift::universal ... ok(B
test wast::spec::simd::simd_i16x8_extadd_pairwise_i8x16::cranelift::dylib ... ignored(B
test wast::spec::simd::simd_i16x8_extadd_pairwise_i8x16::cranelift::universal ... ignored(B
test wast::spec::simd::simd_i16x8_extmul_i8x16::cranelift::dylib ... ignored(B
test wast::spec::simd::simd_i16x8_extmul_i8x16::cranelift::universal ... ignored(B
test wast::spec::simd::simd_i16x8_q15mulr_sat_s::cranelift::dylib ... ignored(B
test wast::spec::simd::simd_i16x8_q15mulr_sat_s::cranelift::universal ... ignored(B
test wast::spec::simd::simd_i16x8_sat_arith::cranelift::dylib ... FAILED(B
test wast::spec::float_exprs::cranelift::universal ... ok(B
test wast::spec::simd::simd_i32x4_arith2::cranelift::dylib ... FAILED(B
test wast::spec::simd::simd_f64x2_cmp::cranelift::universal ... ok(B
test wast::spec::simd::simd_i32x4_arith::cranelift::dylib ... FAILED(B
test wast::spec::simd::simd_i16x8_cmp::cranelift::universal ... ok(B
test wast::spec::simd::simd_i32x4_cmp::cranelift::dylib ... FAILED(B
test wast::spec::simd::simd_i32x4_arith2::cranelift::universal ... ok(B
test wast::spec::simd::simd_i32x4_dot_i16x8::cranelift::dylib ... FAILED(B
test wast::spec::simd::simd_i16x8_sat_arith::cranelift::universal ... ok(B
test wast::spec::simd::simd_i32x4_extadd_pairwise_i16x8::cranelift::dylib ... ignored(B
test wast::spec::simd::simd_i32x4_extadd_pairwise_i16x8::cranelift::universal ... ignored(B
test wast::spec::simd::simd_i32x4_extmul_i16x8::cranelift::dylib ... ignored(B
test wast::spec::simd::simd_i32x4_extmul_i16x8::cranelift::universal ... ignored(B
test wast::spec::simd::simd_i32x4_trunc_sat_f32x4::cranelift::dylib ... FAILED(B
test wast::spec::simd::simd_i32x4_dot_i16x8::cranelift::universal ... ok(B
test wast::spec::simd::simd_i32x4_trunc_sat_f64x2::cranelift::dylib ... ignored(B
test wast::spec::simd::simd_i32x4_trunc_sat_f64x2::cranelift::universal ... ignored(B
test wast::spec::simd::simd_i64x2_arith2::cranelift::dylib ... FAILED(B
test wast::spec::simd::simd_i32x4_trunc_sat_f32x4::cranelift::universal ... ok(B
test wast::spec::simd::simd_i64x2_arith::cranelift::dylib ... FAILED(B
test wast::spec::simd::simd_i32x4_arith::cranelift::universal ... ok(B
test wast::spec::simd::simd_i64x2_cmp::cranelift::dylib ... FAILED(B
test wast::spec::simd::simd_i64x2_arith2::cranelift::universal ... ok(B
test wast::spec::simd::simd_i64x2_extmul_i32x4::cranelift::dylib ... ignored(B
test wast::spec::simd::simd_i64x2_extmul_i32x4::cranelift::universal ... ignored(B
test wast::spec::simd::simd_i8x16_arith2::cranelift::dylib ... ignored(B
test wast::spec::simd::simd_i8x16_arith2::cranelift::universal ... ignored(B
test wast::spec::simd::simd_i8x16_arith::cranelift::dylib ... FAILED(B
test wast::spec::simd::simd_i64x2_cmp::cranelift::universal ... ok(B
test wast::spec::simd::simd_i8x16_cmp::cranelift::dylib ... FAILED(B
test wast::spec::r#const::cranelift::universal ... ok(B
test wast::spec::simd::simd_i8x16_sat_arith::cranelift::dylib ... FAILED(B
test wast::spec::simd::simd_i64x2_arith::cranelift::universal ... ok(B
test wast::spec::simd::simd_int_to_int_extend::cranelift::dylib ... ignored(B
test wast::spec::simd::simd_int_to_int_extend::cranelift::universal ... ignored(B
test wast::spec::simd::simd_lane::cranelift::dylib ... FAILED(B
test wast::spec::simd::simd_i32x4_cmp::cranelift::universal ... ok(B
test wast::spec::simd::simd_load16_lane::cranelift::dylib ... FAILED(B
test wast::spec::simd::simd_f32x4_pmin_pmax::cranelift::universal ... ok(B
test wast::spec::simd::simd_load32_lane::cranelift::dylib ... FAILED(B
test wast::spec::simd::simd_i8x16_arith::cranelift::universal ... ok(B
test wast::spec::simd::simd_load64_lane::cranelift::dylib ... FAILED(B
test wast::spec::simd::simd_f64x2_pmin_pmax::cranelift::universal ... ok(B
test wast::spec::simd::simd_load8_lane::cranelift::dylib ... FAILED(B
test wast::spec::simd::simd_load32_lane::cranelift::universal ... ok(B
test wast::spec::simd::simd_load::cranelift::dylib ... FAILED(B
test wast::spec::simd::simd_load64_lane::cranelift::universal ... ok(B
test wast::spec::simd::simd_load16_lane::cranelift::universal ... ok(B
test wast::spec::simd::simd_load8_lane::cranelift::universal ... ok(B
test wast::spec::simd::simd_load_extend::cranelift::dylib ... FAILED(B
test wast::spec::simd::simd_i8x16_sat_arith::cranelift::universal ... ok(B
test wast::spec::simd::simd_load_splat::cranelift::dylib ... FAILED(B
test wast::spec::simd::simd_load_zero::cranelift::dylib ... FAILED(B
test wast::spec::simd::simd_splat::cranelift::dylib ... FAILED(B
test wast::spec::simd::simd_load::cranelift::universal ... ok(B
test wast::spec::simd::simd_store16_lane::cranelift::dylib ... FAILED(B
test wast::spec::simd::simd_i8x16_cmp::cranelift::universal ... ok(B
test wast::spec::simd::simd_store32_lane::cranelift::dylib ... FAILED(B
test wast::spec::simd::simd_load_extend::cranelift::universal ... ok(B
test wast::spec::simd::simd_load_zero::cranelift::universal ... ok(B
test wast::spec::simd::simd_load_splat::cranelift::universal ... ok(B
test wast::spec::simd::simd_store64_lane::cranelift::dylib ... FAILED(B
test wast::spec::simd::simd_store8_lane::cranelift::dylib ... FAILED(B
test wast::spec::simd::simd_store::cranelift::dylib ... FAILED(B
test wast::spec::simd::simd_const::cranelift::universal ... ok(B
test wast::spec::skip_stack_guard_page::cranelift::dylib ... ignored(B
test wast::spec::skip_stack_guard_page::cranelift::universal ... ignored(B
test wast::spec::stack::cranelift::dylib ... FAILED(B
test wast::spec::simd::simd_store32_lane::cranelift::universal ... ok(B
test wast::spec::start::cranelift::dylib ... FAILED(B
test wast::spec::simd::simd_store64_lane::cranelift::universal ... ok(B
test wast::spec::store::cranelift::dylib ... FAILED(B
test wast::spec::simd::simd_store8_lane::cranelift::universal ... ok(B
test wast::spec::simd::simd_store::cranelift::universal ... ok(B
test wast::spec::switch::cranelift::dylib ... FAILED(B
test wast::spec::simd::simd_store16_lane::cranelift::universal ... ok(B
test wast::spec::table::cranelift::dylib ... FAILED(B
test wast::spec::table::cranelift::universal ... ok(B
test wast::spec::table_copy::cranelift::dylib ... FAILED(B
test wast::spec::table_fill::cranelift::dylib ... FAILED(B
test wast::spec::switch::cranelift::universal ... ok(B
test wast::spec::table_get::cranelift::dylib ... FAILED(B
test wast::spec::store::cranelift::universal ... ok(B
test wast::spec::simd::simd_splat::cranelift::universal ... ok(B
test wast::spec::table_grow::cranelift::dylib ... FAILED(B
test wast::spec::table_init::cranelift::dylib ... FAILED(B
test wast::spec::start::cranelift::universal ... ok(B
test wast::spec::table_fill::cranelift::universal ... ok(B
test wast::spec::table_set::cranelift::dylib ... FAILED(B
test wast::spec::simd::simd_lane::cranelift::universal ... ok(B
test wast::spec::table_size::cranelift::dylib ... FAILED(B
test wast::spec::table_sub::cranelift::dylib ... FAILED(B
test wast::spec::table_sub::cranelift::universal ... ok(B
test wast::spec::table_get::cranelift::universal ... ok(B
test wast::spec::token::cranelift::dylib ... FAILED(B
test wast::spec::token::cranelift::universal ... ok(B
test wast::spec::traps::cranelift::dylib ... FAILED(B
test wast::spec::unreachable::cranelift::dylib ... FAILED(B
test wast::spec::table_size::cranelift::universal ... ok(B
test wast::spec::stack::cranelift::universal ... ok(B
test wast::spec::table_grow::cranelift::universal ... ok(B
test wast::spec::table_set::cranelift::universal ... ok(B
test wast::spec::unreached_invalid::cranelift::dylib ... FAILED(B
test wast::spec::unwind::cranelift::dylib ... FAILED(B
test wast::spec::utf8_custom_section_id::cranelift::dylib ... FAILED(B
test wast::spec::utf8_import_field::cranelift::dylib ... FAILED(B
test wast::spec::unreached_invalid::cranelift::universal ... ok(B
test wast::spec::utf8_import_module::cranelift::dylib ... FAILED(B
test wast::spec::utf8_custom_section_id::cranelift::universal ... ok(B
test wast::spec::utf8_invalid_encoding::cranelift::dylib ... FAILED(B
test wast::spec::utf8_import_field::cranelift::universal ... ok(B
test wast::wasmer::call_indirect_spilled_stack::cranelift::dylib ... FAILED(B
test wast::spec::utf8_import_module::cranelift::universal ... ok(B
test wast::spec::utf8_invalid_encoding::cranelift::universal ... ok(B
test wast::wasmer::fac::cranelift::dylib ... FAILED(B
test wast::wasmer::int_extend_garbage::cranelift::dylib ... FAILED(B
test wast::wasmer::int_extend_garbage::cranelift::universal ... ok(B
test wast::spec::unwind::cranelift::universal ... ok(B
test wast::wasmer::multiple_traps::cranelift::dylib ... FAILED(B
test wast::wasmer::nan_canonicalization::cranelift::dylib ... FAILED(B
test wast::wasmer::call_indirect_spilled_stack::cranelift::universal ... ok(B
test wast::wasmer::nan_canonicalization_issue_2159::cranelift::dylib ... FAILED(B
test wast::wasmer::fac::cranelift::universal ... ok(B
test wast::spec::unreachable::cranelift::universal ... ok(B
test wast::wasmer::nan_canonicalization_issue_2347::cranelift::dylib ... FAILED(B
test wast::wasmer::nan_canonicalization_issue_2159::cranelift::universal ... ok(B
test wast::wasmer::multiple_traps::cranelift::universal ... ok(B
test wast::spec::traps::cranelift::universal ... ok(B
test wast::wasmer::rotate_shift_overflow::cranelift::dylib ... FAILED(B
test wast::wasmer::stack_overflow::cranelift::dylib ... FAILED(B
test wast::wasmer::nan_canonicalization_issue_2347::cranelift::universal ... ok(B
test wast::wasmer::stack_overflow_sret::cranelift::dylib ... FAILED(B
test wast::wasmer::stack_overflow::cranelift::universal ... ok(B
test wast::wasmer::rotate_shift_overflow::cranelift::universal ... ok(B
test wast::wasmer::nan_canonicalization::cranelift::universal ... ok(B
test wast::wasmer::stack_overflow_sret::cranelift::universal ... ok(B
test wast::spec::table_init::cranelift::universal ... ok(B
test wast::spec::table_copy::cranelift::universal ... ok(B

failures:

---- imports::dynamic_function::cranelift::dylib stdout ----
thread 'imports::dynamic_function::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- imports::dynamic_function_with_env::cranelift::dylib stdout ----
thread 'imports::dynamic_function_with_env::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- imports::instance_local_memory_lifetime::cranelift::dylib stdout ----
thread 'imports::instance_local_memory_lifetime::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- imports::dynamic_function_with_env_wasmer_env_init_works::cranelift::dylib stdout ----
thread 'imports::dynamic_function_with_env_wasmer_env_init_works::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- imports::multi_use_host_fn_manages_memory_correctly::cranelift::dylib stdout ----
thread 'imports::multi_use_host_fn_manages_memory_correctly::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- imports::static_function_that_fails::cranelift::dylib stdout ----
thread 'imports::static_function_that_fails::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- imports::static_function_with_env::cranelift::dylib stdout ----
thread 'imports::static_function_with_env::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- metering::complex_loop::cranelift::dylib stdout ----
thread 'metering::complex_loop::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- imports::static_function::cranelift::dylib stdout ----
thread 'imports::static_function::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- metering::loop_twice::cranelift::dylib stdout ----
thread 'metering::loop_twice::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- metering::loop_once::cranelift::dylib stdout ----
thread 'metering::loop_once::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- metering::metering_fail::cranelift::dylib stdout ----
thread 'metering::metering_fail::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- metering::metering_ok::cranelift::dylib stdout ----
thread 'metering::metering_ok::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- middlewares::middleware_basic::cranelift::dylib stdout ----
thread 'middlewares::middleware_basic::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- middlewares::middleware_chain_order_2::cranelift::dylib stdout ----
thread 'middlewares::middleware_chain_order_2::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- middlewares::middleware_chain_order_1::cranelift::dylib stdout ----
thread 'middlewares::middleware_chain_order_1::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- native_functions::dynamic_host_function_with_env::cranelift::dylib stdout ----
thread 'native_functions::dynamic_host_function_with_env::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- middlewares::middleware_multi_to_one::cranelift::dylib stdout ----
thread 'middlewares::middleware_multi_to_one::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- middlewares::middleware_one_to_multi::cranelift::dylib stdout ----
thread 'middlewares::middleware_one_to_multi::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- native_functions::native_function_works_for_wasm::cranelift::dylib stdout ----
thread 'native_functions::native_function_works_for_wasm::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- native_functions::dynamic_host_function_without_env::cranelift::dylib stdout ----
thread 'native_functions::dynamic_host_function_without_env::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- native_functions::native_function_works_for_wasm_function_manyparams::cranelift::dylib stdout ----
thread 'native_functions::native_function_works_for_wasm_function_manyparams::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- native_functions::native_function_works_for_wasm_function_manyparams_dynamic::cranelift::dylib stdout ----
thread 'native_functions::native_function_works_for_wasm_function_manyparams_dynamic::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- native_functions::native_host_function_closure_panics::cranelift::dylib stdout ----
thread 'native_functions::native_host_function_closure_panics::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17
note: panic did not contain expected string
      panic message: `"Need `gcc` installed in order to use `DylibEngine` when not cross-compiling"`,
 expected substring: `"Closures (functions with captured environments) are currently unsupported with native functions. See: https://github.com/wasmerio/wasmer/issues/1840"`
---- native_functions::native_with_env_host_function_closure_panics::cranelift::dylib stdout ----
thread 'native_functions::native_with_env_host_function_closure_panics::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17
note: panic did not contain expected string
      panic message: `"Need `gcc` installed in order to use `DylibEngine` when not cross-compiling"`,
 expected substring: `"Closures (functions with captured environments) are currently unsupported with native functions. See: https://github.com/wasmerio/wasmer/issues/1840"`
---- native_functions::non_native_functions_and_closures_with_no_env_work::cranelift::dylib stdout ----
thread 'native_functions::non_native_functions_and_closures_with_no_env_work::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- native_functions::static_host_function_with_env::cranelift::dylib stdout ----
thread 'native_functions::static_host_function_with_env::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- native_functions::static_host_function_without_env::cranelift::dylib stdout ----
thread 'native_functions::static_host_function_without_env::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- serialize::test_deserialize::cranelift::dylib stdout ----
thread 'serialize::test_deserialize::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- serialize::test_serialize::cranelift::dylib stdout ----
thread 'serialize::test_serialize::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- traps::mismatched_arguments::cranelift::dylib stdout ----
thread 'traps::mismatched_arguments::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- traps::present_after_module_drop::cranelift::dylib stdout ----
thread 'traps::present_after_module_drop::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- traps::rust_panic_import::cranelift::dylib stdout ----
thread 'traps::rust_panic_import::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- imports::static_function_with_results::cranelift::dylib stdout ----
thread 'imports::static_function_with_results::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- traps::rust_panic_start_function::cranelift::dylib stdout ----
thread 'traps::rust_panic_start_function::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- traps::test_trap_return::cranelift::dylib stdout ----
thread 'traps::test_trap_return::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- traps::trap_start_function_import::cranelift::dylib stdout ----
thread 'traps::trap_start_function_import::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wasi::wasitests::snapshot1::fd_append::cranelift::dylib stdout ----
Running wasi wast `tests/wasi-wast/wasi/snapshot1/fd_append.wast`
thread 'wasi::wasitests::snapshot1::fd_append::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wasi::wasitests::snapshot1::fd_sync::cranelift::dylib stdout ----
Running wasi wast `tests/wasi-wast/wasi/snapshot1/fd_sync.wast`
thread 'wasi::wasitests::snapshot1::fd_sync::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wasi::wasitests::snapshot1::file_metadata::cranelift::dylib stdout ----
Running wasi wast `tests/wasi-wast/wasi/snapshot1/file_metadata.wast`
thread 'wasi::wasitests::snapshot1::file_metadata::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wasi::wasitests::snapshot1::fs_sandbox_test::cranelift::dylib stdout ----
Running wasi wast `tests/wasi-wast/wasi/snapshot1/fs_sandbox_test.wast`
thread 'wasi::wasitests::snapshot1::fs_sandbox_test::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wasi::wasitests::snapshot1::fseek::cranelift::dylib stdout ----
Running wasi wast `tests/wasi-wast/wasi/snapshot1/fseek.wast`
thread 'wasi::wasitests::snapshot1::fseek::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wasi::wasitests::snapshot1::hello::cranelift::dylib stdout ----
Running wasi wast `tests/wasi-wast/wasi/snapshot1/hello.wast`
thread 'wasi::wasitests::snapshot1::hello::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wasi::wasitests::snapshot1::isatty::cranelift::dylib stdout ----
Running wasi wast `tests/wasi-wast/wasi/snapshot1/isatty.wast`
thread 'wasi::wasitests::snapshot1::isatty::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wasi::wasitests::snapshot1::mapdir::cranelift::dylib stdout ----
Running wasi wast `tests/wasi-wast/wasi/snapshot1/mapdir.wast`
thread 'wasi::wasitests::snapshot1::mapdir::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wasi::wasitests::snapshot1::mapdir_with_leading_slash::cranelift::dylib stdout ----
Running wasi wast `tests/wasi-wast/wasi/snapshot1/mapdir_with_leading_slash.wast`
thread 'wasi::wasitests::snapshot1::mapdir_with_leading_slash::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wasi::wasitests::snapshot1::path_link::cranelift::dylib stdout ----
Running wasi wast `tests/wasi-wast/wasi/snapshot1/path_link.wast`
thread 'wasi::wasitests::snapshot1::path_link::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wasi::wasitests::snapshot1::path_rename::cranelift::dylib stdout ----
Running wasi wast `tests/wasi-wast/wasi/snapshot1/path_rename.wast`
thread 'wasi::wasitests::snapshot1::path_rename::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wasi::wasitests::snapshot1::path_symlink::cranelift::dylib stdout ----
Running wasi wast `tests/wasi-wast/wasi/snapshot1/path_symlink.wast`
thread 'wasi::wasitests::snapshot1::path_symlink::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wasi::wasitests::snapshot1::pipe_reverse::cranelift::dylib stdout ----
Running wasi wast `tests/wasi-wast/wasi/snapshot1/pipe_reverse.wast`
thread 'wasi::wasitests::snapshot1::pipe_reverse::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wasi::wasitests::snapshot1::quine::cranelift::dylib stdout ----
Running wasi wast `tests/wasi-wast/wasi/snapshot1/quine.wast`
thread 'wasi::wasitests::snapshot1::quine::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wasi::wasitests::snapshot1::unix_open_special_files::cranelift::dylib stdout ----
Running wasi wast `tests/wasi-wast/wasi/snapshot1/unix_open_special_files.wast`
thread 'wasi::wasitests::snapshot1::unix_open_special_files::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wasi::wasitests::snapshot1::wasi_sees_virtual_root::cranelift::dylib stdout ----
Running wasi wast `tests/wasi-wast/wasi/snapshot1/wasi_sees_virtual_root.wast`
thread 'wasi::wasitests::snapshot1::wasi_sees_virtual_root::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wasi::wasitests::unstable::close_preopen_fd::cranelift::dylib stdout ----
Running wasi wast `tests/wasi-wast/wasi/unstable/close_preopen_fd.wast`
thread 'wasi::wasitests::unstable::close_preopen_fd::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wasi::wasitests::unstable::envvar::cranelift::dylib stdout ----
Running wasi wast `tests/wasi-wast/wasi/unstable/envvar.wast`
thread 'wasi::wasitests::unstable::envvar::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wasi::wasitests::unstable::fd_allocate::cranelift::dylib stdout ----
Running wasi wast `tests/wasi-wast/wasi/unstable/fd_allocate.wast`
thread 'wasi::wasitests::unstable::fd_allocate::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wasi::wasitests::unstable::fd_append::cranelift::dylib stdout ----
Running wasi wast `tests/wasi-wast/wasi/unstable/fd_append.wast`
thread 'wasi::wasitests::unstable::fd_append::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wasi::wasitests::unstable::fd_pread::cranelift::dylib stdout ----
Running wasi wast `tests/wasi-wast/wasi/unstable/fd_pread.wast`
thread 'wasi::wasitests::unstable::fd_pread::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wasi::wasitests::unstable::fd_read::cranelift::dylib stdout ----
Running wasi wast `tests/wasi-wast/wasi/unstable/fd_read.wast`
thread 'wasi::wasitests::unstable::fd_read::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wasi::wasitests::unstable::fd_sync::cranelift::dylib stdout ----
Running wasi wast `tests/wasi-wast/wasi/unstable/fd_sync.wast`
thread 'wasi::wasitests::unstable::fd_sync::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wasi::wasitests::unstable::file_metadata::cranelift::dylib stdout ----
Running wasi wast `tests/wasi-wast/wasi/unstable/file_metadata.wast`
thread 'wasi::wasitests::unstable::file_metadata::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wasi::wasitests::unstable::fs_sandbox_test::cranelift::dylib stdout ----
Running wasi wast `tests/wasi-wast/wasi/unstable/fs_sandbox_test.wast`
thread 'wasi::wasitests::unstable::fs_sandbox_test::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wasi::wasitests::unstable::fseek::cranelift::dylib stdout ----
Running wasi wast `tests/wasi-wast/wasi/unstable/fseek.wast`
thread 'wasi::wasitests::unstable::fseek::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wasi::wasitests::unstable::hello::cranelift::dylib stdout ----
Running wasi wast `tests/wasi-wast/wasi/unstable/hello.wast`
thread 'wasi::wasitests::unstable::hello::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wasi::wasitests::unstable::isatty::cranelift::dylib stdout ----
Running wasi wast `tests/wasi-wast/wasi/unstable/isatty.wast`
thread 'wasi::wasitests::unstable::isatty::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wasi::wasitests::unstable::mapdir::cranelift::dylib stdout ----
Running wasi wast `tests/wasi-wast/wasi/unstable/mapdir.wast`
thread 'wasi::wasitests::unstable::mapdir::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wasi::wasitests::unstable::mapdir_with_leading_slash::cranelift::dylib stdout ----
Running wasi wast `tests/wasi-wast/wasi/unstable/mapdir_with_leading_slash.wast`
thread 'wasi::wasitests::unstable::mapdir_with_leading_slash::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wasi::wasitests::unstable::path_link::cranelift::dylib stdout ----
Running wasi wast `tests/wasi-wast/wasi/unstable/path_link.wast`
thread 'wasi::wasitests::unstable::path_link::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wasi::wasitests::unstable::path_rename::cranelift::dylib stdout ----
Running wasi wast `tests/wasi-wast/wasi/unstable/path_rename.wast`
thread 'wasi::wasitests::unstable::path_rename::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wasi::wasitests::unstable::path_symlink::cranelift::dylib stdout ----
Running wasi wast `tests/wasi-wast/wasi/unstable/path_symlink.wast`
thread 'wasi::wasitests::unstable::path_symlink::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wasi::wasitests::unstable::pipe_reverse::cranelift::dylib stdout ----
Running wasi wast `tests/wasi-wast/wasi/unstable/pipe_reverse.wast`
thread 'wasi::wasitests::unstable::pipe_reverse::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wasi::wasitests::unstable::quine::cranelift::dylib stdout ----
Running wasi wast `tests/wasi-wast/wasi/unstable/quine.wast`
thread 'wasi::wasitests::unstable::quine::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wasi::wasitests::unstable::unix_open_special_files::cranelift::dylib stdout ----
Running wasi wast `tests/wasi-wast/wasi/unstable/unix_open_special_files.wast`
thread 'wasi::wasitests::unstable::unix_open_special_files::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wasi::wasitests::unstable::wasi_sees_virtual_root::cranelift::dylib stdout ----
Running wasi wast `tests/wasi-wast/wasi/unstable/wasi_sees_virtual_root.wast`
thread 'wasi::wasitests::unstable::wasi_sees_virtual_root::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::address::cranelift::dylib stdout ----
Running wast `tests/wast/spec/address.wast`
thread 'wast::spec::address::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::align::cranelift::dylib stdout ----
Running wast `tests/wast/spec/align.wast`
thread 'wast::spec::align::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::binary::cranelift::dylib stdout ----
Running wast `tests/wast/spec/binary.wast`
thread 'wast::spec::binary::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::binary_leb128::cranelift::dylib stdout ----
Running wast `tests/wast/spec/binary-leb128.wast`
thread 'wast::spec::binary_leb128::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::block::cranelift::dylib stdout ----
Running wast `tests/wast/spec/block.wast`
thread 'wast::spec::block::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::br::cranelift::dylib stdout ----
Running wast `tests/wast/spec/br.wast`
thread 'wast::spec::br::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::br_if::cranelift::dylib stdout ----
Running wast `tests/wast/spec/br_if.wast`
thread 'wast::spec::br_if::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::br_table::cranelift::dylib stdout ----
Running wast `tests/wast/spec/br_table.wast`
thread 'wast::spec::br_table::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::call::cranelift::dylib stdout ----
Running wast `tests/wast/spec/call.wast`
thread 'wast::spec::call::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::call_indirect::cranelift::dylib stdout ----
Running wast `tests/wast/spec/call_indirect.wast`
thread 'wast::spec::call_indirect::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::comments::cranelift::dylib stdout ----
Running wast `tests/wast/spec/comments.wast`
thread 'wast::spec::comments::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::conversions::cranelift::dylib stdout ----
Running wast `tests/wast/spec/conversions.wast`
thread 'wast::spec::conversions::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::custom::cranelift::dylib stdout ----
Running wast `tests/wast/spec/custom.wast`
thread 'wast::spec::custom::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::data::cranelift::dylib stdout ----
Running wast `tests/wast/spec/data.wast`
thread 'wast::spec::data::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::elem::cranelift::dylib stdout ----
Running wast `tests/wast/spec/elem.wast`
thread 'wast::spec::elem::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::endianness::cranelift::dylib stdout ----
Running wast `tests/wast/spec/endianness.wast`
thread 'wast::spec::endianness::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::exports::cranelift::dylib stdout ----
Running wast `tests/wast/spec/exports.wast`
thread 'wast::spec::exports::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::f32::cranelift::dylib stdout ----
Running wast `tests/wast/spec/f32.wast`
thread 'wast::spec::f32::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::f32_bitwise::cranelift::dylib stdout ----
Running wast `tests/wast/spec/f32_bitwise.wast`
thread 'wast::spec::f32_bitwise::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::f32_cmp::cranelift::dylib stdout ----
Running wast `tests/wast/spec/f32_cmp.wast`
thread 'wast::spec::f32_cmp::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::f64::cranelift::dylib stdout ----
Running wast `tests/wast/spec/f64.wast`
thread 'wast::spec::f64::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::f64_bitwise::cranelift::dylib stdout ----
Running wast `tests/wast/spec/f64_bitwise.wast`
thread 'wast::spec::f64_bitwise::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::f64_cmp::cranelift::dylib stdout ----
Running wast `tests/wast/spec/f64_cmp.wast`
thread 'wast::spec::f64_cmp::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::fac::cranelift::dylib stdout ----
Running wast `tests/wast/spec/fac.wast`
thread 'wast::spec::fac::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::float_exprs::cranelift::dylib stdout ----
Running wast `tests/wast/spec/float_exprs.wast`
thread 'wast::spec::float_exprs::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::float_literals::cranelift::dylib stdout ----
Running wast `tests/wast/spec/float_literals.wast`
thread 'wast::spec::float_literals::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::float_memory::cranelift::dylib stdout ----
Running wast `tests/wast/spec/float_memory.wast`
thread 'wast::spec::float_memory::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::float_misc::cranelift::dylib stdout ----
Running wast `tests/wast/spec/float_misc.wast`
thread 'wast::spec::float_misc::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::forward::cranelift::dylib stdout ----
Running wast `tests/wast/spec/forward.wast`
thread 'wast::spec::forward::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::func::cranelift::dylib stdout ----
Running wast `tests/wast/spec/func.wast`
thread 'wast::spec::func::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::func_ptrs::cranelift::dylib stdout ----
Running wast `tests/wast/spec/func_ptrs.wast`
thread 'wast::spec::func_ptrs::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::global::cranelift::dylib stdout ----
Running wast `tests/wast/spec/global.wast`
thread 'wast::spec::global::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::i32::cranelift::dylib stdout ----
Running wast `tests/wast/spec/i32.wast`
thread 'wast::spec::i32::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::i64::cranelift::dylib stdout ----
Running wast `tests/wast/spec/i64.wast`
thread 'wast::spec::i64::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::imports::cranelift::dylib stdout ----
Running wast `tests/wast/spec/imports.wast`
thread 'wast::spec::imports::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::inline_module::cranelift::dylib stdout ----
Running wast `tests/wast/spec/inline-module.wast`
thread 'wast::spec::inline_module::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::int_exprs::cranelift::dylib stdout ----
Running wast `tests/wast/spec/int_exprs.wast`
thread 'wast::spec::int_exprs::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::int_literals::cranelift::dylib stdout ----
Running wast `tests/wast/spec/int_literals.wast`
thread 'wast::spec::int_literals::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::labels::cranelift::dylib stdout ----
Running wast `tests/wast/spec/labels.wast`
thread 'wast::spec::labels::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::left_to_right::cranelift::dylib stdout ----
Running wast `tests/wast/spec/left-to-right.wast`
thread 'wast::spec::left_to_right::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::load::cranelift::dylib stdout ----
Running wast `tests/wast/spec/load.wast`
thread 'wast::spec::load::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::local_get::cranelift::dylib stdout ----
Running wast `tests/wast/spec/local_get.wast`
thread 'wast::spec::local_get::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::local_set::cranelift::dylib stdout ----
Running wast `tests/wast/spec/local_set.wast`
thread 'wast::spec::local_set::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::local_tee::cranelift::dylib stdout ----
Running wast `tests/wast/spec/local_tee.wast`
thread 'wast::spec::local_tee::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::memory::cranelift::dylib stdout ----
Running wast `tests/wast/spec/memory.wast`
thread 'wast::spec::memory::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::memory_copy::cranelift::dylib stdout ----
Running wast `tests/wast/spec/memory_copy.wast`
thread 'wast::spec::memory_copy::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::memory_fill::cranelift::dylib stdout ----
Running wast `tests/wast/spec/memory_fill.wast`
thread 'wast::spec::memory_fill::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::memory_grow::cranelift::dylib stdout ----
Running wast `tests/wast/spec/memory_grow.wast`
thread 'wast::spec::memory_grow::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::memory_init::cranelift::dylib stdout ----
Running wast `tests/wast/spec/memory_init.wast`
thread 'wast::spec::memory_init::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::memory_redundancy::cranelift::dylib stdout ----
Running wast `tests/wast/spec/memory_redundancy.wast`
thread 'wast::spec::memory_redundancy::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::memory_size::cranelift::dylib stdout ----
Running wast `tests/wast/spec/memory_size.wast`
thread 'wast::spec::memory_size::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::memory_trap::cranelift::dylib stdout ----
Running wast `tests/wast/spec/memory_trap.wast`
thread 'wast::spec::memory_trap::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::multi_value::binary::cranelift::dylib stdout ----
Running wast `tests/wast/spec/proposals/multi-value/binary.wast`
thread 'wast::spec::multi_value::binary::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::multi_value::block::cranelift::dylib stdout ----
Running wast `tests/wast/spec/proposals/multi-value/block.wast`
thread 'wast::spec::multi_value::block::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::multi_value::br::cranelift::dylib stdout ----
Running wast `tests/wast/spec/proposals/multi-value/br.wast`
thread 'wast::spec::multi_value::br::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::multi_value::call::cranelift::dylib stdout ----
Running wast `tests/wast/spec/proposals/multi-value/call.wast`
thread 'wast::spec::multi_value::call::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::multi_value::call_indirect::cranelift::dylib stdout ----
Running wast `tests/wast/spec/proposals/multi-value/call_indirect.wast`
thread 'wast::spec::multi_value::call_indirect::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::multi_value::fac::cranelift::dylib stdout ----
Running wast `tests/wast/spec/proposals/multi-value/fac.wast`
thread 'wast::spec::multi_value::fac::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::multi_value::func::cranelift::dylib stdout ----
Running wast `tests/wast/spec/proposals/multi-value/func.wast`
thread 'wast::spec::multi_value::func::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::multi_value::r#if::cranelift::dylib stdout ----
Running wast `tests/wast/spec/proposals/multi-value/if.wast`
thread 'wast::spec::multi_value::r#if::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::multi_value::r#loop::cranelift::dylib stdout ----
Running wast `tests/wast/spec/proposals/multi-value/loop.wast`
thread 'wast::spec::multi_value::r#loop::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::multi_value::r#type::cranelift::dylib stdout ----
Running wast `tests/wast/spec/proposals/multi-value/type.wast`
thread 'wast::spec::multi_value::r#type::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::names::cranelift::dylib stdout ----
Running wast `tests/wast/spec/names.wast`
thread 'wast::spec::names::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::nop::cranelift::dylib stdout ----
Running wast `tests/wast/spec/nop.wast`
thread 'wast::spec::nop::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::r#const::cranelift::dylib stdout ----
Running wast `tests/wast/spec/const.wast`
thread 'wast::spec::r#const::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::r#if::cranelift::dylib stdout ----
Running wast `tests/wast/spec/if.wast`
thread 'wast::spec::r#if::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::r#loop::cranelift::dylib stdout ----
Running wast `tests/wast/spec/loop.wast`
thread 'wast::spec::r#loop::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::r#return::cranelift::dylib stdout ----
Running wast `tests/wast/spec/return.wast`
thread 'wast::spec::r#return::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::r#type::cranelift::dylib stdout ----
Running wast `tests/wast/spec/type.wast`
thread 'wast::spec::r#type::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::ref_func::cranelift::dylib stdout ----
Running wast `tests/wast/spec/ref_func.wast`
thread 'wast::spec::ref_func::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::ref_is_null::cranelift::dylib stdout ----
Running wast `tests/wast/spec/ref_is_null.wast`
thread 'wast::spec::ref_is_null::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::ref_null::cranelift::dylib stdout ----
Running wast `tests/wast/spec/ref_null.wast`
thread 'wast::spec::ref_null::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::select::cranelift::dylib stdout ----
Running wast `tests/wast/spec/select.wast`
thread 'wast::spec::select::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::simd::simd_address::cranelift::dylib stdout ----
Running wast `tests/wast/spec/proposals/simd/simd_address.wast`
thread 'wast::spec::simd::simd_address::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::simd::simd_align::cranelift::dylib stdout ----
Running wast `tests/wast/spec/proposals/simd/simd_align.wast`
thread 'wast::spec::simd::simd_align::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::simd::simd_bit_shift::cranelift::dylib stdout ----
Running wast `tests/wast/spec/proposals/simd/simd_bit_shift.wast`
thread 'wast::spec::simd::simd_bit_shift::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::simd::simd_bitwise::cranelift::dylib stdout ----
Running wast `tests/wast/spec/proposals/simd/simd_bitwise.wast`
thread 'wast::spec::simd::simd_bitwise::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::simd::simd_const::cranelift::dylib stdout ----
Running wast `tests/wast/spec/proposals/simd/simd_const.wast`
thread 'wast::spec::simd::simd_const::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::simd::simd_f32x4::cranelift::dylib stdout ----
Running wast `tests/wast/spec/proposals/simd/simd_f32x4.wast`
thread 'wast::spec::simd::simd_f32x4::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::simd::simd_f32x4_arith::cranelift::dylib stdout ----
Running wast `tests/wast/spec/proposals/simd/simd_f32x4_arith.wast`
thread 'wast::spec::simd::simd_f32x4_arith::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::simd::simd_f32x4_cmp::cranelift::dylib stdout ----
Running wast `tests/wast/spec/proposals/simd/simd_f32x4_cmp.wast`
thread 'wast::spec::simd::simd_f32x4_cmp::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::simd::simd_f32x4_pmin_pmax::cranelift::dylib stdout ----
Running wast `tests/wast/spec/proposals/simd/simd_f32x4_pmin_pmax.wast`
thread 'wast::spec::simd::simd_f32x4_pmin_pmax::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::simd::simd_f32x4_rounding::cranelift::dylib stdout ----
Running wast `tests/wast/spec/proposals/simd/simd_f32x4_rounding.wast`
thread 'wast::spec::simd::simd_f32x4_rounding::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::simd::simd_f64x2::cranelift::dylib stdout ----
Running wast `tests/wast/spec/proposals/simd/simd_f64x2.wast`
thread 'wast::spec::simd::simd_f64x2::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::simd::simd_f64x2_arith::cranelift::dylib stdout ----
Running wast `tests/wast/spec/proposals/simd/simd_f64x2_arith.wast`
thread 'wast::spec::simd::simd_f64x2_arith::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::simd::simd_f64x2_cmp::cranelift::dylib stdout ----
Running wast `tests/wast/spec/proposals/simd/simd_f64x2_cmp.wast`
thread 'wast::spec::simd::simd_f64x2_cmp::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::simd::simd_f64x2_pmin_pmax::cranelift::dylib stdout ----
Running wast `tests/wast/spec/proposals/simd/simd_f64x2_pmin_pmax.wast`
thread 'wast::spec::simd::simd_f64x2_pmin_pmax::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::simd::simd_f64x2_rounding::cranelift::dylib stdout ----
Running wast `tests/wast/spec/proposals/simd/simd_f64x2_rounding.wast`
thread 'wast::spec::simd::simd_f64x2_rounding::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::simd::simd_i16x8_arith2::cranelift::dylib stdout ----
Running wast `tests/wast/spec/proposals/simd/simd_i16x8_arith2.wast`
thread 'wast::spec::simd::simd_i16x8_arith2::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::simd::simd_i16x8_arith::cranelift::dylib stdout ----
Running wast `tests/wast/spec/proposals/simd/simd_i16x8_arith.wast`
thread 'wast::spec::simd::simd_i16x8_arith::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::simd::simd_i16x8_cmp::cranelift::dylib stdout ----
Running wast `tests/wast/spec/proposals/simd/simd_i16x8_cmp.wast`
thread 'wast::spec::simd::simd_i16x8_cmp::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::simd::simd_i16x8_sat_arith::cranelift::dylib stdout ----
Running wast `tests/wast/spec/proposals/simd/simd_i16x8_sat_arith.wast`
thread 'wast::spec::simd::simd_i16x8_sat_arith::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::simd::simd_i32x4_arith2::cranelift::dylib stdout ----
Running wast `tests/wast/spec/proposals/simd/simd_i32x4_arith2.wast`
thread 'wast::spec::simd::simd_i32x4_arith2::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::simd::simd_i32x4_arith::cranelift::dylib stdout ----
Running wast `tests/wast/spec/proposals/simd/simd_i32x4_arith.wast`
thread 'wast::spec::simd::simd_i32x4_arith::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::simd::simd_i32x4_cmp::cranelift::dylib stdout ----
Running wast `tests/wast/spec/proposals/simd/simd_i32x4_cmp.wast`
thread 'wast::spec::simd::simd_i32x4_cmp::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::simd::simd_i32x4_dot_i16x8::cranelift::dylib stdout ----
Running wast `tests/wast/spec/proposals/simd/simd_i32x4_dot_i16x8.wast`
thread 'wast::spec::simd::simd_i32x4_dot_i16x8::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::simd::simd_i32x4_trunc_sat_f32x4::cranelift::dylib stdout ----
Running wast `tests/wast/spec/proposals/simd/simd_i32x4_trunc_sat_f32x4.wast`
thread 'wast::spec::simd::simd_i32x4_trunc_sat_f32x4::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::simd::simd_i64x2_arith2::cranelift::dylib stdout ----
Running wast `tests/wast/spec/proposals/simd/simd_i64x2_arith2.wast`
thread 'wast::spec::simd::simd_i64x2_arith2::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::simd::simd_i64x2_arith::cranelift::dylib stdout ----
Running wast `tests/wast/spec/proposals/simd/simd_i64x2_arith.wast`
thread 'wast::spec::simd::simd_i64x2_arith::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::simd::simd_i64x2_cmp::cranelift::dylib stdout ----
Running wast `tests/wast/spec/proposals/simd/simd_i64x2_cmp.wast`
thread 'wast::spec::simd::simd_i64x2_cmp::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::simd::simd_i8x16_arith::cranelift::dylib stdout ----
Running wast `tests/wast/spec/proposals/simd/simd_i8x16_arith.wast`
thread 'wast::spec::simd::simd_i8x16_arith::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::simd::simd_i8x16_cmp::cranelift::dylib stdout ----
Running wast `tests/wast/spec/proposals/simd/simd_i8x16_cmp.wast`
thread 'wast::spec::simd::simd_i8x16_cmp::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::simd::simd_i8x16_sat_arith::cranelift::dylib stdout ----
Running wast `tests/wast/spec/proposals/simd/simd_i8x16_sat_arith.wast`
thread 'wast::spec::simd::simd_i8x16_sat_arith::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::simd::simd_lane::cranelift::dylib stdout ----
Running wast `tests/wast/spec/proposals/simd/simd_lane.wast`
thread 'wast::spec::simd::simd_lane::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::simd::simd_load16_lane::cranelift::dylib stdout ----
Running wast `tests/wast/spec/proposals/simd/simd_load16_lane.wast`
thread 'wast::spec::simd::simd_load16_lane::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::simd::simd_load32_lane::cranelift::dylib stdout ----
Running wast `tests/wast/spec/proposals/simd/simd_load32_lane.wast`
thread 'wast::spec::simd::simd_load32_lane::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::simd::simd_load64_lane::cranelift::dylib stdout ----
Running wast `tests/wast/spec/proposals/simd/simd_load64_lane.wast`
thread 'wast::spec::simd::simd_load64_lane::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::simd::simd_load8_lane::cranelift::dylib stdout ----
Running wast `tests/wast/spec/proposals/simd/simd_load8_lane.wast`
thread 'wast::spec::simd::simd_load8_lane::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::simd::simd_load::cranelift::dylib stdout ----
Running wast `tests/wast/spec/proposals/simd/simd_load.wast`
thread 'wast::spec::simd::simd_load::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::simd::simd_load_extend::cranelift::dylib stdout ----
Running wast `tests/wast/spec/proposals/simd/simd_load_extend.wast`
thread 'wast::spec::simd::simd_load_extend::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::simd::simd_load_splat::cranelift::dylib stdout ----
Running wast `tests/wast/spec/proposals/simd/simd_load_splat.wast`
thread 'wast::spec::simd::simd_load_splat::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::simd::simd_load_zero::cranelift::dylib stdout ----
Running wast `tests/wast/spec/proposals/simd/simd_load_zero.wast`
thread 'wast::spec::simd::simd_load_zero::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::simd::simd_splat::cranelift::dylib stdout ----
Running wast `tests/wast/spec/proposals/simd/simd_splat.wast`
thread 'wast::spec::simd::simd_splat::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::simd::simd_store16_lane::cranelift::dylib stdout ----
Running wast `tests/wast/spec/proposals/simd/simd_store16_lane.wast`
thread 'wast::spec::simd::simd_store16_lane::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::simd::simd_store32_lane::cranelift::dylib stdout ----
Running wast `tests/wast/spec/proposals/simd/simd_store32_lane.wast`
thread 'wast::spec::simd::simd_store32_lane::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::simd::simd_store64_lane::cranelift::dylib stdout ----
Running wast `tests/wast/spec/proposals/simd/simd_store64_lane.wast`
thread 'wast::spec::simd::simd_store64_lane::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::simd::simd_store8_lane::cranelift::dylib stdout ----
Running wast `tests/wast/spec/proposals/simd/simd_store8_lane.wast`
thread 'wast::spec::simd::simd_store8_lane::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::simd::simd_store::cranelift::dylib stdout ----
Running wast `tests/wast/spec/proposals/simd/simd_store.wast`
thread 'wast::spec::simd::simd_store::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::stack::cranelift::dylib stdout ----
Running wast `tests/wast/spec/stack.wast`
thread 'wast::spec::stack::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::start::cranelift::dylib stdout ----
Running wast `tests/wast/spec/start.wast`
thread 'wast::spec::start::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::store::cranelift::dylib stdout ----
Running wast `tests/wast/spec/store.wast`
thread 'wast::spec::store::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::switch::cranelift::dylib stdout ----
Running wast `tests/wast/spec/switch.wast`
thread 'wast::spec::switch::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::table::cranelift::dylib stdout ----
Running wast `tests/wast/spec/table.wast`
thread 'wast::spec::table::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::table_copy::cranelift::dylib stdout ----
Running wast `tests/wast/spec/table_copy.wast`
thread 'wast::spec::table_copy::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::table_fill::cranelift::dylib stdout ----
Running wast `tests/wast/spec/table_fill.wast`
thread 'wast::spec::table_fill::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::table_get::cranelift::dylib stdout ----
Running wast `tests/wast/spec/table_get.wast`
thread 'wast::spec::table_get::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::table_grow::cranelift::dylib stdout ----
Running wast `tests/wast/spec/table_grow.wast`
thread 'wast::spec::table_grow::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::table_init::cranelift::dylib stdout ----
Running wast `tests/wast/spec/table_init.wast`
thread 'wast::spec::table_init::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::table_set::cranelift::dylib stdout ----
Running wast `tests/wast/spec/table_set.wast`
thread 'wast::spec::table_set::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::table_size::cranelift::dylib stdout ----
Running wast `tests/wast/spec/table_size.wast`
thread 'wast::spec::table_size::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::table_sub::cranelift::dylib stdout ----
Running wast `tests/wast/spec/table-sub.wast`
thread 'wast::spec::table_sub::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::token::cranelift::dylib stdout ----
Running wast `tests/wast/spec/token.wast`
thread 'wast::spec::token::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::traps::cranelift::dylib stdout ----
Running wast `tests/wast/spec/traps.wast`
thread 'wast::spec::traps::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::unreachable::cranelift::dylib stdout ----
Running wast `tests/wast/spec/unreachable.wast`
thread 'wast::spec::unreachable::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::unreached_invalid::cranelift::dylib stdout ----
Running wast `tests/wast/spec/unreached-invalid.wast`
thread 'wast::spec::unreached_invalid::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::unwind::cranelift::dylib stdout ----
Running wast `tests/wast/spec/unwind.wast`
thread 'wast::spec::unwind::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::utf8_custom_section_id::cranelift::dylib stdout ----
Running wast `tests/wast/spec/utf8-custom-section-id.wast`
thread 'wast::spec::utf8_custom_section_id::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::utf8_import_field::cranelift::dylib stdout ----
Running wast `tests/wast/spec/utf8-import-field.wast`
thread 'wast::spec::utf8_import_field::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::utf8_import_module::cranelift::dylib stdout ----
Running wast `tests/wast/spec/utf8-import-module.wast`
thread 'wast::spec::utf8_import_module::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::spec::utf8_invalid_encoding::cranelift::dylib stdout ----
Running wast `tests/wast/spec/utf8-invalid-encoding.wast`
thread 'wast::spec::utf8_invalid_encoding::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::wasmer::call_indirect_spilled_stack::cranelift::dylib stdout ----
Running wast `tests/wast/wasmer/call-indirect-spilled-stack.wast`
thread 'wast::wasmer::call_indirect_spilled_stack::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::wasmer::fac::cranelift::dylib stdout ----
Running wast `tests/wast/wasmer/fac.wast`
thread 'wast::wasmer::fac::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::wasmer::int_extend_garbage::cranelift::dylib stdout ----
Running wast `tests/wast/wasmer/int-extend-garbage.wast`
thread 'wast::wasmer::int_extend_garbage::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::wasmer::multiple_traps::cranelift::dylib stdout ----
Running wast `tests/wast/wasmer/multiple-traps.wast`
thread 'wast::wasmer::multiple_traps::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::wasmer::nan_canonicalization::cranelift::dylib stdout ----
Running wast `tests/wast/wasmer/nan-canonicalization.wast`
thread 'wast::wasmer::nan_canonicalization::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::wasmer::nan_canonicalization_issue_2159::cranelift::dylib stdout ----
Running wast `tests/wast/wasmer/nan-canonicalization-issue-2159.wast`
thread 'wast::wasmer::nan_canonicalization_issue_2159::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::wasmer::nan_canonicalization_issue_2347::cranelift::dylib stdout ----
Running wast `tests/wast/wasmer/nan-canonicalization-issue-2347.wast`
thread 'wast::wasmer::nan_canonicalization_issue_2347::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::wasmer::rotate_shift_overflow::cranelift::dylib stdout ----
Running wast `tests/wast/wasmer/rotate-shift-overflow.wast`
thread 'wast::wasmer::rotate_shift_overflow::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::wasmer::stack_overflow::cranelift::dylib stdout ----
Running wast `tests/wast/wasmer/stack-overflow.wast`
thread 'wast::wasmer::stack_overflow::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17

---- wast::wasmer::stack_overflow_sret::cranelift::dylib stdout ----
Running wast `tests/wast/wasmer/stack-overflow-sret.wast`
thread 'wast::wasmer::stack_overflow_sret::cranelift::dylib' panicked at 'Need `gcc` installed in order to use `DylibEngine` when not cross-compiling', lib/engine-dylib/src/engine.rs:212:17


failures:
    imports::dynamic_function::cranelift::dylib
    imports::dynamic_function_with_env::cranelift::dylib
    imports::dynamic_function_with_env_wasmer_env_init_works::cranelift::dylib
    imports::instance_local_memory_lifetime::cranelift::dylib
    imports::multi_use_host_fn_manages_memory_correctly::cranelift::dylib
    imports::static_function::cranelift::dylib
    imports::static_function_that_fails::cranelift::dylib
    imports::static_function_with_env::cranelift::dylib
    imports::static_function_with_results::cranelift::dylib
    metering::complex_loop::cranelift::dylib
    metering::loop_once::cranelift::dylib
    metering::loop_twice::cranelift::dylib
    metering::metering_fail::cranelift::dylib
    metering::metering_ok::cranelift::dylib
    middlewares::middleware_basic::cranelift::dylib
    middlewares::middleware_chain_order_1::cranelift::dylib
    middlewares::middleware_chain_order_2::cranelift::dylib
    middlewares::middleware_multi_to_one::cranelift::dylib
    middlewares::middleware_one_to_multi::cranelift::dylib
    native_functions::dynamic_host_function_with_env::cranelift::dylib
    native_functions::dynamic_host_function_without_env::cranelift::dylib
    native_functions::native_function_works_for_wasm::cranelift::dylib
    native_functions::native_function_works_for_wasm_function_manyparams::cranelift::dylib
    native_functions::native_function_works_for_wasm_function_manyparams_dynamic::cranelift::dylib
    native_functions::native_host_function_closure_panics::cranelift::dylib
    native_functions::native_with_env_host_function_closure_panics::cranelift::dylib
    native_functions::non_native_functions_and_closures_with_no_env_work::cranelift::dylib
    native_functions::static_host_function_with_env::cranelift::dylib
    native_functions::static_host_function_without_env::cranelift::dylib
    serialize::test_deserialize::cranelift::dylib
    serialize::test_serialize::cranelift::dylib
    traps::mismatched_arguments::cranelift::dylib
    traps::present_after_module_drop::cranelift::dylib
    traps::rust_panic_import::cranelift::dylib
    traps::rust_panic_start_function::cranelift::dylib
    traps::test_trap_return::cranelift::dylib
    traps::trap_start_function_import::cranelift::dylib
    wasi::wasitests::snapshot1::fd_append::cranelift::dylib
    wasi::wasitests::snapshot1::fd_sync::cranelift::dylib
    wasi::wasitests::snapshot1::file_metadata::cranelift::dylib
    wasi::wasitests::snapshot1::fs_sandbox_test::cranelift::dylib
    wasi::wasitests::snapshot1::fseek::cranelift::dylib
    wasi::wasitests::snapshot1::hello::cranelift::dylib
    wasi::wasitests::snapshot1::isatty::cranelift::dylib
    wasi::wasitests::snapshot1::mapdir::cranelift::dylib
    wasi::wasitests::snapshot1::mapdir_with_leading_slash::cranelift::dylib
    wasi::wasitests::snapshot1::path_link::cranelift::dylib
    wasi::wasitests::snapshot1::path_rename::cranelift::dylib
    wasi::wasitests::snapshot1::path_symlink::cranelift::dylib
    wasi::wasitests::snapshot1::pipe_reverse::cranelift::dylib
    wasi::wasitests::snapshot1::quine::cranelift::dylib
    wasi::wasitests::snapshot1::unix_open_special_files::cranelift::dylib
    wasi::wasitests::snapshot1::wasi_sees_virtual_root::cranelift::dylib
    wasi::wasitests::unstable::close_preopen_fd::cranelift::dylib
    wasi::wasitests::unstable::envvar::cranelift::dylib
    wasi::wasitests::unstable::fd_allocate::cranelift::dylib
    wasi::wasitests::unstable::fd_append::cranelift::dylib
    wasi::wasitests::unstable::fd_pread::cranelift::dylib
    wasi::wasitests::unstable::fd_read::cranelift::dylib
    wasi::wasitests::unstable::fd_sync::cranelift::dylib
    wasi::wasitests::unstable::file_metadata::cranelift::dylib
    wasi::wasitests::unstable::fs_sandbox_test::cranelift::dylib
    wasi::wasitests::unstable::fseek::cranelift::dylib
    wasi::wasitests::unstable::hello::cranelift::dylib
    wasi::wasitests::unstable::isatty::cranelift::dylib
    wasi::wasitests::unstable::mapdir::cranelift::dylib
    wasi::wasitests::unstable::mapdir_with_leading_slash::cranelift::dylib
    wasi::wasitests::unstable::path_link::cranelift::dylib
    wasi::wasitests::unstable::path_rename::cranelift::dylib
    wasi::wasitests::unstable::path_symlink::cranelift::dylib
    wasi::wasitests::unstable::pipe_reverse::cranelift::dylib
    wasi::wasitests::unstable::quine::cranelift::dylib
    wasi::wasitests::unstable::unix_open_special_files::cranelift::dylib
    wasi::wasitests::unstable::wasi_sees_virtual_root::cranelift::dylib
    wast::spec::address::cranelift::dylib
    wast::spec::align::cranelift::dylib
    wast::spec::binary::cranelift::dylib
    wast::spec::binary_leb128::cranelift::dylib
    wast::spec::block::cranelift::dylib
    wast::spec::br::cranelift::dylib
    wast::spec::br_if::cranelift::dylib
    wast::spec::br_table::cranelift::dylib
    wast::spec::call::cranelift::dylib
    wast::spec::call_indirect::cranelift::dylib
    wast::spec::comments::cranelift::dylib
    wast::spec::conversions::cranelift::dylib
    wast::spec::custom::cranelift::dylib
    wast::spec::data::cranelift::dylib
    wast::spec::elem::cranelift::dylib
    wast::spec::endianness::cranelift::dylib
    wast::spec::exports::cranelift::dylib
    wast::spec::f32::cranelift::dylib
    wast::spec::f32_bitwise::cranelift::dylib
    wast::spec::f32_cmp::cranelift::dylib
    wast::spec::f64::cranelift::dylib
    wast::spec::f64_bitwise::cranelift::dylib
    wast::spec::f64_cmp::cranelift::dylib
    wast::spec::fac::cranelift::dylib
    wast::spec::float_exprs::cranelift::dylib
    wast::spec::float_literals::cranelift::dylib
    wast::spec::float_memory::cranelift::dylib
    wast::spec::float_misc::cranelift::dylib
    wast::spec::forward::cranelift::dylib
    wast::spec::func::cranelift::dylib
    wast::spec::func_ptrs::cranelift::dylib
    wast::spec::global::cranelift::dylib
    wast::spec::i32::cranelift::dylib
    wast::spec::i64::cranelift::dylib
    wast::spec::imports::cranelift::dylib
    wast::spec::inline_module::cranelift::dylib
    wast::spec::int_exprs::cranelift::dylib
    wast::spec::int_literals::cranelift::dylib
    wast::spec::labels::cranelift::dylib
    wast::spec::left_to_right::cranelift::dylib
    wast::spec::load::cranelift::dylib
    wast::spec::local_get::cranelift::dylib
    wast::spec::local_set::cranelift::dylib
    wast::spec::local_tee::cranelift::dylib
    wast::spec::memory::cranelift::dylib
    wast::spec::memory_copy::cranelift::dylib
    wast::spec::memory_fill::cranelift::dylib
    wast::spec::memory_grow::cranelift::dylib
    wast::spec::memory_init::cranelift::dylib
    wast::spec::memory_redundancy::cranelift::dylib
    wast::spec::memory_size::cranelift::dylib
    wast::spec::memory_trap::cranelift::dylib
    wast::spec::multi_value::binary::cranelift::dylib
    wast::spec::multi_value::block::cranelift::dylib
    wast::spec::multi_value::br::cranelift::dylib
    wast::spec::multi_value::call::cranelift::dylib
    wast::spec::multi_value::call_indirect::cranelift::dylib
    wast::spec::multi_value::fac::cranelift::dylib
    wast::spec::multi_value::func::cranelift::dylib
    wast::spec::multi_value::r#if::cranelift::dylib
    wast::spec::multi_value::r#loop::cranelift::dylib
    wast::spec::multi_value::r#type::cranelift::dylib
    wast::spec::names::cranelift::dylib
    wast::spec::nop::cranelift::dylib
    wast::spec::r#const::cranelift::dylib
    wast::spec::r#if::cranelift::dylib
    wast::spec::r#loop::cranelift::dylib
    wast::spec::r#return::cranelift::dylib
    wast::spec::r#type::cranelift::dylib
    wast::spec::ref_func::cranelift::dylib
    wast::spec::ref_is_null::cranelift::dylib
    wast::spec::ref_null::cranelift::dylib
    wast::spec::select::cranelift::dylib
    wast::spec::simd::simd_address::cranelift::dylib
    wast::spec::simd::simd_align::cranelift::dylib
    wast::spec::simd::simd_bit_shift::cranelift::dylib
    wast::spec::simd::simd_bitwise::cranelift::dylib
    wast::spec::simd::simd_const::cranelift::dylib
    wast::spec::simd::simd_f32x4::cranelift::dylib
    wast::spec::simd::simd_f32x4_arith::cranelift::dylib
    wast::spec::simd::simd_f32x4_cmp::cranelift::dylib
    wast::spec::simd::simd_f32x4_pmin_pmax::cranelift::dylib
    wast::spec::simd::simd_f32x4_rounding::cranelift::dylib
    wast::spec::simd::simd_f64x2::cranelift::dylib
    wast::spec::simd::simd_f64x2_arith::cranelift::dylib
    wast::spec::simd::simd_f64x2_cmp::cranelift::dylib
    wast::spec::simd::simd_f64x2_pmin_pmax::cranelift::dylib
    wast::spec::simd::simd_f64x2_rounding::cranelift::dylib
    wast::spec::simd::simd_i16x8_arith2::cranelift::dylib
    wast::spec::simd::simd_i16x8_arith::cranelift::dylib
    wast::spec::simd::simd_i16x8_cmp::cranelift::dylib
    wast::spec::simd::simd_i16x8_sat_arith::cranelift::dylib
    wast::spec::simd::simd_i32x4_arith2::cranelift::dylib
    wast::spec::simd::simd_i32x4_arith::cranelift::dylib
    wast::spec::simd::simd_i32x4_cmp::cranelift::dylib
    wast::spec::simd::simd_i32x4_dot_i16x8::cranelift::dylib
    wast::spec::simd::simd_i32x4_trunc_sat_f32x4::cranelift::dylib
    wast::spec::simd::simd_i64x2_arith2::cranelift::dylib
    wast::spec::simd::simd_i64x2_arith::cranelift::dylib
    wast::spec::simd::simd_i64x2_cmp::cranelift::dylib
    wast::spec::simd::simd_i8x16_arith::cranelift::dylib
    wast::spec::simd::simd_i8x16_cmp::cranelift::dylib
    wast::spec::simd::simd_i8x16_sat_arith::cranelift::dylib
    wast::spec::simd::simd_lane::cranelift::dylib
    wast::spec::simd::simd_load16_lane::cranelift::dylib
    wast::spec::simd::simd_load32_lane::cranelift::dylib
    wast::spec::simd::simd_load64_lane::cranelift::dylib
    wast::spec::simd::simd_load8_lane::cranelift::dylib
    wast::spec::simd::simd_load::cranelift::dylib
    wast::spec::simd::simd_load_extend::cranelift::dylib
    wast::spec::simd::simd_load_splat::cranelift::dylib
    wast::spec::simd::simd_load_zero::cranelift::dylib
    wast::spec::simd::simd_splat::cranelift::dylib
    wast::spec::simd::simd_store16_lane::cranelift::dylib
    wast::spec::simd::simd_store32_lane::cranelift::dylib
    wast::spec::simd::simd_store64_lane::cranelift::dylib
    wast::spec::simd::simd_store8_lane::cranelift::dylib
    wast::spec::simd::simd_store::cranelift::dylib
    wast::spec::stack::cranelift::dylib
    wast::spec::start::cranelift::dylib
    wast::spec::store::cranelift::dylib
    wast::spec::switch::cranelift::dylib
    wast::spec::table::cranelift::dylib
    wast::spec::table_copy::cranelift::dylib
    wast::spec::table_fill::cranelift::dylib
    wast::spec::table_get::cranelift::dylib
    wast::spec::table_grow::cranelift::dylib
    wast::spec::table_init::cranelift::dylib
    wast::spec::table_set::cranelift::dylib
    wast::spec::table_size::cranelift::dylib
    wast::spec::table_sub::cranelift::dylib
    wast::spec::token::cranelift::dylib
    wast::spec::traps::cranelift::dylib
    wast::spec::unreachable::cranelift::dylib
    wast::spec::unreached_invalid::cranelift::dylib
    wast::spec::unwind::cranelift::dylib
    wast::spec::utf8_custom_section_id::cranelift::dylib
    wast::spec::utf8_import_field::cranelift::dylib
    wast::spec::utf8_import_module::cranelift::dylib
    wast::spec::utf8_invalid_encoding::cranelift::dylib
    wast::wasmer::call_indirect_spilled_stack::cranelift::dylib
    wast::wasmer::fac::cranelift::dylib
    wast::wasmer::int_extend_garbage::cranelift::dylib
    wast::wasmer::multiple_traps::cranelift::dylib
    wast::wasmer::nan_canonicalization::cranelift::dylib
    wast::wasmer::nan_canonicalization_issue_2159::cranelift::dylib
    wast::wasmer::nan_canonicalization_issue_2347::cranelift::dylib
    wast::wasmer::rotate_shift_overflow::cranelift::dylib
    wast::wasmer::stack_overflow::cranelift::dylib
    wast::wasmer::stack_overflow_sret::cranelift::dylib

test result: FAILED(B. 226 passed; 224 failed; 70 ignored; 0 measured; 0 filtered out; finished in 1.19s

error: test failed, to rerun pass '--test compilers'
builder for '/nix/store/b47g9c2bn4vca5l6w6n8k6p3hc5y4vj7-wasmer-2.0.0.drv' failed with exit code 101
error: build of '/nix/store/b47g9c2bn4vca5l6w6n8k6p3hc5y4vj7-wasmer-2.0.0.drv' failed
```
### Notify maintainers

@Br1ght0ne @SCOTT-HAMILTON

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 20.4.0, macOS 11.3.1`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.15`
 - channels(andg): `"nixpkgs-21.11pre317232.0e575a459e4"`
 - nixpkgs: `/Users/andg/.nix-defexpr/channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- wasmer
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/138538
