From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightningcss: 1.15.0 -> 1.15.1
Date: Sun, 18 Sep 2022 07:09:17 +0000
Message-ID: <191674.c1250207687@nixpkgs.nixlore.dev>
In-Reply-To: <191674@nixpkgs.nixlore.dev>
References: <191674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191674#issuecomment-1250207687
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One test failed for me
```
---- bundler::tests::test_bundle stdout ----
thread 'bundler::tests::test_bundle' panicked at 'assertion failed: `(left == right)`
test tests::test_transitions ... ok
test tests::test_vertical_align ... ok
test tests::test_whitespace ... ok
test tests::test_word_break ... ok
test tests::test_word_spacing ... ok
test tests::test_wrap ... ok
test tests::test_zindex ... ok
test values::syntax::tests::test_syntax ... ok
test tests::test_ui ... ok
test tests::test_visibility ... ok

failures:

---- bundler::tests::test_bundle stdout ----
thread 'bundler::tests::test_bundle' panicked at 'assertion failed: `(left == right)`
  left: `"@media screen, print {\n  .b {\n    color: green;\n  }\n}\n\n.a {\n  color: red;\n}\n"`,
 right: `"@media print, screen {\n  .b {\n    color: green;\n  }\n}\n\n.a {\n  color: red;\n}\n"`', src/bundler.rs:1003:5
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace


failures:
    bundler::tests::test_bundle

test result: FAILED. 92 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.06s

error: test failed, to rerun pass '--lib'
```
