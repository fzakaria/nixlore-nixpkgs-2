From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] autokernel: init at 2.0.1
Date: Sat, 24 Jun 2023 13:59:58 +0000
Message-ID: <239593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239593
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Currently the tests fail, maybe @oddlama knows why.
```
running tests
Executing cargoCheckHook
++ cargo test -j 8 --release --target x86_64-unknown-linux-gnu --frozen -- --test-threads=8
   Compiling memchr v2.5.0
   Compiling futures-core v0.3.25
   Compiling slab v0.4.7
   Compiling futures-task v0.3.25
   Compiling futures-channel v0.3.25
   Compiling rlua-lua54-sys v0.1.3
   Compiling lock_api v0.4.9
   Compiling futures-sink v0.3.25
   Compiling futures-util v0.3.25
   Compiling parking_lot_core v0.9.4
   Compiling futures-io v0.3.25
   Compiling smallvec v1.10.0
   Compiling pin-project-lite v0.2.9
   Compiling pin-utils v0.1.0
   Compiling scopeguard v1.1.0
   Compiling log v0.4.17
   Compiling hashbrown v0.12.3
   Compiling serial_test_derive v0.9.0
   Compiling parking_lot v0.12.1
   Compiling object v0.29.0
   Compiling bstr v0.2.17
   Compiling dashmap v5.4.0
   Compiling backtrace v0.3.66
   Compiling futures-executor v0.3.25
   Compiling futures v0.3.25
   Compiling anyhow v1.0.66
   Compiling serial_test v0.9.0
   Compiling rlua v0.19.4
   Compiling autokernel v2.0.1 (/build/source)
    Finished release [optimized] target(s) in 1m 12s
     Running unittests src/lib.rs (target/x86_64-unknown-linux-gnu/release/deps/autokernel-06704b99c85178b0)

running 0 tests

test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

     Running unittests src/bin/autokernel.rs (target/x86_64-unknown-linux-gnu/release/deps/autokernel-e4dcedd69eced535)

running 0 tests

test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

     Running tests/integration_tests.rs (target/x86_64-unknown-linux-gnu/release/deps/integration_tests-ab093d28493d40fe)

running 4 tests
test integration_test_kconfig ... FAILED
test integration_setup ... FAILED
test integration_test_luaconfig ... FAILED
test integration_test_symbols ... FAILED

failures:

---- integration_test_kconfig stdout ----
creating /build/autokernel-test directory
downloading kernel linux-5.19.1 ...
thread 'integration_test_kconfig' panicked at 'called `Result::unwrap()` on an `Err` value: Os { code: 2, kind: NotFound, message: "No such file or directory" }', tests/setup_teardown.rs:27:10
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- integration_setup stdout ----
could not remove tmp dir
creating /build/autokernel-test directory
downloading kernel linux-5.19.1 ...
thread 'integration_setup' panicked at 'called `Result::unwrap()` on an `Err` value: Os { code: 2, kind: NotFound, message: "No such file or directory" }', tests/setup_teardown.rs:27:10

---- integration_test_luaconfig stdout ----
creating /build/autokernel-test directory
downloading kernel linux-5.19.1 ...
thread 'integration_test_luaconfig' panicked at 'called `Result::unwrap()` on an `Err` value: Os { code: 2, kind: NotFound, message: "No such file or directory" }', tests/setup_teardown.rs:27:10

---- integration_test_symbols stdout ----
creating /build/autokernel-test directory
downloading kernel linux-5.19.1 ...
thread 'integration_test_symbols' panicked at 'called `Result::unwrap()` on an `Err` value: Os { code: 2, kind: NotFound, message: "No such file or directory" }', tests/setup_teardown.rs:27:10


failures:
    integration_setup
    integration_test_kconfig
    integration_test_luaconfig
    integration_test_symbols

test result: FAILED. 0 passed; 4 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.01s

error: test failed, to rerun pass `--test integration_tests`
error: builder for '/nix/store/hsr90dk4j0qpq9sqcd30glv6rqhd3bnl-autokernel-2.0.1.drv' failed with exit code 101;
       last 10 log lines:
       >
       > failures:
       >     integration_setup
       >     integration_test_kconfig
       >     integration_test_luaconfig
       >     integration_test_symbols
       >
       > test result: FAILED. 0 passed; 4 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.01s
       >
       > error: test failed, to rerun pass `--test integration_tests`
```
###### Things done

- Built on platform(s)
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [X] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [X] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/239593
base-commit: d77c6e5e690056d1212b93161225040208da0b7f
