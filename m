From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] watchexec: 1.22.2 -> 1.23.0
Date: Wed, 13 Sep 2023 19:43:15 +0000
Message-ID: <254980.c1718216695@nixpkgs.nixlore.dev>
In-Reply-To: <254980@nixpkgs.nixlore.dev>
References: <254980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254980#issuecomment-1718216695
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 254980` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- watchexec

---

Though I did have one of the tests fail in a previous build:
```

     Running tests/filtering.rs (target/x86_64-unknown-linux-gnu/release/deps/filtering-4f8c4fdf29b3c551)

running 6 tests
test negate ... ok
test self_ignored ... ok
test allowlist ... ok
test globs ... ok
test folders ... ok
test scopes ... FAILED

failures:

---- scopes stdout ----
thread 'scopes' panicked at 'assertion failed: `(left == right)`
  left: `true`,
 right: `false`: file "tests/global.c" (expected fail)', crates/filterer/ignore/tests/helpers/mod.rs:47:9
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace


failures:
    scopes

test result: FAILED. 5 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

error: test failed, to rerun pass `-p watchexec-filterer-ignore --test filtering`
```
