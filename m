From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nix: 2.3.16 -> 2.4
Date: Tue, 02 Nov 2021 20:39:10 +0000
Message-ID: <144197.c958148866@nixpkgs.nixlore.dev>
In-Reply-To: <144197@nixpkgs.nixlore.dev>
References: <144197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144197#issuecomment-958148866
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@symphorien If this helps:
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/pj2lymz87ga6ilckm8b2g97yhy3kiwrv-source
source root is source
Executing cargoSetupPostUnpackHook
unpacking source archive /nix/store/7c6bh0bf825a6hk52hlk54j1ql5k1mia-nix-du-0.4.0-vendor.tar.gz
Finished cargoSetupPostUnpackHook
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
Executing cargoSetupPostPatchHook
Validating consistency between /private/tmp/nix-build-nix-du-0.4.0.drv-0/source//Cargo.lock and /private/tmp/nix-build-nix-du-0.4.0.drv-0
Finished cargoSetupPostPatchHook
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
@nix { "action": "setPhase", "phase": "buildPhase" }
building
Executing cargoBuildHook
++ env CC_x86_64-apple-darwin=/nix/store/mc3wc45mhv836fs8dnjw4rfm7pj7gljl-clang-wrapper-7.1.0/bin/cc CXX_x86_64-apple-darwin=/nix/store/m
   Compiling libc v0.2.106
   Compiling proc-macro2 v1.0.32
   Compiling autocfg v1.0.1
   Compiling unicode-xid v0.2.2
   Compiling cfg-if v1.0.0
   Compiling syn v1.0.81
   Compiling ppv-lite86 v0.2.15
   Compiling serde v1.0.130
   Compiling proc-macro-hack v0.5.19
   Compiling siphasher v0.3.7
   Compiling unicode-width v0.1.9
   Compiling hashbrown v0.11.2
   Compiling memchr v2.4.1
   Compiling palette v0.6.0
   Compiling pkg-config v0.3.22
   Compiling cc v1.0.71
   Compiling vec_map v0.8.2
   Compiling strsim v0.8.0
   Compiling bitflags v1.3.2
   Compiling fixedbitset v0.4.0
   Compiling same-file v1.0.6
   Compiling ansi_term v0.11.0
   Compiling humansize v1.1.1
   Compiling human-size v0.4.1
   Compiling num-traits v0.2.14
   Compiling indexmap v1.7.0
   Compiling phf_shared v0.9.0
   Compiling walkdir v2.3.2
   Compiling nix-du v0.4.0 (/private/tmp/nix-build-nix-du-0.4.0.drv-0/source)
   Compiling getrandom v0.2.3
   Compiling term_size v0.3.2
   Compiling atty v0.2.14
   Compiling quote v1.0.10
   Compiling rand_core v0.6.3
   Compiling textwrap v0.11.0
   Compiling petgraph v0.6.0
   Compiling rand_chacha v0.3.1
   Compiling clap v2.33.3
   Compiling approx v0.5.0
   Compiling toml v0.5.8
   Compiling rand v0.8.4
   Compiling find-crate v0.6.3
   Compiling phf_generator v0.9.1
   Compiling phf_macros v0.9.0
   Compiling enum-map-derive v0.6.0
   Compiling palette_derive v0.6.0
   Compiling enum-map v1.1.1
   Compiling phf v0.9.0
    Finished release [optimized] target(s) in 28.37s
