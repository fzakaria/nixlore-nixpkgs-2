From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: 1.68.2 -> 1.69.0
Date: Sun, 23 Apr 2023 21:33:43 +0000
Message-ID: <226801.c1519173910@nixpkgs.nixlore.dev>
In-Reply-To: <226801@nixpkgs.nixlore.dev>
References: <226801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226801#issuecomment-1519173910
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect claims 081c90ff3bfb1212a751122b97bcb99210972e52 `rustc: 1.68.2 -> 1.69.0` broke `evcxr` in `staging`:

```
$ nix build -f. evcxr -L
...
failures:

---- check_for_errors stdout ----
thread 'check_for_errors' panicked at 'assertion failed: `(left == right)`
  left: `[]`,
 right: `["warning 1:15-1:20"]`', evcxr/tests/integration_tests.rs:962:9
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace


failures:
    check_for_errors

test result: FAILED. 36 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 260.67s

error: test failed, to rerun pass `-p evcxr --test integration_tests`
```
