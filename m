From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustc: 1.69.0 -> 1.70.0
Date: Mon, 05 Jun 2023 19:12:16 +0000
Message-ID: <235438.c1577334364@nixpkgs.nixlore.dev>
In-Reply-To: <235438@nixpkgs.nixlore.dev>
References: <235438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235438#issuecomment-1577334364
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect claims that ff16966860a59e8b8db805bf57d41f4deabdc395 `rustc: 1.69.0 -> 1.70.0` broke `evcxr` in `staging`:
```
$ nix build --no-link -f. -L evcxr
...
evcxr> failures:
evcxr> ---- partially_inferred_variable_type stdout ----
evcxr> ======== last src ========
evcxr> #![allow(unused_imports, unused_mut, dead_code)]
evcxr>             struct EvcxrUserCodeError {}
evcxr>             impl<T: std::fmt::Display> From<T> for EvcxrUserCodeError {
evcxr>                 fn from(error: T) -> Self {
evcxr>                     eprintln!("{}", error);
evcxr>                     EvcxrUserCodeError {}
evcxr>                 }
evcxr>             }
evcxr> fn evcxr_variable_store<T: 'static>(_: T) {}
evcxr> #[allow(unused_variables)]
evcxr> async fn evcxr_analysis_wrapper(
evcxr> ) -> Result<(), EvcxrUserCodeError> {
evcxr> let v : Vec < _ > = (1 .. 10).collect() ;
evcxr> evcxr_variable_store(v);
evcxr> Ok(())
evcxr> }
evcxr> ==========================
evcxr> Couldn't automatically determine type of variable `v`.
evcxr> Please give it an explicit type.
evcxr> thread 'partially_inferred_variable_type' panicked at 'Unexpected compilation error. See above for details', evcxr/tests/integration_tests.rs:677:5
evcxr> note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
evcxr> failures:
evcxr>     partially_inferred_variable_type
evcxr> test result: FAILED. 35 passed; 1 failed; 0 ignored; 0 measured; 1 filtered out; finished in 42.87s
```