Executing cargoInstallPostBuildHook
Finished cargoInstallPostBuildHook
Finished cargoBuildHook
@nix { "action": "setPhase", "phase": "checkPhase" }
running tests
Executing cargoCheckHook
++ cargo test -j 4 --release --target x86_64-apple-darwin --frozen -- --test-threads=4
   Compiling cfg-if v1.0.0
   Compiling siphasher v0.3.7
   Compiling hashbrown v0.11.2
   Compiling ppv-lite86 v0.2.15
   Compiling unicode-width v0.1.9
   Compiling regex-syntax v0.6.25
   Compiling vec_map v0.8.2
   Compiling bitflags v1.3.2
   Compiling same-file v1.0.6
   Compiling fixedbitset v0.4.0
   Compiling ansi_term v0.11.0
   Compiling strsim v0.8.0
   Compiling human-size v0.4.1
   Compiling humansize v1.1.1
   Compiling cli_test_dir v0.1.7
   Compiling phf_shared v0.9.0
   Compiling walkdir v2.3.2
   Compiling libc v0.2.106
   Compiling memchr v2.4.1
   Compiling num-traits v0.2.14
   Compiling indexmap v1.7.0
   Compiling getrandom v0.2.3
   Compiling term_size v0.3.2
   Compiling atty v0.2.14
   Compiling aho-corasick v0.7.18
   Compiling approx v0.5.0
   Compiling petgraph v0.6.0
   Compiling textwrap v0.11.0
   Compiling rand_core v0.6.3
   Compiling clap v2.33.3
   Compiling regex v1.5.4
   Compiling rand_chacha v0.3.1
   Compiling enum-map v1.1.1
   Compiling rand v0.8.4
   Compiling phf v0.9.0
   Compiling palette v0.6.0
   Compiling nix-du v0.4.0 (/private/tmp/nix-build-nix-du-0.4.0.drv-0/source)
warning: dereferencing a null pointer
  --> src/bindings.rs:28:19
   |
28 |         unsafe { &(*(::std::ptr::null::<path_t>())).path as *const _ as usize },
   |                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ this code causes undefined behavior when executed
   |
   = note: `#[warn(deref_nullptr)]` on by default

warning: dereferencing a null pointer
  --> src/bindings.rs:38:19
   |
38 |         unsafe { &(*(::std::ptr::null::<path_t>())).size as *const _ as usize },
   |                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ this code causes undefined behavior when executed

warning: dereferencing a null pointer
  --> src/bindings.rs:48:19
   |
48 |         unsafe { &(*(::std::ptr::null::<path_t>())).is_root as *const _ as usize },
   |                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ this code causes undefined behavior when executed

warning: `nix-du` (bin "nix-du" test) generated 3 warnings
    Finished release [optimized] target(s) in 33.16s
     Running unittests (target/x86_64-apple-darwin/release/deps/nix_du-40f8f6aa2a4648de)

running 6 tests
test bindings::bindgen_test_layout_path_t ... ok
test reduction::tests::check_merge_transient_roots ... ok
test reduction::tests::check_condense ... ok
test reduction::tests::check_keep ... ok
test reduction::tests::check_keep_reachable ... ok
test reduction::tests::invariants ... ok

test result: ok. 6 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.18s

     Running tests/common.rs (target/x86_64-apple-darwin/release/deps/common-936cb8a19bfc7418)

running 15 tests
warning: creating directory '/homeless-shelter': Read-only file system
these 2 derivations will be built:
  /private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-tests/autodetect_un_optimised/0/nixstor
  /private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-tests/autodetect_un_optimised/0/nixstor
building '/private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-tests/autodetect_un_optimised/0
sandbox-exec: sandbox_apply: Operation not permitted
error: builder for '/private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-tests/autodetect_un_o
error: 1 dependencies of derivation '/private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-test
test autodetect_un_optimised ... FAILED
warning: creating directory '/homeless-shelter': Read-only file system
these 2 derivations will be built:
  /private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-tests/autodetect_optimised/1/nixstore/s
  /private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-tests/autodetect_optimised/1/nixstore/s
building '/private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-tests/autodetect_optimised/1/ni
sandbox-exec: sandbox_apply: Operation not permitted
error: builder for '/private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-tests/autodetect_opti
error: 1 dependencies of derivation '/private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-test
warning: creating directory '/homeless-shelter': Read-only file system
these 4 derivations will be built:
  /private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-tests/filter_number_root_kept/3/nixstor
  /private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-tests/filter_number_root_kept/3/nixstor
  /private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-tests/filter_number_root_kept/3/nixstor
  /private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-tests/filter_number_root_kept/3/nixstor
