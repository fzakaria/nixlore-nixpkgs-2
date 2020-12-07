From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cargo-geiger fails check phase
Date: Mon, 07 Dec 2020 06:43:10 +0000
Message-ID: <106142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106142
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The package cargo-geiger (`nixos.cargo-geiger`) fails its check phase:

cargo-geiger build log
```
building '/nix/store/zvmdg13xh5l8m0jis15hq5bl3if8kvfn-cargo-geiger-0.9.1.drv'...
unpacking sources
unpacking source archive /nix/store/p4rp41s4nn0w6x5q9nqfmfxg9pz25ab0-source
source root is source
unpacking source archive /nix/store/f2xdslc0c78f9hmsimkk6apvrgcwzwq4-cargo-geiger-0.9.1-vendor.tar.gz
patching sources
applying patch /nix/store/k6wjzqfyx71npjj3llvayqygd6q0qm4p-cargo-lock.patch
patching file Cargo.lock
Validating consistency between /build/source/Cargo.lock and /build/cargo-geiger-0.9.1-vendor.tar.gz/Cargo.lock
configuring
building
++ env CC_x86_64-unknown-linux-gnu=/nix/store/6q38wnxcr2lnqzqm6qy9jwqgr2zrbnv0-gcc-wrapper-9.3.0/bin/cc CXX_x86_64-unknown-linux-gnu=/nix/store/6q38wnxcr2lnqzqm6qy9jwqgr2zrbnv0-gcc-wrapper-9.3.0/bin/c++ CC_x86_64-unknown-linux-gnu=/nix/store/6q38wnxcr2lnqzqm6qy9jwqgr2zrbnv0-gcc-wrapper-9.3.0/bin/cc CXX_x86_64-unknown-linux-gnu=/nix/store/6q38wnxcr2lnqzqm6qy9jwqgr2zrbnv0-gcc-wrapper-9.3.0/bin/c++ cargo build -j 4 --release --target x86_64-unknown-linux-gnu --frozen
   Compiling libc v0.2.66
   Compiling proc-macro2 v1.0.8
   Compiling cfg-if v0.1.10
   Compiling pkg-config v0.3.17
   Compiling syn v1.0.14
   Compiling unicode-xid v0.2.0
   Compiling autocfg v1.0.0
   Compiling serde v1.0.104
   Compiling lazy_static v1.4.0
   Compiling memchr v2.3.0
   Compiling log v0.4.8
   Compiling bitflags v1.2.1
   Compiling smallvec v1.2.0
   Compiling matches v0.1.8
   Compiling getrandom v0.1.14
   Compiling autocfg v0.1.7
   Compiling ryu v1.0.2
   Compiling failure_derive v0.1.6
   Compiling semver-parser v0.7.0
   Compiling regex-syntax v0.6.13
   Compiling rustc-demangle v0.1.16
   Compiling ppv-lite86 v0.2.6
   Compiling openssl-probe v0.1.2
   Compiling percent-encoding v2.1.0
   Compiling curl v0.4.25
   Compiling typenum v1.11.2
   Compiling itoa v0.4.5
   Compiling foreign-types-shared v0.1.1
   Compiling crc32fast v1.2.0
   Compiling unicode-width v0.1.7
   Compiling openssl v0.10.27
   Compiling utf8parse v0.1.1
   Compiling quick-error v1.2.3
   Compiling adler32 v1.0.4
   Compiling fnv v1.0.6
   Compiling same-file v1.0.6
   Compiling vec_map v0.8.1
   Compiling termcolor v1.1.0
   Compiling strsim v0.8.0
   Compiling remove_dir_all v0.5.2
   Compiling ansi_term v0.11.0
   Compiling hex v0.3.2
   Compiling lazycell v1.2.1
   Compiling rustc-workspace-hack v1.0.0
   Compiling bytesize v1.0.0
   Compiling glob v0.3.0
   Compiling home v0.5.3
   Compiling fixedbitset v0.2.0
   Compiling shell-escape v0.1.4
   Compiling opener v0.4.1
   Compiling hex v0.4.0
   Compiling pico-args v0.3.1
   Compiling indexmap v1.3.1
   Compiling thread_local v1.0.1
   Compiling crossbeam-utils v0.6.6
   Compiling unicode-bidi v0.3.4
   Compiling unicode-normalization v0.1.12
   Compiling crossbeam-utils v0.7.0
   Compiling c2-chacha v0.2.3
   Compiling foreign-types v0.3.2
   Compiling textwrap v0.11.0
   Compiling vte v0.3.3
   Compiling humantime v1.3.0
   Compiling miniz_oxide v0.3.5
   Compiling walkdir v2.3.1
   Compiling idna v0.2.0
   Compiling strip-ansi-escapes v0.1.0
   Compiling jobserver v0.1.19
   Compiling quote v1.0.2
   Compiling socket2 v0.3.11
   Compiling atty v0.2.14
   Compiling filetime v0.2.8
   Compiling termios v0.3.1
   Compiling clicolors-control v1.0.1
   Compiling num_cpus v1.12.0
   Compiling fs2 v0.4.3
   Compiling aho-corasick v0.7.7
   Compiling bstr v0.2.10
   Compiling url v2.1.1
   Compiling sized-chunks v0.3.1
   Compiling cc v1.0.50
   Compiling petgraph v0.5.0
   Compiling rand_core v0.5.1
   Compiling clap v2.33.0
   Compiling colored v1.9.2
   Compiling tar v0.4.26
   Compiling regex v1.3.3
   Compiling crossbeam-channel v0.4.0
   Compiling openssl-sys v0.9.54
   Compiling libz-sys v1.0.25
   Compiling libnghttp2-sys v0.1.2
   Compiling libssh2-sys v0.2.14
   Compiling backtrace-sys v0.1.32
   Compiling curl-sys v0.4.25
   Compiling libgit2-sys v0.9.2
   Compiling rand_chacha v0.2.1
   Compiling geiger v0.4.3 (/build/source/geiger)
   Compiling globset v0.4.4
   Compiling env_logger v0.7.1
   Compiling console v0.9.2
   Compiling synstructure v0.12.3
   Compiling serde_derive v1.0.104
   Compiling rand v0.7.3
   Compiling ignore v0.4.11
   Compiling tempfile v3.1.0
   Compiling serde_json v1.0.45
   Compiling toml v0.5.6
   Compiling cargo-platform v0.1.0
   Compiling serde_ignored v0.1.1
   Compiling semver v0.9.0
   Compiling crypto-hash v0.3.4
   Compiling rustc_version v0.2.3
   Compiling flate2 v1.0.13
   Compiling im-rc v13.0.0
   Compiling backtrace v0.3.43
   Compiling failure v0.1.6
   Compiling rustfix v0.4.6
   Compiling crates-io v0.29.0
   Compiling git2 v0.10.2
   Compiling git2-curl v0.11.0
   Compiling cargo v0.41.0
   Compiling cargo-geiger v0.9.1 (/build/source/cargo-geiger)
    Finished release [optimized] target(s) in 5m 04s
running tests
/build/source
   Compiling libc v0.2.66
   Compiling proc-macro2 v1.0.8
   Compiling cfg-if v0.1.10
   Compiling unicode-xid v0.2.0
   Compiling syn v1.0.14
   Compiling pkg-config v0.3.17
   Compiling autocfg v1.0.0
   Compiling serde v1.0.104
   Compiling lazy_static v1.4.0
   Compiling memchr v2.3.0
   Compiling log v0.4.8
   Compiling ryu v1.0.2
   Compiling semver-parser v0.7.0
   Compiling bitflags v1.2.1
   Compiling regex-syntax v0.6.13
   Compiling matches v0.1.8
   Compiling itoa v0.4.5
   Compiling smallvec v1.2.0
   Compiling getrandom v0.1.14
   Compiling rustc-demangle v0.1.16
   Compiling failure_derive v0.1.6
   Compiling autocfg v0.1.7
   Compiling unicode-width v0.1.7
   Compiling percent-encoding v2.1.0
   Compiling typenum v1.11.2
   Compiling openssl-probe v0.1.2
   Compiling ppv-lite86 v0.2.6
   Compiling curl v0.4.25
   Compiling openssl v0.10.27
   Compiling crc32fast v1.2.0
   Compiling foreign-types-shared v0.1.1
   Compiling adler32 v1.0.4
   Compiling fnv v1.0.6
   Compiling quick-error v1.2.3
   Compiling same-file v1.0.6
   Compiling utf8parse v0.1.1
   Compiling linked-hash-map v0.5.2
   Compiling hex v0.3.2
   Compiling vec_map v0.8.1
   Compiling termcolor v1.1.0
   Compiling escargot v0.5.0
   Compiling doc-comment v0.3.1
   Compiling remove_dir_all v0.5.2
   Compiling strsim v0.8.0
   Compiling predicates-core v1.0.0
   Compiling ansi_term v0.11.0
   Compiling difference v2.0.0
   Compiling fixedbitset v0.2.0
   Compiling bytesize v1.0.0
   Compiling dtoa v0.4.5
   Compiling glob v0.3.0
   Compiling home v0.5.3
   Compiling hex v0.4.0
   Compiling opener v0.4.1
   Compiling treeline v0.1.0
   Compiling rustc-workspace-hack v1.0.0
   Compiling lazycell v1.2.1
   Compiling shell-escape v0.1.4
   Compiling pico-args v0.3.1
   Compiling thread_local v1.0.1
   Compiling crossbeam-utils v0.6.6
   Compiling indexmap v1.3.1
   Compiling unicode-bidi v0.3.4
   Compiling unicode-normalization v0.1.12
   Compiling textwrap v0.11.0
   Compiling crossbeam-utils v0.7.0
   Compiling c2-chacha v0.2.3
   Compiling foreign-types v0.3.2
   Compiling miniz_oxide v0.3.5
   Compiling humantime v1.3.0
   Compiling walkdir v2.3.1
   Compiling vte v0.3.3
   Compiling yaml-rust v0.4.3
   Compiling predicates v1.0.2
   Compiling predicates-tree v1.0.0
   Compiling idna v0.2.0
   Compiling strip-ansi-escapes v0.1.0
   Compiling quote v1.0.2
   Compiling jobserver v0.1.19
   Compiling socket2 v0.3.11
   Compiling atty v0.2.14
   Compiling clicolors-control v1.0.1
   Compiling termios v0.3.1
   Compiling filetime v0.2.8
   Compiling num_cpus v1.12.0
   Compiling fs2 v0.4.3
   Compiling aho-corasick v0.7.7
   Compiling bstr v0.2.10
   Compiling sized-chunks v0.3.1
   Compiling url v2.1.1
   Compiling cc v1.0.50
   Compiling rand_core v0.5.1
   Compiling clap v2.33.0
   Compiling colored v1.9.2
   Compiling tar v0.4.26
   Compiling petgraph v0.5.0
   Compiling crossbeam-channel v0.4.0
   Compiling regex v1.3.3
   Compiling rand_chacha v0.2.1
   Compiling openssl-sys v0.9.54
   Compiling libz-sys v1.0.25
   Compiling libnghttp2-sys v0.1.2
   Compiling backtrace-sys v0.1.32
   Compiling libssh2-sys v0.2.14
   Compiling curl-sys v0.4.25
   Compiling libgit2-sys v0.9.2
   Compiling synstructure v0.12.3
   Compiling geiger v0.4.3 (/build/source/geiger)
   Compiling rand v0.7.3
   Compiling console v0.9.2
   Compiling globset v0.4.4
   Compiling env_logger v0.7.1
   Compiling serde_derive v1.0.104
   Compiling ignore v0.4.11
   Compiling tempfile v3.1.0
   Compiling crypto-hash v0.3.4
   Compiling flate2 v1.0.13
   Compiling backtrace v0.3.43
   Compiling failure v0.1.6
   Compiling better-panic v0.2.0
   Compiling semver v0.9.0
   Compiling serde_json v1.0.45
   Compiling toml v0.5.6
   Compiling serde_ignored v0.1.1
   Compiling cargo-platform v0.1.0
   Compiling serde_yaml v0.8.11
   Compiling rustc_version v0.2.3
   Compiling rustfix v0.4.6
   Compiling insta v0.13.1
   Compiling crates-io v0.29.0
   Compiling im-rc v13.0.0
   Compiling rstest v0.5.3
   Compiling assert_cmd v0.12.0
   Compiling git2 v0.10.2
   Compiling git2-curl v0.11.0
   Compiling cargo v0.41.0
   Compiling cargo-geiger v0.9.1 (/build/source/cargo-geiger)
    Finished test [unoptimized + debuginfo] target(s) in 1m 57s
     Running target/debug/deps/cargo_geiger-686e4faf1e8873ef

running 0 tests

test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out

     Running target/debug/deps/mod-2742cfa8ff9e4d59

running 4 tests
test test_package::case_5 ... ok
Backtrace (most recent call first):
Backtrace (most recent call first):
Backtrace (most recent call first):
  File "<unknown>", line 0, in core::panicking::panic
  File "/build/rustc-1.48.0-src/library/core/src/mem/mod.rs", line 658, in core::mem::uninitialized
  File "/build/cargo-geiger-0.9.1-vendor.tar.gz/linked-hash-map/src/lib.rs", line 174, in linked_hash_map::LinkedHashMap<K,V,S>::ensure_guard_node
    self.head = Box::into_raw(Box::new(mem::uninitialized()));
  File "/build/cargo-geiger-0.9.1-vendor.tar.gz/linked-hash-map/src/lib.rs", line 304, in linked_hash_map::LinkedHashMap<K,V,S>::insert
    self.ensure_guard_node();
  File "/build/cargo-geiger-0.9.1-vendor.tar.gz/serde_yaml/src/ser.rs  File "", line 359, in <serde_yaml::ser::SerializeStruct as serde::ser::SerializeStruct>::serialize_field
<unknown>", line 0, in core::panicking::panic
  File "/build/rustc-1.48.0-src/library/core/src/mem/mod.rs", line 658, in core::mem::uninitialized
  File "/build/cargo-geiger-0.9.1-vendor.tar.gz/linked-hash-map/src/lib.rs", line 174, in linked_hash_map::LinkedHashMap<K,V,S>::ensure_guard_node
    self.head = Box::into_raw(Box::new(mem::uninitialized()));
  File "/build/cargo-geiger-0.9.1-vendor.tar.gz/linked-hash-map/src/lib.rs", line 304, in linked_hash_map::LinkedHashMap<K,V,S>::insert
    self.hash.insert(to_yaml(key)?, to_yaml(value)?);
  File "/build/cargo-geiger-0.9.1-vendor.tar.gz/insta/src/snapshot.rs", line 72, in insta::snapshot::_IMPL_SERIALIZE_FOR_MetaData::<impl serde::ser::Serialize for insta::snapshot::MetaData>::serialize
    #[derive(Debug, Default, Serialize, Deserialize, Clone)]
  File "/build/cargo-geiger-0.9.1-vendor.tar.gz/serde/src/ser/impls.rs", line 390, in serde::ser::impls::<impl serde::ser::Serialize for &T>::serialize
    self.ensure_guard_node();
  File "<unknown>", line 0, in core::panicking::panic
  File "/build/rustc-1.48.0-src/library/core/src/mem/mod.rs", line 658, in core::mem::uninitialized
  File "/build/cargo-geiger-0.9.1-vendor.tar.gz/serde_yaml/src/ser.rs", line 359, in ile "/build/cargo-geiger-0.9.1-vendor.tar.gz/linked-hash-map/src/lib.rs", line 174, in linked_hash_map::LinkedHashMap<K,V,S>::ensure_guard_node
32m<serde_yaml::ser::SerializeStruct as serde::ser::SerializeStruct>::serialize_field
    (**self).serialize(serializer)
  File "/build/cargo-geiger-0.9.1-vendor.tar.gz/serde_yaml/src/ser.rs", line 448, in serde_yaml::ser::to_yaml
    self.head = Box::into_raw(Box::new(mem::uninitialized()));
  File "/build/cargo-geiger-0.9.1-vendor.tar.gz/linked-hash-map/src/lib.rs", line 304, in linked_hash_map::LinkedHashMap<K,V,S>::insert
    self.hash.insert(to_yaml(key)?, to_yaml(value)?);
  File "/build/cargo-geiger-0.9.1-vendor.tar.gz/insta/src/snapshot.rs", line 72, in insta::snapshot::_IMPL_SERIALIZE_FOR_MetaData::<impl serde::ser::Serialize for insta::snapshot::MetaData>::serialize
    #[derive(Debug, Default, Serialize, Deserialize, Clone)]
      File "self.ensure_guard_node();
4  File "/build/cargo-geiger-0.9.1-vendor.tar.gz/serde_yaml/src/ser.rs", line 359, in <serde_yaml::ser::SerializeStruct as serde::ser::SerializeStruct>::serialize_field
elem.serialize(Serializer)
m/build/cargo-geiger-0.9.1-vendor.tar.gz/serde/src/ser/impls.rs", line 390, in serde::ser::impls::<impl serde::ser::Serialize for &T>::serialize
  File "/build/cargo-geiger-0.9.1-vendor.tar.gz/serde_yaml/src/ser.rs", line 394, in serde_yaml::ser::to_writer
    self.hash.insert(to_yaml(key)?, to_yaml(value)?);
  File "/build/cargo-geiger-0.9.1-vendor.tar.gz/insta/src/snapshot.rs", line 72, in insta::snapshot::_IMPL_SERIALIZE_FOR_MetaData::<impl serde::ser::Serialize for insta::snapshot::MetaData>::serialize
    #[derive(Debug, Default, Serialize, Deserialize, Clone)]
    ile "2m    let doc = to_yaml(value)?;
4m/build/cargo-geiger-0.9.1-vendor.tar.gz/serde/src/ser/impls.rs", line 390, in serde::ser::impls::<impl serde::ser::Serialize for &T>::serialize
  File "/build/cargo-geiger-0.9.1-vendor.tar.gz/insta/src/snapshot.rs", line 237, in insta::snapshot::Snapshot::save
    serde_yaml::to_writer(&mut f, &self.metadata)?;
  File "/build/cargo-geiger-0.9.1-vendor.tar.gz/insta/src/runtime.rs", line 763, in insta::runtime::update_snapshots
    (**self).serialize(serializer)
  File "/build/cargo-geiger-0.9.1-vendor.tar.gz/serde_yaml/src/ser.rs", line 448, in serde_yaml::ser::to_yaml
    elem.serialize(Serializer)
  File "/build/cargo-geiger-0.9.1-vendor.tar.gz/serde_yaml/src/ser.rs", line 394, in serde_yaml::ser::to_writer
    new.save(&new_path)?;
  File "/build/cargo-geiger-0.9.1-vendor.tar.gz/insta/src/runtime.rs", line 886, in insta::runtime::assert_snapshot
    let doc = to_yaml(value)?;
  File "/build/cargo-geiger-0.9.1-vendor.tar.gz/insta/src/snapshot.rs", line 237, in insta::snapshot::Snapshot::save
    serde_yaml::to_writer(&mut f, &self.metadata)?;
  File "/build/cargo-geiger-0.9.1-vendor.tar.gz/insta/src/runtime.rs", line 763, in insta::runtime::update_snapshots
    update_snapshots(
  File "cargo-geiger/tests/mod.rs", line 48, in mod::test_package
  File "cargo-geiger/tests/mod.rs", line 12, in mod::test_package::case_7
  File "cargo-geiger/tests/mod.rs", line 12, in mod::test_package::case_7::{{closure}}
  File "/build/rustc-1.48.0-src/library/core/src/ops/function.rs", line 227, in core::ops::function::FnOnce::call_once
  File "<unknown>", line 0, in test::__rust_begin_short_backtrace
  File "<unknown>", line 0, in test::run_test_in_process
  File "<unknown>", line 0, in std::sys_common::backtrace::__rust_begin_short_backtrace
  File "<unknown>", line 0, in core::ops::function::FnOnce::call_once{{vtable.shim}}
  File "<unknown>", line 0, in std::sys::unix::thread::Thread::new::thread_start
  File "<unknown>", line 0, in start_thread
  File "<unknown>", line 0, in __GI___clone
  File "<unknown>", line     elf).serialize(serializer)
33m0, in new.save(&new_path)?;  File "m
<unknown>
/build/cargo-geiger-0.9.1-vendor.tar.gz/serde_yaml/src/ser.rs", line 448, in serde_yaml::ser::to_yaml
  File "
/build/cargo-geiger-0.9.1-vendor.tar.gz/insta/src/runtime.rs", line 886, in insta::runtime::assert_snapshot
The application panicked (crashed).
  attempted to leave type `linked_hash_map::Node<yaml::Yaml, yaml::Yaml>` uninitialized, which is invalid
in /build/rustc-1.48.0-src/library/core/src/mem/mod.rs, line 658
thread: test_package::case_7
test test_package::case_7 ... FAILED
    elem.serialize(Serializer)
  File "/build/cargo-geiger-0.9.1-vendor.tar.gz/serde_yaml/src/ser.rs", line 394, in serde_yaml::ser::to_writer
    let doc = to_yaml(value)?;
  File "    update_snapshots(
ile "4mcargo-geiger/tests/mod.rs", line 48, in mod::test_package
/build/cargo-geiger-0.9.1-vendor.tar.gz/insta/src/snapshot.rs  File "", line 237, in cargo-geiger/tests/mod.rs", line 12, in mod::test_package::case_4
minsta::snapshot::Snapshot::save
  File "cargo-geiger/tests/mod.rs", line 12, in mod::test_package::case_4::{{closure}}
  File "/build/rustc-1.48.0-src/library/core/src/ops/function.rs", line 227, in core::ops::function::FnOnce::call_once
  File "<unknown>", line 0, in test::__rust_begin_short_backtrace
  File "<unknown>", line 0, in test::run_test_in_process
  File "<unknown>", line 0, in std::sys_common::backtrace::__rust_begin_short_backtrace
  File "<unknown>", line 0, in core::ops::function::FnOnce::call_once{{vtable.shim}}
  File "4m<unknown>", line 0, in serde_yaml::to_writer(&mut f, &self.metadata)?;
36mstd::sys::unix::thread::Thread::new::thread_start
  File "/build/cargo-geiger-0.9.1-vendor.tar.gz/insta/src/runtime.rs", line 763, in insta::runtime::update_snapshots
  File "<unknown>", line 0, in start_thread
  File "<unknown>", line 0, in __GI___clone
  File "<unknown>", line 0, in <unknown>

The application panicked (crashed).
  attempted to leave type `linked_hash_map::Node<yaml::Yaml, yaml::Yaml>` uninitialized, which is invalid
in /build/rustc-1.48.0-src/library/core/src/mem/mod.rs, line 658
thread: test_package::case_4
test test_package::case_4 ... FAILED
    new.save(&new_path)?;
  File "/build/cargo-geiger-0.9.1-vendor.tar.gz/insta/src/runtime.rs", line 886, in insta::runtime::assert_snapshot
    update_snapshots(
  File "cargo-geiger/tests/mod.rs", line 48, in mod::test_package
  File "cargo-geiger/tests/mod.rs", line 12, in mod::test_package::case_1
  File "cargo-geiger/tests/mod.rs", line 12, in mod::test_package::case_1::{{closure}}
  File "/build/rustc-1.48.0-src/library/core/src/ops/function.rs", line 227, in core::ops::function::FnOnce::call_once
  File "<unknown>", line 0, in test::__rust_begin_short_backtrace
  File "<unknown>", line 0, in test::run_test_in_process
  File "<unknown>", line 0, in std::sys_common::backtrace::__rust_begin_short_backtrace
  File "<unknown>", line 0, in core::ops::function::FnOnce::call_once{{vtable.shim}}
  File "<unknown>", line 0, in std::sys::unix::thread::Thread::new::thread_start
  File "<unknown>", line 0, in start_thread
  File "<unknown>", line 0, in __GI___clone
  File "<unknown>", line 0, in <unknown>

The application panicked (crashed).
  attempted to leave type `linked_hash_map::Node<yaml::Yaml, yaml::Yaml>` uninitialized, which is invalid
in /build/rustc-1.48.0-src/library/core/src/mem/mod.rs, line 658
thread: test_package::case_1
test test_package::case_1 ... FAILED

failures:

---- test_package::case_7 stdout ----
-------------- TEST START --------------
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ Snapshot Differences ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Snapshot file: cargo-geiger/tests/snapshots/r#mod__test7_package_with_patched_dep.stderr.snap
Snapshot: test7_package_with_patched_dep.stderr
Source: cargo-geiger/tests/mod.rs:48
+new results
────────────────────────────────────────────────────────────────────────────────
stderr
────────────┬───────────────────────────────────────────────────────────────────
          1 │+thread 'main' panicked at 'attempted to zero-initialize type `sized_chunks::sized_chunk::Chunk<(core::package_id::PackageId, im_rc::OrdMap<core::package_id::PackageId, std::vec::Vec<core::dependency::Dependency>>)>`, which is invalid', /build/rustc-1.48.0-src/library/core/src/mem/mod.rs:622:9
          2 │+stack backtrace:
          3 │+   0:        0x1014526fd - <std::sys_common::backtrace::_print::DisplayBacktrace as core::fmt::Display>::fmt::hdfd7cbe3c22a382d
          4 │+   1:        0x10147590d - core::fmt::write::hfd0acc84e3122e26
          5 │+   2:        0x10144abb6 - std::io::Write::write_fmt::h70362421a727c697
          6 │+   3:        0x101439e0d - std::panicking::default_hook::{{closure}}::hb17ac2b00fdb308a
          7 │+   4:        0x101439b1a - std::panicking::default_hook::hb97334f111c003b0
          8 │+   5:        0x10143a40f - std::panicking::rust_panic_with_hook::h5a4ef7810dd643cf
          9 │+   6:        0x101452b19 - std::panicking::begin_panic_handler::{{closure}}::h37c729724da3612c
         10 │+   7:        0x10145285c - std::sys_common::backtrace::__rust_end_short_backtrace::h277c0362c2847d91
         11 │+   8:        0x10143a012 - rust_begin_unwind
         12 │+   9:        0x101474901 - core::panicking::panic_fmt::h5ca783f67fedb512
         13 │+  10:        0x10147484d - core::panicking::panic::h3f83bd096a68976b
         14 │+  11:        0x100c20b6f - core::mem::zeroed::h4673ac32c354b37c
         15 │+                               at /build/rustc-1.48.0-src/library/core/src/mem/mod.rs:622
         16 │+  12:        0x100c20b6f - sized_chunks::sized_chunk::Chunk<A,N>::new::h65037349c2f29637
         17 │+                               at /build/cargo-geiger-0.9.1-vendor.tar.gz/sized-chunks/src/sized_chunk.rs:143
         18 │+  13:        0x100898f22 - <im_rc::nodes::btree::Node<A> as core::default::Default>::default::h855b317e1d422282
         19 │+                               at /build/cargo-geiger-0.9.1-vendor.tar.gz/im-rc/./src/nodes/btree.rs:90
         20 │+  14:        0x10088363e - im_rc::nodes::btree::Node<A>::new::h25af1454fffbccfb
         21 │+                               at /build/cargo-geiger-0.9.1-vendor.tar.gz/im-rc/./src/nodes/btree.rs:114
         22 │+  15:        0x100aaddd2 - im_rc::ord::map::OrdMap<K,V>::new::h96ae138d4a250233
         23 │+                               at /build/cargo-geiger-0.9.1-vendor.tar.gz/im-rc/./src/ord/map.rs:173
         24 │+  16:        0x10082f53a - cargo::util::graph::Graph<N,E>::new::hb9738ef804bf0477
         25 │+                               at /build/cargo-geiger-0.9.1-vendor.tar.gz/cargo/src/cargo/util/graph.rs:14
         26 │+  17:        0x100988675 - cargo::core::resolver::encode::EncodableResolve::into_resolve::h4ff04dfd09ab2033
         27 │+                               at /build/cargo-geiger-0.9.1-vendor.tar.gz/cargo/src/cargo/core/resolver/encode.rs:260
         28 │+  18:        0x10069f5dd - cargo::ops::lockfile::load_pkg_lockfile::{{closure}}::h7cbcb0fd5e2b5918
         29 │+                               at /build/cargo-geiger-0.9.1-vendor.tar.gz/cargo/src/cargo/ops/lockfile.rs:25
         30 │+  19:        0x10069edd1 - cargo::ops::lockfile::load_pkg_lockfile::h9cd87f78eb51a0fa
         31 │+                               at /build/cargo-geiger-0.9.1-vendor.tar.gz/cargo/src/cargo/ops/lockfile.rs:22
         32 │+  20:        0x1001e7c12 - cargo_geiger::cli::resolve::hca427b3d5782b862
         33 │+                               at /build/source/cargo-geiger/src/cli.rs:238
         34 │+  21:        0x100224cdc - cargo_geiger::real_main::h2d68f3347e70254b
         35 │+                               at /build/source/cargo-geiger/src/main.rs:225
         36 │+  22:        0x100226012 - cargo_geiger::main::hf101e137caea9d2b
         37 │+                               at /build/source/cargo-geiger/src/main.rs:341
         38 │+  23:        0x1001f88cb - core::ops::function::FnOnce::call_once::h076c9c0111852e2f
         39 │+                               at /build/rustc-1.48.0-src/library/core/src/ops/function.rs:227
         40 │+  24:        0x10022166e - std::sys_common::backtrace::__rust_begin_short_backtrace::h54b636b9919bac0b
         41 │+                               at /build/rustc-1.48.0-src/library/std/src/sys_common/backtrace.rs:137
         42 │+  25:        0x1001d8bd1 - std::rt::lang_start::{{closure}}::hc9f26a2121468bd8
         43 │+                               at /build/rustc-1.48.0-src/library/std/src/rt.rs:66
         44 │+  26:        0x10143a7e4 - std::rt::lang_start_internal::h561b61be0d5a7c4c
         45 │+  27:        0x1001d8ba7 - std::rt::lang_start::h08d8e58991e31b4b
         46 │+                               at /build/rustc-1.48.0-src/library/std/src/rt.rs:65
         47 │+  28:        0x10022638a - main
         48 │+  29:     0x7ffff7e2edbd - __libc_start_main
         49 │+  30:        0x1001ce9da - _start
         50 │+  31:                0x0 - <unknown>
         51 │+
────────────┴───────────────────────────────────────────────────────────────────
To update snapshots run `cargo insta review`

---- test_package::case_4 stdout ----
-------------- TEST START --------------
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ Snapshot Differences ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Snapshot file: cargo-geiger/tests/snapshots/r#mod__test4_workspace_with_top_level_package.stderr.snap
Snapshot: test4_workspace_with_top_level_package.stderr
Source: cargo-geiger/tests/mod.rs:48
+new results
────────────────────────────────────────────────────────────────────────────────
stderr
────────────┬───────────────────────────────────────────────────────────────────
          1 │+thread 'main' panicked at 'attempted to zero-initialize type `sized_chunks::sized_chunk::Chunk<(core::package_id::PackageId, im_rc::OrdMap<core::package_id::PackageId, std::vec::Vec<core::dependency::Dependency>>)>`, which is invalid', /build/rustc-1.48.0-src/library/core/src/mem/mod.rs:622:9
          2 │+stack backtrace:
          3 │+   0:        0x1014526fd - <std::sys_common::backtrace::_print::DisplayBacktrace as core::fmt::Display>::fmt::hdfd7cbe3c22a382d
          4 │+   1:        0x10147590d - core::fmt::write::hfd0acc84e3122e26
          5 │+   2:        0x10144abb6 - std::io::Write::write_fmt::h70362421a727c697
          6 │+   3:        0x101439e0d - std::panicking::default_hook::{{closure}}::hb17ac2b00fdb308a
          7 │+   4:        0x101439b1a - std::panicking::default_hook::hb97334f111c003b0
          8 │+   5:        0x10143a40f - std::panicking::rust_panic_with_hook::h5a4ef7810dd643cf
          9 │+   6:        0x101452b19 - std::panicking::begin_panic_handler::{{closure}}::h37c729724da3612c
         10 │+   7:        0x10145285c - std::sys_common::backtrace::__rust_end_short_backtrace::h277c0362c2847d91
         11 │+   8:        0x10143a012 - rust_begin_unwind
         12 │+   9:        0x101474901 - core::panicking::panic_fmt::h5ca783f67fedb512
         13 │+  10:        0x10147484d - core::panicking::panic::h3f83bd096a68976b
         14 │+  11:        0x100c20b6f - core::mem::zeroed::h4673ac32c354b37c
         15 │+                               at /build/rustc-1.48.0-src/library/core/src/mem/mod.rs:622
         16 │+  12:        0x100c20b6f - sized_chunks::sized_chunk::Chunk<A,N>::new::h65037349c2f29637
         17 │+                               at /build/cargo-geiger-0.9.1-vendor.tar.gz/sized-chunks/src/sized_chunk.rs:143
         18 │+  13:        0x100898f22 - <im_rc::nodes::btree::Node<A> as core::default::Default>::default::h855b317e1d422282
         19 │+                               at /build/cargo-geiger-0.9.1-vendor.tar.gz/im-rc/./src/nodes/btree.rs:90
         20 │+  14:        0x10088363e - im_rc::nodes::btree::Node<A>::new::h25af1454fffbccfb
         21 │+                               at /build/cargo-geiger-0.9.1-vendor.tar.gz/im-rc/./src/nodes/btree.rs:114
         22 │+  15:        0x100aaddd2 - im_rc::ord::map::OrdMap<K,V>::new::h96ae138d4a250233
         23 │+                               at /build/cargo-geiger-0.9.1-vendor.tar.gz/im-rc/./src/ord/map.rs:173
         24 │+  16:        0x10082f53a - cargo::util::graph::Graph<N,E>::new::hb9738ef804bf0477
         25 │+                               at /build/cargo-geiger-0.9.1-vendor.tar.gz/cargo/src/cargo/util/graph.rs:14
         26 │+  17:        0x100988675 - cargo::core::resolver::encode::EncodableResolve::into_resolve::h4ff04dfd09ab2033
         27 │+                               at /build/cargo-geiger-0.9.1-vendor.tar.gz/cargo/src/cargo/core/resolver/encode.rs:260
         28 │+  18:        0x10069f5dd - cargo::ops::lockfile::load_pkg_lockfile::{{closure}}::h7cbcb0fd5e2b5918
         29 │+                               at /build/cargo-geiger-0.9.1-vendor.tar.gz/cargo/src/cargo/ops/lockfile.rs:25
         30 │+  19:        0x10069edd1 - cargo::ops::lockfile::load_pkg_lockfile::h9cd87f78eb51a0fa
         31 │+                               at /build/cargo-geiger-0.9.1-vendor.tar.gz/cargo/src/cargo/ops/lockfile.rs:22
         32 │+  20:        0x1001e7c12 - cargo_geiger::cli::resolve::hca427b3d5782b862
         33 │+                               at /build/source/cargo-geiger/src/cli.rs:238
         34 │+  21:        0x100224cdc - cargo_geiger::real_main::h2d68f3347e70254b
         35 │+                               at /build/source/cargo-geiger/src/main.rs:225
         36 │+  22:        0x100226012 - cargo_geiger::main::hf101e137caea9d2b
         37 │+                               at /build/source/cargo-geiger/src/main.rs:341
         38 │+  23:        0x1001f88cb - core::ops::function::FnOnce::call_once::h076c9c0111852e2f
         39 │+                               at /build/rustc-1.48.0-src/library/core/src/ops/function.rs:227
         40 │+  24:        0x10022166e - std::sys_common::backtrace::__rust_begin_short_backtrace::h54b636b9919bac0b
         41 │+                               at /build/rustc-1.48.0-src/library/std/src/sys_common/backtrace.rs:137
         42 │+  25:        0x1001d8bd1 - std::rt::lang_start::{{closure}}::hc9f26a2121468bd8
         43 │+                               at /build/rustc-1.48.0-src/library/std/src/rt.rs:66
         44 │+  26:        0x10143a7e4 - std::rt::lang_start_internal::h561b61be0d5a7c4c
         45 │+  27:        0x1001d8ba7 - std::rt::lang_start::h08d8e58991e31b4b
         46 │+                               at /build/rustc-1.48.0-src/library/std/src/rt.rs:65
         47 │+  28:        0x10022638a - main
         48 │+  29:     0x7ffff7e2edbd - __libc_start_main
         49 │+  30:        0x1001ce9da - _start
         50 │+  31:                0x0 - <unknown>
         51 │+
────────────┴───────────────────────────────────────────────────────────────────
To update snapshots run `cargo insta review`

---- test_package::case_1 stdout ----
-------------- TEST START --------------
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ Snapshot Differences ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Snapshot file: cargo-geiger/tests/snapshots/r#mod__test1_package_with_no_deps.stderr.snap
Snapshot: test1_package_with_no_deps.stderr
Source: cargo-geiger/tests/mod.rs:48
+new results
────────────────────────────────────────────────────────────────────────────────
stderr
────────────┬───────────────────────────────────────────────────────────────────
          1 │+thread 'main' panicked at 'attempted to zero-initialize type `sized_chunks::sized_chunk::Chunk<(core::package_id::PackageId, im_rc::OrdMap<core::package_id::PackageId, std::vec::Vec<core::dependency::Dependency>>)>`, which is invalid', /build/rustc-1.48.0-src/library/core/src/mem/mod.rs:622:9
          2 │+stack backtrace:
          3 │+   0:        0x1014526fd - <std::sys_common::backtrace::_print::DisplayBacktrace as core::fmt::Display>::fmt::hdfd7cbe3c22a382d
          4 │+   1:        0x10147590d - core::fmt::write::hfd0acc84e3122e26
          5 │+   2:        0x10144abb6 - std::io::Write::write_fmt::h70362421a727c697
          6 │+   3:        0x101439e0d - std::panicking::default_hook::{{closure}}::hb17ac2b00fdb308a
          7 │+   4:        0x101439b1a - std::panicking::default_hook::hb97334f111c003b0
          8 │+   5:        0x10143a40f - std::panicking::rust_panic_with_hook::h5a4ef7810dd643cf
          9 │+   6:        0x101452b19 - std::panicking::begin_panic_handler::{{closure}}::h37c729724da3612c
         10 │+   7:        0x10145285c - std::sys_common::backtrace::__rust_end_short_backtrace::h277c0362c2847d91
         11 │+   8:        0x10143a012 - rust_begin_unwind
         12 │+   9:        0x101474901 - core::panicking::panic_fmt::h5ca783f67fedb512
         13 │+  10:        0x10147484d - core::panicking::panic::h3f83bd096a68976b
         14 │+  11:        0x100c20b6f - core::mem::zeroed::h4673ac32c354b37c
         15 │+                               at /build/rustc-1.48.0-src/library/core/src/mem/mod.rs:622
         16 │+  12:        0x100c20b6f - sized_chunks::sized_chunk::Chunk<A,N>::new::h65037349c2f29637
         17 │+                               at /build/cargo-geiger-0.9.1-vendor.tar.gz/sized-chunks/src/sized_chunk.rs:143
         18 │+  13:        0x100898f22 - <im_rc::nodes::btree::Node<A> as core::default::Default>::default::h855b317e1d422282
         19 │+                               at /build/cargo-geiger-0.9.1-vendor.tar.gz/im-rc/./src/nodes/btree.rs:90
         20 │+  14:        0x10088363e - im_rc::nodes::btree::Node<A>::new::h25af1454fffbccfb
         21 │+                               at /build/cargo-geiger-0.9.1-vendor.tar.gz/im-rc/./src/nodes/btree.rs:114
         22 │+  15:        0x100aaddd2 - im_rc::ord::map::OrdMap<K,V>::new::h96ae138d4a250233
         23 │+                               at /build/cargo-geiger-0.9.1-vendor.tar.gz/im-rc/./src/ord/map.rs:173
         24 │+  16:        0x10082f53a - cargo::util::graph::Graph<N,E>::new::hb9738ef804bf0477
         25 │+                               at /build/cargo-geiger-0.9.1-vendor.tar.gz/cargo/src/cargo/util/graph.rs:14
         26 │+  17:        0x100988675 - cargo::core::resolver::encode::EncodableResolve::into_resolve::h4ff04dfd09ab2033
         27 │+                               at /build/cargo-geiger-0.9.1-vendor.tar.gz/cargo/src/cargo/core/resolver/encode.rs:260
         28 │+  18:        0x10069f5dd - cargo::ops::lockfile::load_pkg_lockfile::{{closure}}::h7cbcb0fd5e2b5918
         29 │+                               at /build/cargo-geiger-0.9.1-vendor.tar.gz/cargo/src/cargo/ops/lockfile.rs:25
         30 │+  19:        0x10069edd1 - cargo::ops::lockfile::load_pkg_lockfile::h9cd87f78eb51a0fa
         31 │+                               at /build/cargo-geiger-0.9.1-vendor.tar.gz/cargo/src/cargo/ops/lockfile.rs:22
         32 │+  20:        0x1001e7c12 - cargo_geiger::cli::resolve::hca427b3d5782b862
         33 │+                               at /build/source/cargo-geiger/src/cli.rs:238
         34 │+  21:        0x100224cdc - cargo_geiger::real_main::h2d68f3347e70254b
         35 │+                               at /build/source/cargo-geiger/src/main.rs:225
         36 │+  22:        0x100226012 - cargo_geiger::main::hf101e137caea9d2b
         37 │+                               at /build/source/cargo-geiger/src/main.rs:341
         38 │+  23:        0x1001f88cb - core::ops::function::FnOnce::call_once::h076c9c0111852e2f
         39 │+                               at /build/rustc-1.48.0-src/library/core/src/ops/function.rs:227
         40 │+  24:        0x10022166e - std::sys_common::backtrace::__rust_begin_short_backtrace::h54b636b9919bac0b
         41 │+                               at /build/rustc-1.48.0-src/library/std/src/sys_common/backtrace.rs:137
         42 │+  25:        0x1001d8bd1 - std::rt::lang_start::{{closure}}::hc9f26a2121468bd8
         43 │+                               at /build/rustc-1.48.0-src/library/std/src/rt.rs:66
         44 │+  26:        0x10143a7e4 - std::rt::lang_start_internal::h561b61be0d5a7c4c
         45 │+  27:        0x1001d8ba7 - std::rt::lang_start::h08d8e58991e31b4b
         46 │+                               at /build/rustc-1.48.0-src/library/std/src/rt.rs:65
         47 │+  28:        0x10022638a - main
         48 │+  29:     0x7ffff7e2edbd - __libc_start_main
         49 │+  30:        0x1001ce9da - _start
         50 │+  31:                0x0 - <unknown>
         51 │+
────────────┴───────────────────────────────────────────────────────────────────
To update snapshots run `cargo insta review`


failures:
    test_package::case_1
    test_package::case_4
    test_package::case_7

test result: FAILED. 1 passed; 3 failed; 0 ignored; 0 measured; 3 filtered out

error: test failed, to rerun pass '-p cargo-geiger --test mod'
builder for '/nix/store/zvmdg13xh5l8m0jis15hq5bl3if8kvfn-cargo-geiger-0.9.1.drv' failed with exit code 101
cannot build derivation '/nix/store/cphvk8mh3l7v2hdcya3yhw1rg7c635xh-c74d-Rust-env.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/l4awjar5y3dh77nhz6vsic0iig1va1n7-set-environment.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/qmcys7h6ip4aqzd9vi5gk11bi2ampg02-etc-profile.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/zsi95cbc5pbvsg4bp7g32ly9bvndk1y5-etc-zshenv.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/7yphvffcbq8d98xsfzhdz4ml2xj00z1a-unit-emacs.service.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/rkzgikpiq2x2ykjx4k05idz0vld6fp84-user-units.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/cqx56b5pzqb8qs1f2cfh229b0mvd0ybp-etc.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/fdzfcwydfgci36ck9whdmwffphszr2fg-nixos-system-dec4a-21.03pre256292.296793637b2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/fdzfcwydfgci36ck9whdmwffphszr2fg-nixos-system-dec4a-21.03pre256292.296793637b2.drv' failed
```
**Notify maintainers**
@evanjs

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.75-hardened, NixOS, 21.03pre254279.6f0c00907bb (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.9`
 - channels(root): `"nixos-21.03pre256292.296793637b2"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: [cargo-geiger]
# a list of nixos modules affected by the problem
module: []
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/106142
