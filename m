From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cargo-geiger: 0.9.1 -> 0.10.2
Date: Mon, 07 Dec 2020 16:01:08 +0000
Message-ID: <106258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106258
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Bump [cargo-geiger](https://github.com/rust-secure-code/cargo-geiger) from [0.9.1](https://github.com/rust-secure-code/cargo-geiger/releases/tag/cargo-geiger-0.9.1) to [0.10.2](https://github.com/rust-secure-code/cargo-geiger/releases/tag/cargo-geiger-0.10.2)
Closes #106142

###### Things done
* Remove cargo-lock.patch
  * Upstream crate now compiles fine without patch

* Use cargo-insta for testing
  * Using cargo-insta for testing, we can now run the test suite without
    skipping any tests
___

Excerpt of output for cargo-geiger-0.10.2 build
```
cargo-geiger>    Compiling cargo-geiger v0.10.2 (/build/source/cargo-geiger)
cargo-geiger>     Finished test [unoptimized + debuginfo] target(s) in 51.15s
cargo-geiger>      Running target/debug/deps/cargo_geiger-6e7cda00618c9c3a
cargo-geiger> running 0 tests
cargo-geiger> test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out
cargo-geiger>      Running target/debug/deps/mod-a96760f21b696cb8
cargo-geiger> running 7 tests
cargo-geiger> .......
cargo-geiger> test result: ok. 7 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out
cargo-geiger>      Running target/debug/deps/geiger-1fa18bfc535415eb
cargo-geiger> running 0 tests
cargo-geiger> test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out
cargo-geiger>    Doc-tests geiger
cargo-geiger> running 0 tests
cargo-geiger> test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out
cargo-geiger> info: 6 snapshots to review
cargo-geiger> use `cargo insta review` to review snapshots
cargo-geiger> installing
cargo-geiger> post-installation fixup
cargo-geiger> shrinking RPATHs of ELF executables and libraries in /nix/store/crq68p0a97pa96dfnzalccz53smh59al-cargo-geiger-0.10.2
cargo-geiger> shrinking /nix/store/crq68p0a97pa96dfnzalccz53smh59al-cargo-geiger-0.10.2/bin/cargo-geiger
cargo-geiger> strip is /nix/store/cqxfi2q7d7k6y0q91wcx2cbkj4xsak63-binutils-2.31.1/bin/strip
cargo-geiger> stripping (with command strip and flags -S) in /nix/store/crq68p0a97pa96dfnzalccz53smh59al-cargo-geiger-0.10.2/bin
cargo-geiger> patching script interpreter paths in /nix/store/crq68p0a97pa96dfnzalccz53smh59al-cargo-geiger-0.10.2
cargo-geiger> checking for references to /build/ in /nix/store/crq68p0a97pa96dfnzalccz53smh59al-cargo-geiger-0.10.2...
```
cc @marsam @8573

---
GitHub: https://github.com/NixOS/nixpkgs/pull/106258
base-commit: 650e16238b83847f1f025301a128807804a4659f
