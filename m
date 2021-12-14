From: "bergkvist" <bergkvist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] makeBinaryWrapper fixes for Darwin
Date: Tue, 14 Dec 2021 23:22:34 +0000
Message-ID: <150079.c994132734@nixpkgs.nixlore.dev>
In-Reply-To: <150079@nixpkgs.nixlore.dev>
References: <150079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150079#issuecomment-994132734
X-GitHub-Login: bergkvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to use sanitizers in tests on aarch64-darwin I would get:
```sh
# undefined behaviour sanitizer:
ld: file not found: /nix/store/bp55vzlmcyqcx9n08pkzslvks10zybwc-clang-wrapper-11.1.0/resource-root/lib/darwin/libclang_rt.ubsan_osx_dynamic.dylib

# address sanitizer:
ld: file not found: /nix/store/bp55vzlmcyqcx9n08pkzslvks10zybwc-clang-wrapper-11.1.0/resource-root/lib/darwin/libclang_rt.asan_osx_dynamic.dylib

# As we can see, they sanitizer libraries does not seem to exist:
$ ls /nix/store/bp55vzlmcyqcx9n08pkzslvks10zybwc-clang-wrapper-11.1.0/resource-root/lib/darwin/
libclang_rt.cc_kext.a  libclang_rt.osx.a
```
So I decided to disable sanitizers in aarch64-darwin tests.

The strange codesigner-errors disappeared once I added `cc` to the list of deps for makeBinaryWrapper, although then a new error occured:
```sh
$ nix-build -A makeBinaryWrapper.passthru.tests
these 12 derivations will be built:
  /nix/store/c878h9lm9pp97zz67149q87l947dpyna-envcheck.drv
  /nix/store/803j7571q1xz5dxmsrq9px988ig69ck5-test-wrapper_inherit-argv0.drv
  /nix/store/8x3yfs11shxrfbzwcd7zr3sbxcddxi6h-test-wrapper_env.drv
  /nix/store/dc95gz3a0dfgwfrxwg9iswhmf1hrr1bj-test-wrapper_basic.drv
  /nix/store/inlb4hrw8z7g3zh4y3qpkc0vhsa5q4wv-test-wrapper_invalid-env.drv
  /nix/store/ka9jrbh2zbsxkpp8mqv6mz2mjgr86675-test-wrapper_add-flags.drv
  /nix/store/n72dam3rxisk54fskjr3b81jvxn45vf6-test-wrapper_chdir.drv
  /nix/store/ppg4728yk0wjcmirqxra9ls8xmjq4pj5-test-wrapper_argv0.drv
  /nix/store/qayllqssv41m7ykfx4dhyfqcnkp1swgp-test-wrapper_suffix.drv
  /nix/store/rw661pcarbcznk6m3xfqnx2pcs9pkpf1-test-wrapper_prefix.drv
  /nix/store/xys5hq6xjm984fwzxm56c3zam6ij0g7d-test-wrapper_combination.drv
  /nix/store/6f2x1i7c6v38gmc6l7xbf36b04w1xzbf-make-binary-wrapper-test.drv
building '/nix/store/c878h9lm9pp97zz67149q87l947dpyna-envcheck.drv'...
/private/tmp/nix-build-envcheck.drv-0/ccXY1W9e.s:22:15: error: index must be an integer in range [-256, 255].
        ldr     x3, [x3, ___stack_chk_guard];momd
                         ^
/private/tmp/nix-build-envcheck.drv-0/ccXY1W9e.s:65:15: error: index must be an integer in range [-256, 255].
        ldr     x1, [x1, ___stack_chk_guard];momd
                         ^

error: builder for '/nix/store/c878h9lm9pp97zz67149q87l947dpyna-envcheck.drv' failed with exit code 1;
       last 7 log lines:
       > /private/tmp/nix-build-envcheck.drv-0/ccXY1W9e.s:22:15: error: index must be an integer in range [-256, 255].
       >         ldr     x3, [x3, ___stack_chk_guard];momd
       >                          ^
       > /private/tmp/nix-build-envcheck.drv-0/ccXY1W9e.s:65:15: error: index must be an integer in range [-256, 255].
       >         ldr     x1, [x1, ___stack_chk_guard];momd
       >                          ^
       >
       For full logs, run 'nix log /nix/store/c878h9lm9pp97zz67149q87l947dpyna-envcheck.drv'.
error: 1 dependencies of derivation '/nix/store/ka9jrbh2zbsxkpp8mqv6mz2mjgr86675-test-wrapper_add-flags.drv' failed to build
error: 1 dependencies of derivation '/nix/store/6f2x1i7c6v38gmc6l7xbf36b04w1xzbf-make-binary-wrapper-test.drv' failed to build
```
I don't really have a good explanation for these error messages.

For some reason, changing from `nativeBuildInputs = [ makeBinaryWrapper ]` to `buildInputs =  [ makeBinaryWrapper ]` in the tests made this error go away. 

But at least the errors are gone now, and the tests seem to succeed on aarch64-darwin, x86_64-darwin, aarch64-linux, x86_64-linux.

Sanitizers are now only enabled in tests (except for aarch64-darwin) by default - meaning you can expect a ~10x speedup of the wrappers compared to the bash wrappers.
