From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cargo-deny: 0.7.0 -> 0.8.5
Date: Thu, 05 Nov 2020 18:40:18 +0000
Message-ID: <94367.c722565161@nixpkgs.nixlore.dev>
In-Reply-To: <94367@nixpkgs.nixlore.dev>
References: <94367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94367#issuecomment-722565161
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 94367` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- cargo-deny
```
failures:                                                                                                                                                                                                                                                                                                                                                                               ---- cyclic_dependencies_do_not_cause_infinite_loop stdout ----                                                                                                                             thread 'cyclic_dependencies_do_not_cause_infinite_loop' panicked at 'called `Result::unwrap()` on an `Err` value: failed to build crate graph

Caused by:
    0: Error during execution of `cargo metadata`: error: failed to select a version for the requirement `winapi = "=0.3.8"`
       candidate versions found which didn't match: 0.3.9
       location searched: directory source `/private/tmp/nix-build-cargo-deny-0.8.2.drv-0/cargo-deny-0.8.2-vendor.tar.gz` (which is replacing registry `https://github.com/rust-lang/crates.io-index`)
       required by package `ansi_term v0.11.0`
           ... which is depended on by `root v0.1.0 (/private/tmp/nix-build-cargo-deny-0.8.2.drv-0/source/tests/test_data/cyclic_dependencies/root)`
       perhaps a crate was updated and forgotten to be re-vendored?

    1: Error during execution of `cargo metadata`: error: failed to select a version for the requirement `winapi = "=0.3.8"`
       candidate versions found which didn't match: 0.3.9
       location searched: directory source `/private/tmp/nix-build-cargo-deny-0.8.2.drv-0/cargo-deny-0.8.2-vendor.tar.gz` (which is replacing registry `https://github.com/rust-lang/crates.io-index`)
       required by package `ansi_term v0.11.0`
           ... which is depended on by `root v0.1.0 (/private/tmp/nix-build-cargo-deny-0.8.2.drv-0/source/tests/test_data/cyclic_dependencies/root)`
       perhaps a crate was updated and forgotten to be re-vendored?
       ', tests/bans.rs:10:60
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace


failures:
    cyclic_dependencies_do_not_cause_infinite_loop

test result: FAILED. 3 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out

error: test failed, to rerun pass '--test bans'
```
