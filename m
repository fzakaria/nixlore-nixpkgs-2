From: "nasyxx" <nasyxx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rustc 1.49.0 install failed on macOS
Date: Thu, 18 Feb 2021 15:44:57 +0000
Message-ID: <113607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113607
X-GitHub-Login: nasyxx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

When I was installing `rustc`, it failed when installing component `rust-docs`.
```
   ...
   Compiling flate2 v1.0.16
   Compiling crossbeam-queue v0.2.3
   Compiling lzma-sys v0.1.16
   Compiling crossbeam-deque v0.7.3
   Compiling xz2 v0.1.6
   Compiling installer v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/src/tools/rust-installer)
    Finished release [optimized] target(s) in 13.74s
        finished in 41.534 seconds
Install docs stage2 (Some(TargetSelection { triple: "x86_64-apple-darwin", file: None }))
install: creating uninstall script at /nix/store/qnqw3y9nraah583k03s9mxiv82g2xcgs-rustc-1.49.0/lib/rustlib/uninstall.sh
install: installing component 'rust-docs'
cp: cannot create regular file '/nix/store/qnqw3y9nraah583k03s9mxiv82g2xcgs-rustc-1.49.0/share/doc/rust/html/std/keyword.Self.html': File exists
install: error: failed to copy directory. see logs at '/nix/store/qnqw3y9nraah583k03s9mxiv82g2xcgs-rustc-1.49.0/lib/rustlib/install.log'


command did not execute successfully: "sh" "/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/build/tmp/dist/rust-docs-1.49.0-x86_64-apple-darwin/install.sh" "--prefix=/nix/store/qnqw3y9nraah583k03s9mxiv82g2xcgs-rustc-1.49.0" "--sysconfdir=/etc" "--datadir=/nix/store/qnqw3y9nraah583k03s9mxiv82g2xcgs-rustc-1.49.0/share" "--docdir=/nix/store/qnqw3y9nraah583k03s9mxiv82g2xcgs-rustc-1.49.0/share/doc/rust" "--bindir=/nix/store/qnqw3y9nraah583k03s9mxiv82g2xcgs-rustc-1.49.0/bin" "--libdir=/nix/store/qnqw3y9nraah583k03s9mxiv82g2xcgs-rustc-1.49.0/lib" "--mandir=/nix/store/qnqw3y9nraah583k03s9mxiv82g2xcgs-rustc-1.49.0/share/man" "--disable-ldconfig"
expected success, got: exit code: 1


failed to run: /private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/build/bootstrap/debug/bootstrap install --jobs 16
Build completed unsuccessfully in 0:01:13
make: *** [Makefile:56: install] Error 1
builder for '/nix/store/f14smyzwsrl2vyy5jymhj843n3f2xmr8-rustc-1.49.0.drv' failed with exit code 2
error: build of '/nix/store/f14smyzwsrl2vyy5jymhj843n3f2xmr8-rustc-1.49.0.drv' failed
```
The install log:
```
$ umask 022 && mkdir -p "/nix/store/qnqw3y9nraah583k03s9mxiv82g2xcgs-rustc-1.49.0/lib/rustlib"
$ echo "3" > "/nix/store/qnqw3y9nraah583k03s9mxiv82g2xcgs-rustc-1.49.0/lib/rustlib/rust-installer-version"
install: creating uninstall script at /nix/store/qnqw3y9nraah583k03s9mxiv82g2xcgs-rustc-1.49.0/lib/rustlib/uninstall.sh
$ cp /private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/build/tmp/dist/rust-docs-1.49.0-x86_64-apple-darwin/install.sh /nix/store/qnqw3y9nraah583k03s9mxiv82g2xcgs-rustc-1.49.0/lib/rustlib/uninstall.sh
install: installing component 'rust-docs'
$ echo "rust-docs" >> "/nix/store/qnqw3y9nraah583k03s9mxiv82g2xcgs-rustc-1.49.0/lib/rustlib/components"
$ umask 022 && mkdir -p "/nix/store/qnqw3y9nraah583k03s9mxiv82g2xcgs-rustc-1.49.0/share/doc/rust"
install: copying directory /nix/store/qnqw3y9nraah583k03s9mxiv82g2xcgs-rustc-1.49.0/share/doc/rust/html
$ cp -R /private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/build/tmp/dist/rust-docs-1.49.0-x86_64-apple-darwin/rust-docs/share/doc/rust/html /nix/store/qnqw3y9nraah583k03s9mxiv82g2xcgs-rustc-1.49.0/share/doc/rust/html
install: error: failed to copy directory. see logs at '/nix/store/qnqw3y9nraah583k03s9mxiv82g2xcgs-rustc-1.49.0/lib/rustlib/install.log'
```
**To Reproduce**
Steps to reproduce the behavior:
1. nix-env -iA nixpkgs.rustc

**Expected behavior**
rustc installed

**Screenshots**

https://user-images.githubusercontent.com/5007613/108379758-3b7d3980-71d4-11eb-9b04-2b727d553b02.png

**Additional context**

