From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_lightningcss:_1.19.0_=E2=86=92_1.20.0?=
Date: Sun, 30 Apr 2023 13:34:17 +0000
Message-ID: <227736.c1529027360@nixpkgs.nixlore.dev>
In-Reply-To: <227736@nixpkgs.nixlore.dev>
References: <227736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227736#issuecomment-1529027360
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build for me:
```
ightningcss> failures:
lightningcss> 
lightningcss> ---- bundler::tests::test_bundle stdout ----
lightningcss> thread 'bundler::tests::test_bundle' panicked at 'assertion failed: `(left == right)`
lightningcss>   left: `"@supports (foo: bar) or (color: red) {\n  .b {\n    color: green;\n  }\n}\n\n.a {\n  color: red;\n}\n"`,
lightningcss>  right: `"@supports (color: red) or (foo: bar) {\n  .b {\n    color: green;\n  }\n}\n\n.a {\n  color: red;\n}\n"`', src/bundler.rs:1101:5
lightningcss> note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
lightningcss> 
lightningcss> 
lightningcss> failures:
lightningcss>     bundler::tests::test_bundle
lightningcss> 
lightningcss> test result: FAILED. 98 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.14s
lightningcss> 
lightningcss> error: test failed, to rerun pass `--lib`
error: builder for '/nix/store/29phqhqhrsnxnapdd2xk30r2fgwq5gb8-lightningcss-1.20.0.drv' failed with exit code 101;
```
x86_64-linux
Is this test non-deterministic ?
