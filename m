From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: 1.62.1 -> 1.63.0
Date: Sat, 13 Aug 2022 11:40:34 +0000
Message-ID: <186151.c1214143282@nixpkgs.nixlore.dev>
In-Reply-To: <186151@nixpkgs.nixlore.dev>
References: <186151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186151#issuecomment-1214143282
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`evcxr` fails tests in `staging` after 59dd915c110fad911067c18aaffb53ac75b99015 `rustc: 1.62.1 -> 1.63.0` as:

```
$ nix build -f. evcxr -L
...
evcxr> failures:
evcxr> ---- abort_and_restart stdout ----
evcxr> thread 'abort_and_restart' panicked at 'assertion failed: `(left == right)`
evcxr>   left: `"Child process terminated with status: signal: 6 (SIGABRT) (core dumped)"`,
evcxr>  right: `"Child process terminated with status: signal: 6"`', evcxr/tests/integration_tests.rs:576:17
evcxr> note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
evcxr> failures:
evcxr>     abort_and_restart
evcxr> test result: FAILED. 36 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 50.62s
```