building '/private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-tests/filter_number_root_kept/3
x1j03vz59lvd7l-baz.drv'...
sandbox-exec: sandbox_apply: Operation not permitted
error: builder for '/private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-tests/filter_number_r
error: 1 dependencies of derivation '/private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-test
error: 1 dependencies of derivation '/private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-test
warning: creating directory '/homeless-shelter': Read-only file system
these 4 derivations will be built:
  /private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-tests/filter_number_non_root/2/test fil
nixstore/store/m7cjk8s6klkmjkfmr10bwapfmsw30yjv-f.drv
  /private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-tests/filter_number_non_root/2/nixstore
  /private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-tests/filter_number_non_root/2/nixstore
  /private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-tests/filter_number_non_root/2/nixstore
building '/private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-tests/filter_number_non_root/2/
sandbox-exec: sandbox_apply: Operation not permitted
error: builder for '/private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-tests/filter_number_n
error: 1 dependencies of derivation '/private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-test
error: 1 dependencies of derivation '/private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-test
error: 1 dependencies of derivation '/private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-test
test filter_number_non_root ... FAILED
warning: creating directory '/homeless-shelter': Read-only file system
these 4 derivations will be built:
  /private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-tests/filter_size_root_kept/7/nixstore/
  /private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-tests/filter_size_root_kept/7/nixstore/
  /private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-tests/filter_size_root_kept/7/nixstore/
  /private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-tests/filter_size_root_kept/7/nixstore/
building '/private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-tests/filter_size_root_kept/7/n
sandbox-exec: sandbox_apply: Operation not permitted
error: builder for '/private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-tests/filter_size_roo
error: 1 dependencies of derivation '/private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-test
error: 1 dependencies of derivation '/private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-test
test filter_size_root_kept ... FAILED
warning: creating directory '/homeless-shelter': Read-only file system
these 4 derivations will be built:
  /private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-tests/filter_size_root_not_kept/6/nixst
  /private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-tests/filter_size_root_not_kept/6/nixst
  /private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-tests/filter_size_root_not_kept/6/nixst
  /private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-tests/filter_size_root_not_kept/6/nixst
building '/private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-tests/filter_size_root_not_kept
sandbox-exec: sandbox_apply: Operation not permitted
error: builder for '/private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-tests/filter_size_roo
error: 1 dependencies of derivation '/private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-test
error: 1 dependencies of derivation '/private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-test
test filter_size_root_not_kept ... FAILED
warning: creating directory '/homeless-shelter': Read-only file system
these 4 derivations will be built:
  /private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-tests/filter_size_non_root/5/nixstore/s
  /private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-tests/filter_size_non_root/5/nixstore/s
  /private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-tests/filter_size_non_root/5/nixstore/s
  /private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-tests/filter_size_non_root/5/nixstore/s
building '/private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-tests/filter_size_non_root/5/ni
sandbox-exec: sandbox_apply: Operation not permitted
error: builder for '/private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-tests/filter_size_non
error: 1 dependencies of derivation '/private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-test
error: 1 dependencies of derivation '/private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-test
error: 1 dependencies of derivation '/private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-test
test filter_size_non_root ... FAILED
warning: creating directory '/homeless-shelter': Read-only file system
these 4 derivations will be built:
  /private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-tests/filter_number_root_not_kept/4/nix
  /private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-tests/filter_number_root_not_kept/4/nix
  /private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-tests/filter_number_root_not_kept/4/nix
  /private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-tests/filter_number_root_not_kept/4/nix
building '/private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-tests/filter_number_root_not_ke
sandbox-exec: sandbox_apply: Operation not permitted
error: builder for '/private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-tests/filter_number_r
error: 1 dependencies of derivation '/private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-test
error: 1 dependencies of derivation '/private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-test
test filter_number_root_not_kept ... FAILED
warning: creating directory '/homeless-shelter': Read-only file system
these 2 derivations will be built:
  /private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-tests/k2_1/8/nixstore/store/9igw9bk91ky
  /private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-tests/k2_1/8/nixstore/store/dvzpcr3gix7