Complete log.
```
installing 'rustc-1.49.0'
these derivations will be built:
  /nix/store/f14smyzwsrl2vyy5jymhj843n3f2xmr8-rustc-1.49.0.drv
building '/nix/store/f14smyzwsrl2vyy5jymhj843n3f2xmr8-rustc-1.49.0.drv'...
unpacking sources
unpacking source archive /nix/store/fli4fs5w59jp361yh03y8xwdvmy84cq9-rustc-1.49.0-src.tar.gz
source root is rustc-1.49.0-src
setting SOURCE_DATE_EPOCH to timestamp 1609212992 of file rustc-1.49.0-src/vendor/yaml-rust/tests/test_round_trip.rs
patching sources
patching script interpreter paths in src/etc
src/etc/dec2flt_table.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/4jf77mhzlwhk92rh32ba0qff0nc7vj3i-python3-3.8.7/bin/python3"
src/etc/generate-keyword-tests.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/4jf77mhzlwhk92rh32ba0qff0nc7vj3i-python3-3.8.7/bin/python"
src/etc/rust-gdbgui: interpreter directive changed from "/bin/sh" to "/nix/store/rq1inyhyr4gddgc5gxdid38iwn7769d7-bash-4.4-p23/bin/sh"
src/etc/generate-deriving-span-tests.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/4jf77mhzlwhk92rh32ba0qff0nc7vj3i-python3-3.8.7/bin/python"
src/etc/cat-and-grep.sh: interpreter directive changed from "/bin/sh" to "/nix/store/rq1inyhyr4gddgc5gxdid38iwn7769d7-bash-4.4-p23/bin/sh"
src/etc/rust-lldb: interpreter directive changed from "/bin/sh" to "/nix/store/rq1inyhyr4gddgc5gxdid38iwn7769d7-bash-4.4-p23/bin/sh"
src/etc/indenter: interpreter directive changed from "/usr/bin/env python" to "/nix/store/4jf77mhzlwhk92rh32ba0qff0nc7vj3i-python3-3.8.7/bin/python"
src/etc/cpu-usage-over-time-plot.sh: interpreter directive changed from "/bin/bash" to "/nix/store/rq1inyhyr4gddgc5gxdid38iwn7769d7-bash-4.4-p23/bin/bash"
src/etc/pre-commit.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/rq1inyhyr4gddgc5gxdid38iwn7769d7-bash-4.4-p23/bin/bash"
src/etc/installer/pkg/postinstall: interpreter directive changed from "/bin/sh" to "/nix/store/rq1inyhyr4gddgc5gxdid38iwn7769d7-bash-4.4-p23/bin/sh"
src/etc/rust-gdb: interpreter directive changed from "/bin/sh" to "/nix/store/rq1inyhyr4gddgc5gxdid38iwn7769d7-bash-4.4-p23/bin/sh"
configuring
configure flags: --prefix=/nix/store/qnqw3y9nraah583k03s9mxiv82g2xcgs-rustc-1.49.0 --release-channel=stable --set=build.rustc=/nix/store/bp5gi4ka2riqm2a4d54cfpwa83dh7wa0-rustc-bootstrap-1.48.0/bin/rustc --set=build.cargo=/nix/store/y9i4rjllhw01g6q3i5gqxahgqh4ak9hh-cargo-bootstrap-1.48.0/bin/cargo --enable-rpath --enable-vendor --build=x86_64-apple-darwin --host=x86_64-apple-darwin --target=x86_64-apple-darwin --set=target.x86_64-apple-darwin.cc=/nix/store/q91k3dyqwx87irsp9wmsiz0s9gvd9qdl-clang-wrapper-5.0.2/bin/cc --set=target.x86_64-apple-darwin.cc=/nix/store/q91k3dyqwx87irsp9wmsiz0s9gvd9qdl-clang-wrapper-5.0.2/bin/cc --set=target.x86_64-apple-darwin.cc=/nix/store/q91k3dyqwx87irsp9wmsiz0s9gvd9qdl-clang-wrapper-5.0.2/bin/cc --set=target.x86_64-apple-darwin.linker=/nix/store/q91k3dyqwx87irsp9wmsiz0s9gvd9qdl-clang-wrapper-5.0.2/bin/cc --set=target.x86_64-apple-darwin.linker=/nix/store/q91k3dyqwx87irsp9wmsiz0s9gvd9qdl-clang-wrapper-5.0.2/bin/cc --set=target.x86_64-apple-darwin.linker=/nix/store/q91k3dyqwx87irsp9wmsiz0s9gvd9qdl-clang-wrapper-5.0.2/bin/cc --set=target.x86_64-apple-darwin.cxx=/nix/store/q91k3dyqwx87irsp9wmsiz0s9gvd9qdl-clang-wrapper-5.0.2/bin/c++ --set=target.x86_64-apple-darwin.cxx=/nix/store/q91k3dyqwx87irsp9wmsiz0s9gvd9qdl-clang-wrapper-5.0.2/bin/c++ --set=target.x86_64-apple-darwin.cxx=/nix/store/q91k3dyqwx87irsp9wmsiz0s9gvd9qdl-clang-wrapper-5.0.2/bin/c++ --enable-llvm-link-shared --set=target.x86_64-apple-darwin.llvm-config=/nix/store/id709j6pmprkhc747g81v9kzyvcqk2zm-llvm-11.0.1/bin/llvm-config --set=target.x86_64-apple-darwin.llvm-config=/nix/store/id709j6pmprkhc747g81v9kzyvcqk2zm-llvm-11.0.1/bin/llvm-config --set=target.x86_64-apple-darwin.llvm-config=/nix/store/id709j6pmprkhc747g81v9kzyvcqk2zm-llvm-11.0.1/bin/llvm-config
configure: processing command line
configure:
configure: install.prefix       := /nix/store/qnqw3y9nraah583k03s9mxiv82g2xcgs-ru ...
configure: rust.channel         := stable
configure: build.rustc          := /nix/store/bp5gi4ka2riqm2a4d54cfpwa83dh7wa0-ru ...
configure: build.cargo          := /nix/store/y9i4rjllhw01g6q3i5gqxahgqh4ak9hh-ca ...
configure: target.x86_64-apple-darwin.cc := /nix/store/q91k3dyqwx87irsp9wmsiz0s9g ...
configure: target.x86_64-apple-darwin.cc := /nix/store/q91k3dyqwx87irsp9wmsiz0s9g ...
configure: target.x86_64-apple-darwin.cc := /nix/store/q91k3dyqwx87irsp9wmsiz0s9g ...
configure: target.x86_64-apple-darwin.linker := /nix/store/q91k3dyqwx87irsp9wmsiz ...
configure: target.x86_64-apple-darwin.linker := /nix/store/q91k3dyqwx87irsp9wmsiz ...
configure: target.x86_64-apple-darwin.linker := /nix/store/q91k3dyqwx87irsp9wmsiz ...
configure: target.x86_64-apple-darwin.cxx := /nix/store/q91k3dyqwx87irsp9wmsiz0s9 ...
configure: target.x86_64-apple-darwin.cxx := /nix/store/q91k3dyqwx87irsp9wmsiz0s9 ...
configure: target.x86_64-apple-darwin.cxx := /nix/store/q91k3dyqwx87irsp9wmsiz0s9 ...
configure: target.x86_64-apple-darwin.llvm-config := /nix/store/id709j6pmprkhc747 ...
configure: target.x86_64-apple-darwin.llvm-config := /nix/store/id709j6pmprkhc747 ...
configure: target.x86_64-apple-darwin.llvm-config := /nix/store/id709j6pmprkhc747 ...
configure: rust.rpath           := True
configure: build.vendor         := True
configure: build.build          := x86_64-apple-darwin
configure: build.host           := ['x86_64-apple-darwin']
configure: build.target         := ['x86_64-apple-darwin']
configure: llvm.link-shared     := True
configure: build.configure-args := ['--prefix=/nix/store/qnqw3y9nraah583k03s9mxiv ...
configure:
configure: writing `config.toml` in current directory
configure:
configure: run `python /private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/x.py --help`
configure:
building
build flags: SHELL=/nix/store/rq1inyhyr4gddgc5gxdid38iwn7769d7-bash-4.4-p23/bin/bash
   Compiling proc-macro2 v1.0.19
   Compiling unicode-xid v0.2.1
   Compiling syn v1.0.38
   Compiling version_check v0.9.1
   Compiling autocfg v1.0.0
   Compiling memchr v2.3.3
   Compiling cfg-if v0.1.10
   Compiling libc v0.2.79
   Compiling lazy_static v1.4.0
   Compiling serde_derive v1.0.115
   Compiling serde v1.0.115
   Compiling log v0.4.11
   Compiling regex-syntax v0.6.18
   Compiling ryu v1.0.5
   Compiling serde_json v1.0.59
   Compiling same-file v1.0.6
   Compiling fnv v1.0.7
   Compiling bootstrap v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/src/bootstrap)
   Compiling cc v1.0.60
   Compiling unicode-width v0.1.8
   Compiling itoa v0.4.6
   Compiling build_helper v0.1.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/src/build_helper)
   Compiling opener v0.4.1
   Compiling walkdir v2.3.1
   Compiling thread_local v1.0.1
   Compiling getopts v0.2.21
   Compiling proc-macro-error-attr v1.0.4
   Compiling proc-macro-error v1.0.4
   Compiling crossbeam-utils v0.7.2
   Compiling num-traits v0.2.12
   Compiling aho-corasick v0.7.13
   Compiling bstr v0.2.13
   Compiling cmake v0.1.44
   Compiling num_cpus v1.13.0
   Compiling filetime v0.2.12
   Compiling time v0.1.43
   Compiling quote v1.0.7
   Compiling regex v1.3.9
   Compiling globset v0.4.5
   Compiling ignore v0.4.16
   Compiling merge_derive v0.1.0
   Compiling merge v0.1.0
   Compiling toml v0.5.7
    Finished dev [unoptimized + debuginfo] target(s) in 37.86s
Building stage0 std artifacts (x86_64-apple-darwin -> x86_64-apple-darwin)
   Compiling cc v1.0.60
   Compiling core v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/library/core)
   Compiling libc v0.2.79
   Compiling std v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/library/std)
   Compiling compiler_builtins v0.1.36
   Compiling unwind v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/library/unwind)
   Compiling rustc-std-workspace-core v1.99.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/library/rustc-std-workspace-core)
   Compiling alloc v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/library/alloc)
   Compiling cfg-if v0.1.10
   Compiling adler v0.2.3
   Compiling rustc-demangle v0.1.18
   Compiling panic_abort v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/library/panic_abort)
   Compiling rustc-std-workspace-alloc v1.99.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/library/rustc-std-workspace-alloc)
   Compiling panic_unwind v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/library/panic_unwind)
   Compiling gimli v0.22.0
   Compiling object v0.20.0
   Compiling miniz_oxide v0.4.0
   Compiling hashbrown v0.9.0
   Compiling addr2line v0.13.0
   Compiling rustc-std-workspace-std v1.99.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/library/rustc-std-workspace-std)
   Compiling term v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/library/term)
   Compiling proc_macro v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/library/proc_macro)
   Compiling unicode-width v0.1.8
   Compiling getopts v0.2.21
   Compiling test v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/library/test)
    Finished release [optimized] target(s) in 44.62s
Copying stage0 std from stage0 (x86_64-apple-darwin -> x86_64-apple-darwin / x86_64-apple-darwin)
Building stage0 compiler artifacts (x86_64-apple-darwin -> x86_64-apple-darwin)
   Compiling cfg-if v0.1.10
   Compiling autocfg v1.0.0
   Compiling libc v0.2.79
   Compiling lazy_static v1.4.0
   Compiling proc-macro2 v1.0.19
   Compiling unicode-xid v0.2.1
   Compiling maybe-uninit v2.0.0
   Compiling syn v1.0.38
   Compiling scopeguard v1.1.0
   Compiling smallvec v1.4.2
   Compiling cc v1.0.60
   Compiling log v0.4.11
   Compiling version_check v0.9.1
   Compiling typenum v1.12.0
   Compiling getrandom v0.1.14
   Compiling hashbrown v0.9.0
   Compiling rustc-hash v1.1.0
   Compiling either v1.6.0
   Compiling bitflags v1.2.1
   Compiling rustc-rayon-core v0.3.0
   Compiling instant v0.1.6
   Compiling ppv-lite86 v0.2.8
   Compiling opaque-debug v0.3.0
   Compiling cpuid-bool v0.1.2
   Compiling arrayvec v0.5.1
   Compiling remove_dir_all v0.5.3
   Compiling rustc_graphviz v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_graphviz)
   Compiling stable_deref_trait v1.2.0
   Compiling unicode-width v0.1.8
   Compiling scoped-tls v1.0.0
   Compiling termcolor v1.1.0
   Compiling annotate-snippets v0.8.0
   Compiling rustc_fs_util v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_fs_util)
   Compiling datafrog v2.0.1
   Compiling semver-parser v0.7.0
   Compiling serde v1.0.115
   Compiling tinyvec v0.3.4
   Compiling memchr v2.3.3
   Compiling ryu v1.0.5
   Compiling byteorder v1.3.4
   Compiling regex-syntax v0.6.18
   Compiling serde_json v1.0.59
   Compiling itoa v0.4.6
   Compiling snap v1.0.1
   Compiling ansi_term v0.12.1
   Compiling fixedbitset v0.2.0
   Compiling build_helper v0.1.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/src/build_helper)
   Compiling punycode v0.4.1
   Compiling unicode-script v0.5.2
   Compiling rustc-demangle v0.1.18
   Compiling pathdiff v0.2.0
   Compiling rustc_error_codes v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_error_codes)
   Compiling lock_api v0.4.1
   Compiling lock_api v0.3.4
   Compiling tracing-core v0.1.17
   Compiling crossbeam-utils v0.6.6
   Compiling thread_local v1.0.1
   Compiling sharded-slab v0.0.9
   Compiling itertools v0.9.0
   Compiling rustc_arena v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_arena)
   Compiling getopts v0.2.21
   Compiling rustc_lexer v0.1.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_lexer)
   Compiling generic-array v0.14.4
   Compiling indexmap v1.6.0
   Compiling crossbeam-utils v0.7.2
   Compiling memoffset v0.5.5
   Compiling crossbeam-epoch v0.8.2
   Compiling num-traits v0.2.12
   Compiling num-integer v0.1.43
   Compiling semver v0.9.0
   Compiling unicode-normalization v0.1.13
   Compiling crossbeam-queue v0.1.2
   Compiling psm v0.1.11
   Compiling stacker v0.1.12
   Compiling rustc_llvm v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_llvm)
   Compiling smallvec v0.6.13
   Compiling rustc_version v0.2.3
   Compiling rustc_apfloat v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_apfloat)
   Compiling ena v0.14.0
   Compiling polonius-engine v0.12.1
   Compiling tracing-log v0.1.1
   Compiling num_cpus v1.13.0
   Compiling parking_lot_core v0.8.0
   Compiling jobserver v0.1.21
   Compiling atty v0.2.14
   Compiling termize v0.1.1
   Compiling time v0.1.43
   Compiling memmap v0.7.0
   Compiling quote v1.0.7
   Compiling aho-corasick v0.7.13
   Compiling unicode-security v0.0.5
   Compiling parking_lot_core v0.6.2
   Compiling parking_lot v0.9.0
   Compiling rand_core v0.5.1
   Compiling parking_lot v0.11.0
   Compiling rustc_serialize v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_serialize)
   Compiling petgraph v0.5.1
   Compiling regex-automata v0.1.9
   Compiling rand_chacha v0.2.2
   Compiling measureme v9.0.0
   Compiling crossbeam-deque v0.7.3
   Compiling digest v0.9.0
   Compiling block-buffer v0.9.0
   Compiling regex v1.3.9
   Compiling matchers v0.0.1
   Compiling rand v0.7.3
   Compiling md-5 v0.9.1
   Compiling sha-1 v0.9.1
   Compiling sha2 v0.9.1
   Compiling chrono v0.4.15
   Compiling rustc-rayon v0.3.0
   Compiling tempfile v3.1.0
   Compiling tracing-serde v0.1.2
   Compiling rls-span v0.5.2
   Compiling rls-data v0.19.0
   Compiling synstructure v0.12.4
   Compiling tracing-attributes v0.1.11
   Compiling rustc_macros v0.1.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_macros)
   Compiling chalk-derive v0.36.0
   Compiling chalk-ir v0.36.0
   Compiling tracing v0.1.19
   Compiling tracing-subscriber v0.2.13
   Compiling rustc_index v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_index)
   Compiling rustc_data_structures v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_data_structures)
   Compiling tracing-tree v0.1.6
   Compiling rustc_span v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_span)
   Compiling rustc_ast v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_ast)
   Compiling rustc_target v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_target)
   Compiling rustc_feature v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_feature)
   Compiling rustc_parse_format v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_parse_format)
   Compiling chalk-solve v0.36.0
   Compiling rustc_lint_defs v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_lint_defs)
   Compiling rustc_ast_pretty v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_ast_pretty)
   Compiling rustc_hir v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_hir)
   Compiling rustc_errors v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_errors)
   Compiling chalk-engine v0.36.0
   Compiling rustc_session v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_session)
   Compiling rustc_query_system v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_query_system)
   Compiling rustc_hir_pretty v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_hir_pretty)
   Compiling rustc_attr v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_attr)
   Compiling rustc_parse v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_parse)
   Compiling rustc_ast_lowering v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_ast_lowering)
   Compiling rustc_middle v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_middle)
   Compiling rustc_ast_passes v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_ast_passes)
   Compiling rustc_expand v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_expand)
   Compiling rustc_builtin_macros v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_builtin_macros)
   Compiling rustc_infer v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_infer)
   Compiling rustc_symbol_mangling v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_symbol_mangling)
   Compiling rustc_metadata v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_metadata)
   Compiling rustc_incremental v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_incremental)
   Compiling rustc_save_analysis v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_save_analysis)
   Compiling rustc_codegen_ssa v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_codegen_ssa)
   Compiling rustc_resolve v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_resolve)
   Compiling rustc_trait_selection v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_trait_selection)
   Compiling rustc_codegen_llvm v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_codegen_llvm)
   Compiling rustc_lint v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_lint)
   Compiling rustc_typeck v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_typeck)
   Compiling rustc_ty v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_ty)
   Compiling rustc_traits v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_traits)
   Compiling rustc_mir_build v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_mir_build)
   Compiling rustc_mir v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_mir)
   Compiling rustc_passes v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_passes)
   Compiling rustc_plugin_impl v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_plugin_impl)
   Compiling rustc_privacy v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_privacy)
   Compiling rustc_interface v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_interface)
   Compiling rustc_driver v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_driver)
   Compiling rustc-main v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc)
    Finished release [optimized] target(s) in 8m 10s
Copying stage0 rustc from stage0 (x86_64-apple-darwin -> x86_64-apple-darwin / x86_64-apple-darwin)
Assembling stage1 compiler (x86_64-apple-darwin)
Building stage1 std artifacts (x86_64-apple-darwin -> x86_64-apple-darwin)
   Compiling cc v1.0.60
   Compiling core v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/library/core)
   Compiling libc v0.2.79
   Compiling std v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/library/std)
   Compiling compiler_builtins v0.1.36
   Compiling unwind v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/library/unwind)
   Compiling rustc-std-workspace-core v1.99.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/library/rustc-std-workspace-core)
   Compiling alloc v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/library/alloc)
   Compiling cfg-if v0.1.10
   Compiling adler v0.2.3
   Compiling rustc-demangle v0.1.18
   Compiling panic_abort v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/library/panic_abort)
   Compiling rustc-std-workspace-alloc v1.99.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/library/rustc-std-workspace-alloc)
   Compiling panic_unwind v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/library/panic_unwind)
   Compiling gimli v0.22.0
   Compiling object v0.20.0
   Compiling miniz_oxide v0.4.0
   Compiling hashbrown v0.9.0
   Compiling addr2line v0.13.0
   Compiling rustc-std-workspace-std v1.99.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/library/rustc-std-workspace-std)
   Compiling proc_macro v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/library/proc_macro)
   Compiling term v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/library/term)
   Compiling unicode-width v0.1.8
   Compiling getopts v0.2.21
   Compiling test v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/library/test)
    Finished release [optimized] target(s) in 42.54s
Copying stage1 std from stage1 (x86_64-apple-darwin -> x86_64-apple-darwin / x86_64-apple-darwin)
Building stage1 compiler artifacts (x86_64-apple-darwin -> x86_64-apple-darwin)
   Compiling autocfg v1.0.0
   Compiling cfg-if v0.1.10
   Compiling libc v0.2.79
   Compiling lazy_static v1.4.0
   Compiling proc-macro2 v1.0.19
   Compiling unicode-xid v0.2.1
   Compiling scopeguard v1.1.0
   Compiling syn v1.0.38
   Compiling maybe-uninit v2.0.0
   Compiling smallvec v1.4.2
   Compiling log v0.4.11
   Compiling cc v1.0.60
   Compiling typenum v1.12.0
   Compiling version_check v0.9.1
   Compiling getrandom v0.1.14
   Compiling hashbrown v0.9.0
   Compiling either v1.6.0
   Compiling rustc-hash v1.1.0
   Compiling bitflags v1.2.1
   Compiling instant v0.1.6
   Compiling ppv-lite86 v0.2.8
   Compiling rustc-rayon-core v0.3.0
   Compiling opaque-debug v0.3.0
   Compiling arrayvec v0.5.1
   Compiling remove_dir_all v0.5.3
   Compiling cpuid-bool v0.1.2
   Compiling unicode-width v0.1.8
   Compiling stable_deref_trait v1.2.0
   Compiling rustc_graphviz v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_graphviz)
   Compiling scoped-tls v1.0.0
   Compiling termcolor v1.1.0
   Compiling annotate-snippets v0.8.0
   Compiling rustc_fs_util v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_fs_util)
   Compiling datafrog v2.0.1
   Compiling semver-parser v0.7.0
   Compiling serde v1.0.115
   Compiling memchr v2.3.3
   Compiling tinyvec v0.3.4
   Compiling ryu v1.0.5
   Compiling byteorder v1.3.4
   Compiling regex-syntax v0.6.18
   Compiling serde_json v1.0.59
   Compiling itoa v0.4.6
   Compiling snap v1.0.1
   Compiling ansi_term v0.12.1
   Compiling build_helper v0.1.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/src/build_helper)
   Compiling fixedbitset v0.2.0
   Compiling punycode v0.4.1
   Compiling unicode-script v0.5.2
   Compiling rustc-demangle v0.1.18
   Compiling pathdiff v0.2.0
   Compiling rustc_error_codes v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_error_codes)
   Compiling lock_api v0.4.1
   Compiling lock_api v0.3.4
   Compiling tracing-core v0.1.17
   Compiling crossbeam-utils v0.6.6
   Compiling thread_local v1.0.1
   Compiling sharded-slab v0.0.9
   Compiling itertools v0.9.0
   Compiling rustc_arena v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_arena)
   Compiling getopts v0.2.21
   Compiling rustc_lexer v0.1.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_lexer)
   Compiling generic-array v0.14.4
   Compiling indexmap v1.6.0
   Compiling memoffset v0.5.5
   Compiling crossbeam-utils v0.7.2
   Compiling crossbeam-epoch v0.8.2
   Compiling num-traits v0.2.12
   Compiling num-integer v0.1.43
   Compiling semver v0.9.0
   Compiling unicode-normalization v0.1.13
   Compiling crossbeam-queue v0.1.2
   Compiling psm v0.1.11
   Compiling stacker v0.1.12
   Compiling rustc_llvm v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_llvm)
   Compiling smallvec v0.6.13
   Compiling rustc_version v0.2.3
   Compiling rustc_apfloat v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_apfloat)
   Compiling ena v0.14.0
   Compiling polonius-engine v0.12.1
   Compiling tracing-log v0.1.1
   Compiling parking_lot_core v0.8.0
   Compiling num_cpus v1.13.0
   Compiling jobserver v0.1.21
   Compiling atty v0.2.14
   Compiling termize v0.1.1
   Compiling time v0.1.43
   Compiling memmap v0.7.0
   Compiling quote v1.0.7
   Compiling aho-corasick v0.7.13
   Compiling unicode-security v0.0.5
   Compiling parking_lot_core v0.6.2
   Compiling parking_lot v0.9.0
   Compiling rand_core v0.5.1
   Compiling parking_lot v0.11.0
   Compiling rustc_serialize v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_serialize)
   Compiling petgraph v0.5.1
   Compiling regex-automata v0.1.9
   Compiling rand_chacha v0.2.2
   Compiling measureme v9.0.0
   Compiling crossbeam-deque v0.7.3
   Compiling regex v1.3.9
   Compiling block-buffer v0.9.0
   Compiling digest v0.9.0
   Compiling rand v0.7.3
   Compiling matchers v0.0.1
   Compiling md-5 v0.9.1
   Compiling sha-1 v0.9.1
   Compiling sha2 v0.9.1
   Compiling chrono v0.4.15
   Compiling rustc-rayon v0.3.0
   Compiling tempfile v3.1.0
   Compiling tracing-serde v0.1.2
   Compiling rls-span v0.5.2
   Compiling rls-data v0.19.0
   Compiling synstructure v0.12.4
   Compiling tracing-attributes v0.1.11
   Compiling rustc_macros v0.1.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_macros)
   Compiling chalk-derive v0.36.0
   Compiling chalk-ir v0.36.0
   Compiling tracing v0.1.19
   Compiling rustc_index v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_index)
   Compiling tracing-subscriber v0.2.13
   Compiling rustc_data_structures v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_data_structures)
   Compiling tracing-tree v0.1.6
   Compiling chalk-solve v0.36.0
   Compiling rustc_span v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_span)
   Compiling rustc_ast v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_ast)
   Compiling rustc_target v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_target)
   Compiling rustc_feature v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_feature)
   Compiling rustc_parse_format v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_parse_format)
   Compiling chalk-engine v0.36.0
   Compiling rustc_lint_defs v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_lint_defs)
   Compiling rustc_ast_pretty v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_ast_pretty)
   Compiling rustc_hir v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_hir)
   Compiling rustc_errors v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_errors)
   Compiling rustc_session v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_session)
   Compiling rustc_query_system v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_query_system)
   Compiling rustc_hir_pretty v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_hir_pretty)
   Compiling rustc_attr v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_attr)
   Compiling rustc_parse v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_parse)
   Compiling rustc_ast_lowering v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_ast_lowering)
   Compiling rustc_middle v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_middle)
   Compiling rustc_ast_passes v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_ast_passes)
   Compiling rustc_expand v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_expand)
   Compiling rustc_builtin_macros v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_builtin_macros)
   Compiling rustc_infer v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_infer)
   Compiling rustc_symbol_mangling v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_symbol_mangling)
   Compiling rustc_incremental v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_incremental)
   Compiling rustc_metadata v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_metadata)
   Compiling rustc_save_analysis v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_save_analysis)
   Compiling rustc_codegen_ssa v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_codegen_ssa)
   Compiling rustc_resolve v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_resolve)
   Compiling rustc_trait_selection v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_trait_selection)
   Compiling rustc_codegen_llvm v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_codegen_llvm)
   Compiling rustc_typeck v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_typeck)
   Compiling rustc_lint v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_lint)
   Compiling rustc_mir v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_mir)
   Compiling rustc_ty v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_ty)
   Compiling rustc_traits v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_traits)
   Compiling rustc_mir_build v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_mir_build)
   Compiling rustc_passes v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_passes)
   Compiling rustc_privacy v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_privacy)
   Compiling rustc_plugin_impl v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_plugin_impl)
   Compiling rustc_interface v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_interface)
   Compiling rustc_driver v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc_driver)
   Compiling rustc-main v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/compiler/rustc)
    Finished release [optimized] target(s) in 7m 55s
Copying stage1 rustc from stage1 (x86_64-apple-darwin -> x86_64-apple-darwin / x86_64-apple-darwin)
Assembling stage2 compiler (x86_64-apple-darwin)
Uplifting stage1 std (x86_64-apple-darwin -> x86_64-apple-darwin)
Copying stage2 std from stage1 (x86_64-apple-darwin -> x86_64-apple-darwin / x86_64-apple-darwin)
Building rustdoc for stage2 (x86_64-apple-darwin)
   Compiling autocfg v1.0.0
   Compiling cfg-if v0.1.10
   Compiling libc v0.2.79
   Compiling lazy_static v1.4.0
   Compiling proc-macro2 v1.0.19
   Compiling getrandom v0.1.14
   Compiling maybe-uninit v2.0.0
   Compiling unicode-xid v0.2.1
   Compiling memchr v2.3.3
   Compiling syn v1.0.38
   Compiling version_check v0.9.1
   Compiling scopeguard v1.1.0
   Compiling serde_derive v1.0.115
   Compiling serde v1.0.115
   Compiling ppv-lite86 v0.2.8
   Compiling bitflags v1.2.1
   Compiling rustc-rayon-core v0.3.0
   Compiling ryu v1.0.5
   Compiling pulldown-cmark v0.8.0
   Compiling serde_json v1.0.59
   Compiling either v1.6.0
   Compiling itoa v0.4.6
   Compiling remove_dir_all v0.5.3
   Compiling macro-utils v0.1.3
   Compiling regex-syntax v0.6.18
   Compiling smallvec v1.4.2
   Compiling crossbeam-utils v0.6.6
   Compiling thread_local v1.0.1
   Compiling minifier v0.0.33
   Compiling itertools v0.9.0
   Compiling unicase v2.6.0
   Compiling crossbeam-utils v0.7.2
   Compiling memoffset v0.5.5
   Compiling crossbeam-epoch v0.8.2
   Compiling crossbeam-queue v0.1.2
   Compiling aho-corasick v0.7.13
   Compiling num_cpus v1.13.0
   Compiling quote v1.0.7
   Compiling rand_core v0.5.1
   Compiling rand_chacha v0.2.2
   Compiling crossbeam-deque v0.7.3
   Compiling rand v0.7.3
   Compiling rustc-rayon v0.3.0
   Compiling tempfile v3.1.0
   Compiling regex v1.3.9
   Compiling rustdoc v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/src/librustdoc)
   Compiling rustdoc-tool v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/src/tools/rustdoc)
    Finished release [optimized] target(s) in 1m 08s
Build completed successfully in 0:19:20
    Finished dev [unoptimized + debuginfo] target(s) in 0.32s
Generating unstable book md files (x86_64-apple-darwin)
Building stage0 tool unstable-book-gen (x86_64-apple-darwin)
   Compiling proc-macro2 v1.0.19
   Compiling unicode-xid v0.2.1
   Compiling syn v1.0.38
   Compiling serde_derive v1.0.115
   Compiling serde v1.0.115
   Compiling memchr v2.3.3
   Compiling ryu v1.0.5
   Compiling serde_json v1.0.59
   Compiling semver-parser v0.7.0
   Compiling autocfg v1.0.0
   Compiling itoa v0.4.6
   Compiling lazy_static v1.4.0
   Compiling regex-syntax v0.6.18
   Compiling same-file v1.0.6
   Compiling walkdir v2.3.1
   Compiling thread_local v1.0.1
   Compiling num-traits v0.2.12
   Compiling aho-corasick v0.7.13
   Compiling quote v1.0.7
   Compiling regex v1.3.9
   Compiling semver v0.10.0
   Compiling cargo_metadata v0.11.1
   Compiling tidy v0.1.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/src/tools/tidy)
   Compiling unstable-book-gen v0.1.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/src/tools/unstable-book-gen)
    Finished release [optimized] target(s) in 23.23s
Building stage0 tool rustbook (x86_64-apple-darwin)
   Compiling libc v0.2.79
   Compiling getrandom v0.1.14
   Compiling serde v1.0.115
   Compiling syn v1.0.38
   Compiling cfg-if v0.1.10
   Compiling ppv-lite86 v0.2.8
   Compiling siphasher v0.3.3
   Compiling log v0.4.11
   Compiling new_debug_unreachable v1.0.4
   Compiling itoa v0.4.6
   Compiling mac v0.1.1
   Compiling utf-8 v0.7.5
   Compiling precomputed-hash v0.1.1
   Compiling ucd-trie v0.1.3
   Compiling version_check v0.9.1
   Compiling maplit v1.0.2
   Compiling matches v0.1.8
   Compiling bitflags v1.2.1
   Compiling unicode-width v0.1.8
   Compiling tinyvec v0.3.4
   Compiling unicode-segmentation v1.6.0
   Compiling quick-error v1.2.3
   Compiling percent-encoding v2.1.0
   Compiling pulldown-cmark v0.7.2
   Compiling anyhow v1.0.34
   Compiling ansi_term v0.11.0
   Compiling quick-error v2.0.0
   Compiling strsim v0.8.0
   Compiling remove_dir_all v0.5.3
   Compiling strum v0.18.0
   Compiling vec_map v0.8.2
   Compiling termcolor v1.1.0
   Compiling shlex v0.1.1
   Compiling open v1.4.0
   Compiling ryu v1.0.5
   Compiling serde_json v1.0.59
   Compiling num-traits v0.2.12
   Compiling num-integer v0.1.43
   Compiling futf v0.1.4
   Compiling unicode-bidi v0.3.4
   Compiling textwrap v0.11.0
   Compiling getopts v0.2.21
   Compiling pest v2.1.3
   Compiling phf_shared v0.8.0
   Compiling humantime v1.3.0
   Compiling unicode-normalization v0.1.13
   Compiling unicase v2.6.0
   Compiling tendril v0.4.1
   Compiling heck v0.3.1
   Compiling phf v0.8.0
   Compiling time v0.1.43
   Compiling atty v0.2.14
   Compiling idna v0.2.0
   Compiling rand_core v0.5.1
   Compiling env_logger v0.7.1
   Compiling clap v2.33.3
   Compiling pest_meta v2.1.3
   Compiling rand_chacha v0.2.2
   Compiling rand_pcg v0.2.1
   Compiling rand v0.7.3
   Compiling url v2.1.1
   Compiling chrono v0.4.15
   Compiling tempfile v3.1.0
   Compiling phf_generator v0.8.0
   Compiling phf_codegen v0.8.0
   Compiling string_cache_codegen v0.5.1
   Compiling string_cache v0.8.0
   Compiling toml v0.5.7
   Compiling pest_generator v2.1.3
   Compiling serde_derive v1.0.115
   Compiling html5ever v0.25.1
   Compiling pest_derive v2.1.0
   Compiling strum_macros v0.18.0
   Compiling handlebars v3.4.0
   Compiling markup5ever v0.10.0
   Compiling elasticlunr-rs v2.3.9
   Compiling xml5ever v0.16.1
   Compiling markup5ever_rcdom v0.1.0
   Compiling ammonia v3.1.0
   Compiling mdbook v0.4.3
   Compiling rustbook v0.1.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/src/tools/rustbook)
    Finished release [optimized] target(s) in 38.80s
Rustbook (x86_64-apple-darwin) - unstable-book
Building stage0 std artifacts (x86_64-apple-darwin -> x86_64-apple-darwin)
    Finished release [optimized] target(s) in 0.31s
Copying stage0 std from stage0 (x86_64-apple-darwin -> x86_64-apple-darwin / x86_64-apple-darwin)
Building stage0 compiler artifacts (x86_64-apple-darwin -> x86_64-apple-darwin)
    Finished release [optimized] target(s) in 0.43s
Copying stage0 rustc from stage0 (x86_64-apple-darwin -> x86_64-apple-darwin / x86_64-apple-darwin)
Assembling stage1 compiler (x86_64-apple-darwin)
Building stage1 std artifacts (x86_64-apple-darwin -> x86_64-apple-darwin)
    Finished release [optimized] target(s) in 0.28s
Copying stage1 std from stage1 (x86_64-apple-darwin -> x86_64-apple-darwin / x86_64-apple-darwin)
Building stage1 compiler artifacts (x86_64-apple-darwin -> x86_64-apple-darwin)
    Finished release [optimized] target(s) in 0.40s
Copying stage1 rustc from stage1 (x86_64-apple-darwin -> x86_64-apple-darwin / x86_64-apple-darwin)
Assembling stage2 compiler (x86_64-apple-darwin)
Rustbook (x86_64-apple-darwin) - book
Rustbook (x86_64-apple-darwin) - book/first-edition
Rustbook (x86_64-apple-darwin) - book/second-edition
Rustbook (x86_64-apple-darwin) - book/2018-edition
Documenting standalone (x86_64-apple-darwin)
Building rustdoc for stage2 (x86_64-apple-darwin)
    Finished release [optimized] target(s) in 0.28s
Documenting book redirect pages (x86_64-apple-darwin)
Documenting stage2 std (x86_64-apple-darwin)
Uplifting stage1 std (x86_64-apple-darwin -> x86_64-apple-darwin)
Copying stage2 std from stage1 (x86_64-apple-darwin -> x86_64-apple-darwin / x86_64-apple-darwin)
 Documenting core v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/library/core)
    Finished release [optimized] target(s) in 11.42s
   Compiling cc v1.0.60
    Checking core v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/library/core)
   Compiling compiler_builtins v0.1.36
    Checking rustc-std-workspace-core v1.99.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/library/rustc-std-workspace-core)
 Documenting alloc v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/library/alloc)
    Finished release [optimized] target(s) in 18.73s
   Compiling libc v0.2.79
   Compiling std v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/library/std)
   Compiling unwind v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/library/unwind)
    Checking alloc v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/library/alloc)
    Checking cfg-if v0.1.10
    Checking adler v0.2.3
    Checking rustc-demangle v0.1.18
    Checking panic_abort v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/library/panic_abort)
    Checking rustc-std-workspace-alloc v1.99.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/library/rustc-std-workspace-alloc)
    Checking panic_unwind v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/library/panic_unwind)
    Checking gimli v0.22.0
    Checking object v0.20.0
    Checking miniz_oxide v0.4.0
    Checking hashbrown v0.9.0
    Checking addr2line v0.13.0
 Documenting std v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/library/std)
    Finished release [optimized] target(s) in 13.13s
   Compiling std v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/library/std)
 Documenting proc_macro v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/library/proc_macro)
    Finished release [optimized] target(s) in 5.22s
    Checking rustc-std-workspace-std v1.99.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/library/rustc-std-workspace-std)
    Checking proc_macro v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/library/proc_macro)
    Checking term v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/library/term)
    Checking unicode-width v0.1.8
    Checking getopts v0.2.21
 Documenting test v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/library/test)
    Finished release [optimized] target(s) in 2.86s
Documenting stage2 compiler (x86_64-apple-darwin)
        skipping - compiler/librustdoc docs disabled
Documenting stage2 rustdoc (x86_64-apple-darwin)
        skipping - compiler/librustdoc docs disabled
Documenting error index (x86_64-apple-darwin)
Building stage1 tool error_index_generator (x86_64-apple-darwin)
   Compiling same-file v1.0.6
   Compiling walkdir v2.3.1
   Compiling error_index_generator v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/src/tools/error_index_generator)
    Finished release [optimized] target(s) in 4.04s
Rustbook (x86_64-apple-darwin) - nomicon
Rustbook (x86_64-apple-darwin) - reference
Rustbook (x86_64-apple-darwin) - rustdoc
Rustbook (x86_64-apple-darwin) - rust-by-example
Generating lint docs (x86_64-apple-darwin)
Building stage0 tool lint-docs (x86_64-apple-darwin)
   Compiling serde v1.0.115
   Compiling rand v0.7.3
   Compiling tempfile v3.1.0
   Compiling serde_json v1.0.59
   Compiling lint-docs v0.1.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/src/tools/lint-docs)
    Finished release [optimized] target(s) in 8.89s
Rustbook (x86_64-apple-darwin) - rustc
Rustbook (x86_64-apple-darwin) - cargo
Rustbook (x86_64-apple-darwin) - embedded-book
Rustbook (x86_64-apple-darwin) - edition-guide
Build completed successfully in 0:02:39
installing
install flags: SHELL=/nix/store/rq1inyhyr4gddgc5gxdid38iwn7769d7-bash-4.4-p23/bin/bash install
    Finished dev [unoptimized + debuginfo] target(s) in 0.27s
Building stage0 std artifacts (x86_64-apple-darwin -> x86_64-apple-darwin)
    Finished release [optimized] target(s) in 0.26s
Copying stage0 std from stage0 (x86_64-apple-darwin -> x86_64-apple-darwin / x86_64-apple-darwin)
Building stage0 compiler artifacts (x86_64-apple-darwin -> x86_64-apple-darwin)
    Finished release [optimized] target(s) in 0.32s
Copying stage0 rustc from stage0 (x86_64-apple-darwin -> x86_64-apple-darwin / x86_64-apple-darwin)
Assembling stage1 compiler (x86_64-apple-darwin)
Building stage1 std artifacts (x86_64-apple-darwin -> x86_64-apple-darwin)
    Finished release [optimized] target(s) in 0.26s
Copying stage1 std from stage1 (x86_64-apple-darwin -> x86_64-apple-darwin / x86_64-apple-darwin)
Building stage1 compiler artifacts (x86_64-apple-darwin -> x86_64-apple-darwin)
    Finished release [optimized] target(s) in 0.31s
Copying stage1 rustc from stage1 (x86_64-apple-darwin -> x86_64-apple-darwin / x86_64-apple-darwin)
Assembling stage2 compiler (x86_64-apple-darwin)
Generating unstable book md files (x86_64-apple-darwin)
Building stage0 tool unstable-book-gen (x86_64-apple-darwin)
    Finished release [optimized] target(s) in 0.25s
Building stage0 tool rustbook (x86_64-apple-darwin)
    Finished release [optimized] target(s) in 0.28s
Rustbook (x86_64-apple-darwin) - unstable-book
Documenting standalone (x86_64-apple-darwin)
Building rustdoc for stage2 (x86_64-apple-darwin)
    Finished release [optimized] target(s) in 0.27s
Documenting book redirect pages (x86_64-apple-darwin)
Documenting stage2 std (x86_64-apple-darwin)
Uplifting stage1 std (x86_64-apple-darwin -> x86_64-apple-darwin)
Copying stage2 std from stage1 (x86_64-apple-darwin -> x86_64-apple-darwin / x86_64-apple-darwin)
    Finished release [optimized] target(s) in 0.46s
    Finished release [optimized] target(s) in 0.51s
    Finished release [optimized] target(s) in 0.50s
    Finished release [optimized] target(s) in 0.46s
    Finished release [optimized] target(s) in 0.47s
Documenting stage2 compiler (x86_64-apple-darwin)
        skipping - compiler/librustdoc docs disabled
Documenting stage2 rustdoc (x86_64-apple-darwin)
        skipping - compiler/librustdoc docs disabled
Documenting error index (x86_64-apple-darwin)
Building stage1 tool error_index_generator (x86_64-apple-darwin)
    Finished release [optimized] target(s) in 0.27s
Generating lint docs (x86_64-apple-darwin)
Building stage0 tool lint-docs (x86_64-apple-darwin)
    Finished release [optimized] target(s) in 0.24s
Rustbook (x86_64-apple-darwin) - rustc
Dist docs (x86_64-apple-darwin)
Building stage0 tool fabricate (x86_64-apple-darwin)
   Compiling maybe-uninit v2.0.0
   Compiling scopeguard v1.1.0
   Compiling rayon-core v1.7.1
   Compiling cc v1.0.60
   Compiling pkg-config v0.3.18
   Compiling crc32fast v1.2.0
   Compiling adler v0.2.3
   Compiling either v1.6.0
   Compiling yaml-rust v0.3.5
   Compiling crossbeam-utils v0.7.2
   Compiling memoffset v0.5.5
   Compiling crossbeam-epoch v0.8.2
   Compiling rayon v1.3.1
   Compiling num_cpus v1.13.0
   Compiling xattr v0.2.2
   Compiling filetime v0.2.12
   Compiling miniz_oxide v0.4.0
   Compiling tar v0.4.29
   Compiling clap v2.33.3
   Compiling flate2 v1.0.16
   Compiling crossbeam-queue v0.2.3
   Compiling lzma-sys v0.1.16
   Compiling crossbeam-deque v0.7.3
   Compiling xz2 v0.1.6
   Compiling installer v0.0.0 (/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/src/tools/rust-installer)
    Finished release [optimized] target(s) in 13.74s
        finished in 41.534 seconds
Install docs stage2 (Some(TargetSelection { triple: "x86_64-apple-darwin", file: None }))
install: creating uninstall script at /nix/store/qnqw3y9nraah583k03s9mxiv82g2xcgs-rustc-1.49.0/lib/rustlib/uninstall.sh
install: installing component 'rust-docs'
cp: cannot create regular file '/nix/store/qnqw3y9nraah583k03s9mxiv82g2xcgs-rustc-1.49.0/share/doc/rust/html/std/keyword.Self.html': File exists
install: error: failed to copy directory. see logs at '/nix/store/qnqw3y9nraah583k03s9mxiv82g2xcgs-rustc-1.49.0/lib/rustlib/install.log'


command did not execute successfully: "sh" "/private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/build/tmp/dist/rust-docs-1.49.0-x86_64-apple-darwin/install.sh" "--prefix=/nix/store/qnqw3y9nraah583k03s9mxiv82g2xcgs-rustc-1.49.0" "--sysconfdir=/etc" "--datadir=/nix/store/qnqw3y9nraah583k03s9mxiv82g2xcgs-rustc-1.49.0/share" "--docdir=/nix/store/qnqw3y9nraah583k03s9mxiv82g2xcgs-rustc-1.49.0/share/doc/rust" "--bindir=/nix/store/qnqw3y9nraah583k03s9mxiv82g2xcgs-rustc-1.49.0/bin" "--libdir=/nix/store/qnqw3y9nraah583k03s9mxiv82g2xcgs-rustc-1.49.0/lib" "--mandir=/nix/store/qnqw3y9nraah583k03s9mxiv82g2xcgs-rustc-1.49.0/share/man" "--disable-ldconfig"
expected success, got: exit code: 1


failed to run: /private/tmp/nix-build-rustc-1.49.0.drv-0/rustc-1.49.0-src/build/bootstrap/debug/bootstrap install --jobs 16
Build completed unsuccessfully in 0:01:13
make: *** [Makefile:56: install] Error 1
builder for '/nix/store/f14smyzwsrl2vyy5jymhj843n3f2xmr8-rustc-1.49.0.drv' failed with exit code 2
error: build of '/nix/store/f14smyzwsrl2vyy5jymhj843n3f2xmr8-rustc-1.49.0.drv' failed
```
**Notify maintainers**

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-darwin"`
 - host os: `Darwin 20.3.0, macOS 10.16`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.10`
 - channels(Nasy): `"home-manager, nixpkgs-21.05pre270157.be864bbd676"`
 - nixpkgs: `/Users/Nasy/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/113607
