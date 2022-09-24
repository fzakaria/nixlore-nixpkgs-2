From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: 1.63.0 -> 1.64.0
Date: Sat, 24 Sep 2022 09:14:50 +0000
Message-ID: <192485.c1256918980@nixpkgs.nixlore.dev>
In-Reply-To: <192485@nixpkgs.nixlore.dev>
References: <192485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192485#issuecomment-1256918980
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says 8f7b25344084335aaa55bda890559ab3a139c4a8 `rustc: 1.63.0 -> 1.64.0` broke `alacritty` build in tests phase in `satging`:

```
$ nix build --no-link -f. -L alacritty
...
alacritty> failures:
alacritty> ---- input::tests::multi_click_separate_buttons stdout ----
alacritty> thread 'input::tests::multi_click_separate_buttons' panicked at 'cannot transmute_copy if U is larger than T', /build/rustc-1.64.0-src/library/core/src/mem/mod.rs:1057:5
alacritty> ---- input::tests::double_click stdout ----
alacritty> thread 'input::tests::double_click' panicked at 'cannot transmute_copy if U is larger than T', /build/rustc-1.64.0-src/library/core/src/mem/mod.rs:1057:5
alacritty> note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
alacritty> ---- input::tests::single_middle_click stdout ----
alacritty> thread 'input::tests::single_middle_click' panicked at 'cannot transmute_copy if U is larger than T', /build/rustc-1.64.0-src/library/core/src/mem/mod.rs:1057:5
alacritty> ---- input::tests::triple_click stdout ----
alacritty> thread 'input::tests::triple_click' panicked at 'cannot transmute_copy if U is larger than T', /build/rustc-1.64.0-src/library/core/src/mem/mod.rs:1057:5
alacritty> ---- input::tests::single_click stdout ----
alacritty> thread 'input::tests::single_click' panicked at 'cannot transmute_copy if U is larger than T', /build/rustc-1.64.0-src/library/core/src/mem/mod.rs:1057:5
alacritty> ---- input::tests::single_right_click stdout ----
alacritty> thread 'input::tests::single_right_click' panicked at 'cannot transmute_copy if U is larger than T', /build/rustc-1.64.0-src/library/core/src/mem/mod.rs:1057:5
alacritty> failures:
alacritty>     input::tests::double_click
alacritty>     input::tests::multi_click_separate_buttons
alacritty>     input::tests::single_click
alacritty>     input::tests::single_middle_click
alacritty>     input::tests::single_right_click
alacritty>     input::tests::triple_click
alacritty> test result: FAILED. 56 passed; 6 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s
```