building '/private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-tests/k2_1/8/nixstore/store/9ig
sandbox-exec: sandbox_apply: Operation not permitted
error: builder for '/private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-tests/k2_1/8/nixstore
error: 1 dependencies of derivation '/private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-test
test k2_1 ... FAILED
warning: creating directory '/homeless-shelter': Read-only file system
these 2 derivations will be built:
  /private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-tests/optimise/11/nixstore/store/msbd64
  /private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-tests/optimise/11/nixstore/store/na199l
building '/private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-tests/optimise/11/nixstore/stor
sandbox-exec: sandbox_apply: Operation not permitted
error: builder for '/private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-tests/optimise/11/nix
error: 1 dependencies of derivation '/private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-test
test optimise ... FAILED
warning: creating directory '/homeless-shelter': Read-only file system
this derivation will be built:
  /private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-tests/keep_both/9/nixstore/store/hkq4yd
building '/private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-tests/keep_both/9/nixstore/stor
sandbox-exec: sandbox_apply: Operation not permitted
error: builder for '/private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-tests/keep_both/9/nix
warning: creating directory '/homeless-shelter': Read-only file system
these 2 derivations will be built:
  /private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-tests/keep_outputs/10/nixstore/store/zs
  /private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-tests/keep_outputs/10/nixstore/store/m1
building '/private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-tests/keep_outputs/10/nixstore/
sandbox-exec: sandbox_apply: Operation not permitted
error: builder for '/private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-tests/keep_outputs/10
error: 1 dependencies of derivation '/private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-test
test keep_both ... FAILED
test keep_outputs ... FAILED
warning: creating directory '/homeless-shelter': Read-only file system
these 2 derivations will be built:
  /private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-tests/rooted_lazy/12/nixstore/store/fwc
  /private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-tests/rooted_lazy/12/nixstore/store/ikv
building '/private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-tests/rooted_lazy/12/nixstore/s
sandbox-exec: sandbox_apply: Operation not permitted
error: builder for '/private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-tests/rooted_lazy/12/
error: 1 dependencies of derivation '/private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-test
test rooted_lazy ... FAILED
warning: creating directory '/homeless-shelter': Read-only file system
these 2 derivations will be built:
  /private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-tests/rooted_simple/13/nixstore/store/z
  /private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-tests/rooted_simple/13/nixstore/store/y
building '/private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-tests/rooted_simple/13/nixstore
sandbox-exec: sandbox_apply: Operation not permitted
error: builder for '/private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-tests/rooted_simple/1
error: 1 dependencies of derivation '/private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-test
test rooted_simple ... FAILED
warning: creating directory '/homeless-shelter': Read-only file system
these 4 derivations will be built:
  /private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-tests/simple/14/nixstore/store/95dqni9i
  /private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-tests/simple/14/nixstore/store/b00dyfxi
  /private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-tests/simple/14/nixstore/store/z59w183a
  /private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-tests/simple/14/nixstore/store/65c350f7
building '/private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-tests/simple/14/nixstore/store/
sandbox-exec: sandbox_apply: Operation not permitted
error: builder for '/private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-tests/simple/14/nixst
error: 1 dependencies of derivation '/private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-test
error: 1 dependencies of derivation '/private/tmp/nix-build-nix-du-0.4.0.drv-0/source/target/x86_64-apple-darwin/release/integration-test
test simple ... FAILED

failures:

