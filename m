From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] z3: add 4.11
Date: Mon, 29 Aug 2022 18:07:34 +0000
Message-ID: <188650.c1230676230@nixpkgs.nixlore.dev>
In-Reply-To: <188650@nixpkgs.nixlore.dev>
References: <188650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188650#issuecomment-1230676230
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On macos 10.15, `haskellPackages.z3` fails to build with:

```
...
rsp file was: "dist/build/Z3/Base/hsc2hscall66303-0.rsp"
command was: /nix/store/md0r2kkc0wg2gk18aaim529krci9kv3w-clang-wrapper-11.1.0/bin/clang -c dist/build/Z3/Base/C_hsc_make.c -o dist/build/Z3/Base/C_hsc_make.o --target=x86_64-apple-darwin --target=x86_64-apple-darwin --target=x86_64-apple-darwin -D__GLASGOW_HASKELL__=900 -Ddarwin_BUILD_OS=1 -Dx86_64_BUILD_ARCH=1 -Ddarwin_HOST_OS=1
error: C.hsc:97:16: error: use of undeclared identifier 'Z3_TRUE'; did you mean 'Z3_L_TRUE'?
    hsc_const (Z3_TRUE);
               ^~~~~~~
               Z3_L_TRUE
...
```

`haskellPackages.hz3` fails with

```
command was: /nix/store/md0r2kkc0wg2gk18aaim529krci9kv3w-clang-wrapper-11.1.0/bin/clang -c dist/build/Z3/Base/C_hsc_make.c -o dist/build/Z3/Base/C_hsc_make.o --target=x86_64-apple-darwin --target=x86_64-apple-darwin --target=x86_64-apple-darwin -D__GLASGOW_HASKELL__=900 -Ddarwin_BUILD_OS=1 -Dx86_64_BUILD_ARCH=1 -Ddarwin_HOST_OS=1 -Dx86_64_HOST_ARCH=1 -I/nix/store/xswg6w8i4yqg42fwkxb9h4j0c1wy4c3a-libiconv-50/include -I/nix/store/3gfbbcsckbwnnfv88x65rz3p5m0341av-libcxx-11.1.0-dev/include -I/nix/store/p600pqbkplffl3308062m3zamv12vrmc-libcxxabi-11.1.0-dev/include -I/nix/store/wfjf40i1zq2iq6yycmypnam2h9gc7yi0-compiler-rt-libc-11.1.0-dev/include -I/nix/store/sl8lj3qlzn08z4c0qhpr7r213jnm2sxx-z3-4.11.0-dev/include -I/nix/store/rzlg143rlb1sw8bdhl7zhqxz5glfghr7-python-2.7.18/include -I/nix/store/xswg6w8i4yqg42fwkxb9h4j0c1wy4c3a-libiconv-50/include -I/nix/store/3gfbbcsckbwnnfv88x65rz3p5m0341av-libcxx-11.1.0-dev/include -I/nix/store/p600pqbkplffl3308062m3zamv12vrmc-libcxxabi-11.1.0-dev/include -I/nix/store/wfjf40i1zq2iq6yycmypnam2h9gc7yi0-compiler-rt-libc-11.1.0-dev/include -I/nix/store/sl8lj3qlzn08z4c0qhpr7r213jnm2sxx-z3-4.11.0-dev/include -I/nix/store/rzlg143rlb1sw8bdhl7zhqxz5glfghr7-python-2.7.18/include -Idist/build/autogen -Idist/build/global-autogen -include dist/build/autogen/cabal_macros.h -I/nix/store/xswg6w8i4yqg42fwkxb9h4j0c1wy4c3a-libiconv-50/include -I/nix/store/70ickbi8spka3r4canymndc1dc0h6smh-ghc-9.0.2/lib/ghc-9.0.2/base-4.15.1.0/include -I/nix/store/lk8dfi2ar8z8qg5xwc1dn5jcjmpr84l4-gmp-with-cxx-6.2.1-dev/include -I/nix/store/70ickbi8spka3r4canymndc1dc0h6smh-ghc-9.0.2/lib/ghc-9.0.2/ghc-bignum-1.1/include -I/nix/store/70ickbi8spka3r4canymndc1dc0h6smh-ghc-9.0.2/lib/ghc-9.0.2/include -I/nix/store/idbg76npjc6dljy0i5cij5dqilx3ppzx-libffi-3.4.2-dev/include -I/nix/store/70ickbi8spka3r4canymndc1dc0h6smh-ghc-9.0.2/lib/ghc-9.0.2/include/
error: C.hsc:95:16: error: use of undeclared identifier 'Z3_TRUE'; did you mean 'Z3_L_TRUE'?
    hsc_const (Z3_TRUE);
               ^~~~~~~
               Z3_L_TRUE
```

