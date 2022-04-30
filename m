From: "lovek323" <lovek323@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: enable tests
Date: Sat, 30 Apr 2022 05:30:31 +0000
Message-ID: <170828.r958445128@nixpkgs.nixlore.dev>
In-Reply-To: <170828@nixpkgs.nixlore.dev>
References: <170828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170828#pullrequestreview-958445128
X-GitHub-Login: lovek323
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree, it would be awesome to have tests for this package, but it failed when I tested it on `aarch64-darwin`.

```
nix-build -A curl && ./result-bin/bin/curl https://www.icanhazip.com && unlink ./result-bin
nix-build -A curlFull && ./result-bin/bin/curl https://www.icanhazip.com && unlink ./result-bin
```

Let me know if there's a better way to test these things, I'm keen to learn more.

Failures for `aarch64-darwin`:

```
TESTFAIL: These test cases failed: 1453

make[1]: *** [Makefile:807: quiet-test] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-curl-7.82.0.drv-0/curl-7.82.0/tests'
make: *** [Makefile:1676: test] Error 2
error: builder for '/nix/store/zjgza82mkllgc9dnfmvxxvc2w3fxr06x-curl-7.82.0.drv' failed with exit code 2;
       last 10 log lines:
       > Use of uninitialized value $USER in substitution iterator at ./runtests.pl line 3416.
       > Use of uninitialized value $USER in substitution iterator at ./runtests.pl line 3416.
       > TESTDONE: 1474 tests were considered during 415 seconds.
       > TESTDONE: 97 tests out of 98 reported OK: 98%
       >
       > TESTFAIL: These test cases failed: 1453
       >
       > make[1]: *** [Makefile:807: quiet-test] Error 1
       > make[1]: Leaving directory '/private/tmp/nix-build-curl-7.82.0.drv-0/curl-7.82.0/tests'
       > make: *** [Makefile:1676: test] Error 2
       For full logs, run 'nix log /nix/store/zjgza82mkllgc9dnfmvxxvc2w3fxr06x-curl-7.82.0.drv'.
error: 1 dependencies of derivation '/nix/store/gyqcbzp0sbg3impay44580xmish9lnvj-bootstrap-stage2-stdenv-darwin.drv' failed to build
error: 1 dependencies of derivation '/nix/store/kwgg03wbrqaq908h4r5chxdfgi6w7nv7-bootstrap-stage2-stdenv-darwin.drv' failed to build
error: 1 dependencies of derivation '/nix/store/42f2ijq4rsjmm9jj7b7pfsipwp5n4d9k-bootstrap-stage3-stdenv-darwin.drv' failed to build
error: 1 dependencies of derivation '/nix/store/dri4h73yn430nah6zgv69vxq9yg36nai-bootstrap-stage3-stdenv-darwin.drv' failed to build
error: 1 dependencies of derivation '/nix/store/iz7sy49myhyq2mnnwkak9bk1ds79brxb-adv_cmds-119.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9qfb59hqlc4bysgyag37ggzj1317na8v-bash-5.1-p16.drv' failed to build
error: 1 dependencies of derivation '/nix/store/y8hw0czbnlmhqk9gi1fbrqk74zahmr4n-bzip2-1.0.6.0.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/i8fkkvjnykvag0haz2j7ldgxp6nbpzfv-cctools-binutils-darwin-949.0.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/7m226610nyzz4g59wkpap7n8sn11wg66-clang-wrapper-11.1.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8q7xla0ns5f1xkcddnrsjm8vgqcgkr5c-coreutils-9.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/l8qy0s5pmighwk49ghcb6qi4qh0584qx-fix-darwin-dylib-names-hook.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8dyyibsl9cm7pynd1626hgd3ifzxqjjs-gnugrep-3.7.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8v3rrbbf0izlcgxkhrsk8appbvzh0rjx-libffi-3.4.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8w76sjflz5pr1fcyazlivpmkh176rl9s-libiconv-50.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1y03jc6bn3h8y5xrqiwm23r4hsnxr8xl-libxml2-2.9.13.drv' failed to build
error: 1 dependencies of derivation '/nix/store/lrl4j63vmk7vz6x5r9swcgag8gkgjpby-llvm-11.1.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/401mvb9q1bfnb2qh1xn5mipr76k5z5da-ncurses-6.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/hlyf39f4rrbd8bvgbr1f8hk9j1drq6n1-xz-5.2.5.drv' failed to build
error: 1 dependencies of derivation '/nix/store/qb71sfv8ydh1ba3csklvlg0ihg9c20cg-zlib-1.2.12.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1bmzp9j42dwjryvvn3gsfgfkr03xvi53-curl-7.82.0.drv' failed to build
```
