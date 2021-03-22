From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-valgrind: upgrade to 2.0.0; shellhub-agent: upgrade to 0.6.0
Date: Mon, 22 Mar 2021 21:47:42 +0000
Message-ID: <117249.c804417876@nixpkgs.nixlore.dev>
In-Reply-To: <117249@nixpkgs.nixlore.dev>
References: <117249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117249#issuecomment-804417876
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried compiling `cargo-valgrind` with the correct values for `rev`, `sha256` and `cargoSha256`, but the tests fail:
```
cargo-valgrind>      Running target/x86_64-unknown-linux-gnu/release/deps/cargo_valgrind-b29b27febb8863e5
cargo-valgrind> running 6 tests
cargo-valgrind> test valgrind_xml::tests::invalid_hex_digits_are_an_error ... ok
cargo-valgrind> test valgrind_xml::tests::missing_hex_prefix_is_an_error ... ok
cargo-valgrind> test valgrind_xml::tests::hex_and_prefix_case_is_ignored ... ok
cargo-valgrind> test valgrind_xml::tests::unique_ids_have_to_be_in_hex_with_prefix ... ok
cargo-valgrind> test valgrind_xml::tests::unique_id_is_64bit ... ok
cargo-valgrind> test valgrind_xml::tests::sample_output ... ok
cargo-valgrind> test result: ok. 6 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.01s
cargo-valgrind>      Running target/x86_64-unknown-linux-gnu/release/deps/cli-bbcbdb21645a16df
cargo-valgrind> running 4 tests
cargo-valgrind> test help_is_supported ... ok
cargo-valgrind> test examples_are_runnable ... FAILED
cargo-valgrind> test leak_detected ... ok
cargo-valgrind> test tests_are_runnable ... FAILED
cargo-valgrind> failures:
cargo-valgrind> ---- examples_are_runnable stdout ----
cargo-valgrind> thread 'examples_are_runnable' panicked at 'Unexpected failure.
cargo-valgrind> code-101
cargo-valgrind> stderr=```"thread \'main\' panicked at \'Could not execute subcommand: Os { code: 2, kind: NotFound, message: \"No such file or directory\" }\', src/main.rs:46:30\nnote: run with `RUST_BACKTRACE=1` environment variable to display a backtrace\n"```
cargo-valgrind> command=`"/build/source/target/x86_64-unknown-linux-gnu/release/cargo-valgrind" "valgrind" "run" "--example" "no-leak" "--manifest-path" "tests/ffi-bug/Cargo.toml"`
cargo-valgrind> code=101
cargo-valgrind> stdout=```""```
cargo-valgrind> stderr=```"thread \'main\' panicked at \'Could not execute subcommand: Os { code: 2, kind: NotFound, message: \"No such file or directory\" }\', src/main.rs:46:30\nnote: run with `RUST_BACKTRACE=1` environment variable to display a backtrace\n"```
cargo-valgrind> ', /build/cargo-valgrind-2.0.0-vendor.tar.gz/assert_cmd/src/assert.rs:155:13
cargo-valgrind> note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
cargo-valgrind> ---- tests_are_runnable stdout ----
cargo-valgrind> thread 'tests_are_runnable' panicked at 'Unexpected failure.
cargo-valgrind> code-101
cargo-valgrind> stderr=```"thread \'main\' panicked at \'Could not execute subcommand: Os { code: 2, kind: NotFound, message: \"No such file or directory\" }\', src/main.rs:46:30\nnote: run with `RUST_BACKTRACE=1` environment variable to display a backtrace\n"```
cargo-valgrind> command=`"/build/source/target/x86_64-unknown-linux-gnu/release/cargo-valgrind" "valgrind" "test" "--manifest-path" "tests/ffi-bug/Cargo.toml"`
cargo-valgrind> code=101
cargo-valgrind> stdout=```""```
cargo-valgrind> stderr=```"thread \'main\' panicked at \'Could not execute subcommand: Os { code: 2, kind: NotFound, message: \"No such file or directory\" }\', src/main.rs:46:30\nnote: run with `RUST_BACKTRACE=1` environment variable to display a backtrace\n"```
cargo-valgrind> ', /build/cargo-valgrind-2.0.0-vendor.tar.gz/assert_cmd/src/assert.rs:155:13
cargo-valgrind> failures:
cargo-valgrind> examples_are_runnable
cargo-valgrind> tests_are_runnable
cargo-valgrind> test result: FAILED. 2 passed; 2 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.01s
cargo-valgrind> error: test failed, to rerun pass '--test cli'
builder for '/nix/store/jlgrswlk32sn6fx3i8q5idbav0s5d18j-cargo-valgrind-2.0.0.drv' failed with exit code 101; last 10 log lines:
  ', /build/cargo-valgrind-2.0.0-vendor.tar.gz/assert_cmd/src/assert.rs:155:13
  
  
  failures:
      examples_are_runnable
      tests_are_runnable
  
  test result: FAILED. 2 passed; 2 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.01s
  
  error: test failed, to rerun pass '--test cli'
```