`haskellPackages.ntha` fails with

```
command was: /nix/store/md0r2kkc0wg2gk18aaim529krci9kv3w-clang-wrapper-11.1.0/bin/clang -c dist/build/Z3/Base/C_hsc_make.c -o dist/build/Z3/Base/C_hsc_make.o --target=x86_64-apple-darwin --target=x86_64-apple-darwin --target=x86_64-apple-darwin -D__GLASGOW_HASKELL__=900 -Ddarwin_BUILD_OS=1 -Dx86_64_BUILD_ARCH=1 -Ddarwin_HOST_OS=1 -Dx86_64_HOST_ARCH=1 -I/nix/store/xswg6w8i4yqg42fwkxb9h4j0c1wy4c3a-libiconv-50/include -I/nix/store/3gfbbcsckbwnnfv88x65rz3p5m0341av-libcxx-11.1.0-dev/include -I/nix/store/p600pqbkplffl3308062m3zamv12vrmc-libcxxabi-11.1.0-dev/include -I/nix/store/wfjf40i1zq2iq6yycmypnam2h9gc7yi0-compiler-rt-libc-11.1.0-dev/include -I/nix/store/c4i6xn02gfljkh7n84f0qm2nbk3a5bd7-python3-3.10.6/include -I/nix/store/sl8lj3qlzn08z4c0qhpr7r213jnm2sxx-z3-4.11.0-dev/include -I/nix/store/rzlg143rlb1sw8bdhl7zhqxz5glfghr7-python-2.7.18/include -I/nix/store/xswg6w8i4yqg42fwkxb9h4j0c1wy4c3a-libiconv-50/include -I/nix/store/3gfbbcsckbwnnfv88x65rz3p5m0341av-libcxx-11.1.0-dev/include -I/nix/store/p600pqbkplffl3308062m3zamv12vrmc-libcxxabi-11.1.0-dev/include -I/nix/store/wfjf40i1zq2iq6yycmypnam2h9gc7yi0-compiler-rt-libc-11.1.0-dev/include -I/nix/store/c4i6xn02gfljkh7n84f0qm2nbk3a5bd7-python3-3.10.6/include -I/nix/store/sl8lj3qlzn08z4c0qhpr7r213jnm2sxx-z3-4.11.0-dev/include -I/nix/store/rzlg143rlb1sw8bdhl7zhqxz5glfghr7-python-2.7.18/include -Idist/build/autogen -Idist/build/global-autogen -include dist/build/autogen/cabal_macros.h -I/nix/store/xswg6w8i4yqg42fwkxb9h4j0c1wy4c3a-libiconv-50/include -I/nix/store/70ickbi8spka3r4canymndc1dc0h6smh-ghc-9.0.2/lib/ghc-9.0.2/base-4.15.1.0/include -I/nix/store/lk8dfi2ar8z8qg5xwc1dn5jcjmpr84l4-gmp-with-cxx-6.2.1-dev/include -I/nix/store/70ickbi8spka3r4canymndc1dc0h6smh-ghc-9.0.2/lib/ghc-9.0.2/ghc-bignum-1.1/include -I/nix/store/70ickbi8spka3r4canymndc1dc0h6smh-ghc-9.0.2/lib/ghc-9.0.2/include -I/nix/store/idbg76npjc6dljy0i5cij5dqilx3ppzx-libffi-3.4.2-dev/include -I/nix/store/70ickbi8spka3r4canymndc1dc0h6smh-ghc-9.0.2/lib/ghc-9.0.2/include/
error: C.hsc:97:16: error: use of undeclared identifier 'Z3_TRUE'; did you mean 'Z3_L_TRUE'?
    hsc_const (Z3_TRUE);
               ^~~~~~~
               Z3_L_TRUE
```