---- autodetect_un_optimised stdout ----
Derivation: with import /private/tmp/nix-build-nix-du-0.4.0.drv-0/source/tests/nix/template.nix;
    rec {
     coucou = mkNode "coucou" [foo]; foo = mkNode "foo" []; bar = mkNode "bar" [];
}
Building coucou
thread 'autodetect_un_optimised' panicked at 'expected command to succeed, got exit status: 100', /private/tmp/nix-build-nix-du-0.4.0.drv
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- autodetect_optimised stdout ----
Derivation: with import /private/tmp/nix-build-nix-du-0.4.0.drv-0/source/tests/nix/template.nix;
    rec {
     coucou = mkNode "coucou" [foo]; foo = mkNode "foo" []; bar = mkNode "bar" [];
}
Building coucou
thread 'autodetect_optimised' panicked at 'expected command to succeed, got exit status: 100', /private/tmp/nix-build-nix-du-0.4.0.drv-0/

---- filter_number_root_kept stdout ----
Derivation: with import /private/tmp/nix-build-nix-du-0.4.0.drv-0/source/tests/nix/template.nix;
    rec {
     coucou = mkNode "coucou" [mux foo]; foo = mkNode "foo" [baz]; bar = mkNode "bar" [foo]; baz = mkNode "baz" []; mux = mkNode "mux" [b
}
Building coucou
thread 'filter_number_root_kept' panicked at 'expected command to succeed, got exit status: 100', /private/tmp/nix-build-nix-du-0.4.0.drv

---- filter_number_non_root stdout ----
Derivation: with import /private/tmp/nix-build-nix-du-0.4.0.drv-0/source/tests/nix/template.nix;
    rec {
     a = mkNode "a" [d]; b = mkNode "b" [d]; c = mkNode "c" [e]; d = mkNode "d" [e]; e = mkNode "e" [f]; f = mkNode "f" [];
}
Building a
thread 'filter_number_non_root' panicked at 'expected command to succeed, got exit status: 100', /private/tmp/nix-build-nix-du-0.4.0.drv-

---- filter_size_root_kept stdout ----
Derivation: with import /private/tmp/nix-build-nix-du-0.4.0.drv-0/source/tests/nix/template.nix;
    rec {
     coucou = mkNode "coucou" [mux foo]; foo = mkNode "foo" [baz]; bar = mkNode "bar" [foo]; baz = mkNode "baz" []; mux = mkNode "mux" [b
}
Building coucou
thread 'filter_size_root_kept' panicked at 'expected command to succeed, got exit status: 100', /private/tmp/nix-build-nix-du-0.4.0.drv-0

---- filter_size_root_not_kept stdout ----
Derivation: with import /private/tmp/nix-build-nix-du-0.4.0.drv-0/source/tests/nix/template.nix;
    rec {
     coucou = mkNode "coucou" [mux foo]; foo = mkNode "foo" [baz]; bar = mkNode "bar" [foo]; baz = mkNode "baz" []; mux = mkNode "mux" [b
}
Building coucou
thread 'filter_size_root_not_kept' panicked at 'expected command to succeed, got exit status: 100', /private/tmp/nix-build-nix-du-0.4.0.d

---- filter_size_non_root stdout ----
Derivation: with import /private/tmp/nix-build-nix-du-0.4.0.drv-0/source/tests/nix/template.nix;
    rec {
     a = mkNode "a" [d]; b = mkNode "b" [d]; c = mkNode "c" [e]; d = mkNode "d" [e]; e = mkNode "e" [f]; f = mkNode "f" [];
}
Building a
thread 'filter_size_non_root' panicked at 'expected command to succeed, got exit status: 100', /private/tmp/nix-build-nix-du-0.4.0.drv-0/

---- filter_number_root_not_kept stdout ----
Derivation: with import /private/tmp/nix-build-nix-du-0.4.0.drv-0/source/tests/nix/template.nix;
    rec {
     coucou = mkNode "coucou" [mux foo]; foo = mkNode "foo" [baz]; bar = mkNode "bar" [foo]; baz = mkNode "baz" []; mux = mkNode "mux" [b
}
Building coucou
thread 'filter_number_root_not_kept' panicked at 'expected command to succeed, got exit status: 100', /private/tmp/nix-build-nix-du-0.4.0

---- k2_1 stdout ----
Derivation: with import /private/tmp/nix-build-nix-du-0.4.0.drv-0/source/tests/nix/template.nix;
    rec {
     coucou = mkNode "coucou" [foo]; foo = mkNode "foo" []; bar = mkNode "bar" [foo];
}
Building coucou
thread 'k2_1' panicked at 'expected command to succeed, got exit status: 100', /private/tmp/nix-build-nix-du-0.4.0.drv-0/nix-du-0.4.0-ven

---- optimise stdout ----
Derivation: with import /private/tmp/nix-build-nix-du-0.4.0.drv-0/source/tests/nix/template.nix;
    rec {
     coucou = mkNode "coucou" [foo]; foo = mkNode "foo" []; bar = mkNode "bar" []; blih = mkNode "blih" [];
}
Building coucou
thread 'optimise' panicked at 'expected command to succeed, got exit status: 100', /private/tmp/nix-build-nix-du-0.4.0.drv-0/nix-du-0.4.0

---- keep_both stdout ----
Derivation: with import /private/tmp/nix-build-nix-du-0.4.0.drv-0/source/tests/nix/template.nix;
    rec {
     foo = mkNode "foo" [];
}
Building foo
thread 'keep_both' panicked at 'expected command to succeed, got exit status: 100', /private/tmp/nix-build-nix-du-0.4.0.drv-0/nix-du-0.4.

---- keep_outputs stdout ----
Derivation: with import /private/tmp/nix-build-nix-du-0.4.0.drv-0/source/tests/nix/template.nix;
    rec {
     foo = mkNode "foo" [bar]; bar = mkNode "bar" [];
}
Building foo
thread 'keep_outputs' panicked at 'expected command to succeed, got exit status: 100', /private/tmp/nix-build-nix-du-0.4.0.drv-0/nix-du-0

---- rooted_lazy stdout ----
Derivation: with import /private/tmp/nix-build-nix-du-0.4.0.drv-0/source/tests/nix/template.nix;
    rec {
     coucou = mkNode "coucou" [foo]; foo = mkNode "foo" []; bar = mkNode "bar" [];
}
Building coucou
thread 'rooted_lazy' panicked at 'expected command to succeed, got exit status: 100', /private/tmp/nix-build-nix-du-0.4.0.drv-0/nix-du-0.

---- rooted_simple stdout ----
Derivation: with import /private/tmp/nix-build-nix-du-0.4.0.drv-0/source/tests/nix/template.nix;
    rec {
     a = mkNode "a" [b]; b = mkNode "b" []; c = mkNode "c" [h d]; d = mkNode "d" [f e]; e = mkNode "e" [g j]; f = mkNode "f" [g]; g = mkN
}
Building a
thread 'rooted_simple' panicked at 'expected command to succeed, got exit status: 100', /private/tmp/nix-build-nix-du-0.4.0.drv-0/nix-du-

---- simple stdout ----
Derivation: with import /private/tmp/nix-build-nix-du-0.4.0.drv-0/source/tests/nix/template.nix;
    rec {
     coucou = mkNode "coucou" [mux foo]; foo = mkNode "foo" [baz]; bar = mkNode "bar" [foo]; baz = mkNode "baz" []; mux = mkNode "mux" [b
}
Building coucou
thread 'simple' panicked at 'expected command to succeed, got exit status: 100', /private/tmp/nix-build-nix-du-0.4.0.drv-0/nix-du-0.4.0-v


failures:
    autodetect_optimised
    autodetect_un_optimised
    filter_number_non_root
    filter_number_root_kept
    filter_number_root_not_kept
    filter_size_non_root
    filter_size_root_kept
    filter_size_root_not_kept
    k2_1
    keep_both
    keep_outputs
    optimise
    rooted_lazy
    rooted_simple
    simple

test result: FAILED. 0 passed; 15 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.87s

error: test failed, to rerun pass '--test common'
```
