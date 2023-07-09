From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: our gcc-unwrapped expression is illegible
Date: Sun, 09 Jul 2023 07:21:38 +0000
Message-ID: <242336.c1627631216@nixpkgs.nixlore.dev>
In-Reply-To: <242336@nixpkgs.nixlore.dev>
References: <242336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242336#issuecomment-1627631216
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's important to keep in mind (or even better - document them somewhere) the assumptions, the requirements and the principles of solving complex problems. I see `gcc` packaging as a complex problem.

I have a few requirements in my head that don't match with current `nixpkgs` implementation and thus make questions of the implementation details secondary:

1. native bootstrap and cross-bootstrap are quite different today.

    In native case we incrementally build `nixpkgs` out of `bootstrap-tools` pieces of toolchain and swap them live. In cross-case we have to cross-compile target `gcc` and target `libc` both, and then switch them in a lockstep. I find cross model easier to reason about even if we don't implement it completely today.

2.  I think swapping components piecewise is a broken model.

     It just does not work for cross, it produces dubious native results. I find it symptomatic that we have to patchelf `ld`, wipe references off `libunistring`, mix binaries from different worlds and play games with `sysroot`, `-B` paths to just keep things compiling. And we still get it wrong today.

    Piecewise model makes certain things even more complicated: `LTO`-bootstrap (built `gcc` itself with `LTO`, enable `lto` plugin in `binutils` itself) sounds like a simple and natural thing for `nixpkgs`. But it's hard to implement on top of current scheme: there is always a hazard of mixing new `libc` from a plugin with old `libc` from `gcc` (or the other way around, we never build them both).

    Piecewise model probably breaks our feature detection in `gcc` as it detects at best wrong (or incomplete) `libc`'s features.

3. Our final result of the bootstrap is still unclean.

    For example we have a runtime closure with 2 `libgcc` libs:

    ```
    $ nix path-info -r $(nix-build -A re2c) |& unnix |& fgrep libgcc
    /<<NIX>>/xgcc-12.3.0-libgcc
    /<<NIX>>/gcc-12.3.0-libgcc
   ```
   This is a manifestation of `gcc->glibc->gcc` unbroken dependency circle.

   Or as another example our cross-compilers just don't satisfy basic requirements to even build correctly. For example both `pkgsCross.aarch64-multiplatform.gcc11` and `pkgsCross.aarch64-multiplatform.gcc13` fail to build against current `gcc12` compiler:
   ```
   build --no-link -f. pkgsCross.aarch64-multiplatform.gcc11 pkgsCross.aarch64-multiplatform.gcc13 --keep-going
   error: builder for '/nix/store/ma6g1z8r0rjglc5vn5ifsvkmhjad4kdn-gcc-aarch64-unknown-linux-gnu-11.4.0.drv' failed with exit code 2;
       last 10 log lines:
       >     < /build/gcc-11.4.0/libstdc++-v3/../libgcc/gthr-posix.h > aarch64-unknown-linux-gnu/bits/gthr-posix.h
       > sed -e 's/\(UNUSED\)/_GLIBCXX_\1/g' \
       >     -e 's/\(GCC[ABCDEFGHIJKLMNOPQRSTUVWXYZ_]*_H\)/_GLIBCXX_\1/g' \
       >     -e 's/SUPPORTS_WEAK/__GXX_WEAK__/g' \
       >     -e 's/\([ABCDEFGHIJKLMNOPQRSTUVWXYZ_]*USE_WEAK\)/_GLIBCXX_\1/g' \
       >     -e 's,^#include "\(.*\)",#include <bits/\1>,g' \
       >     < /build/gcc-11.4.0/libstdc++-v3/../libgcc/gthr-posix.h > aarch64-unknown-linux-gnu/bits/gthr-default.h
       > make[2]: Leaving directory '/build/build/aarch64-unknown-linux-gnu/libstdc++-v3/include'
       > make[1]: Leaving directory '/build/build'
       > make: *** [Makefile:974: all] Error 2
       For full logs, run 'nix log /nix/store/ma6g1z8r0rjglc5vn5ifsvkmhjad4kdn-gcc-aarch64-unknown-linux-gnu-11.4.0.drv'.
   error: builder for '/nix/store/fqck696srdzk73mlfllflwklaw3ddgwr-gcc-aarch64-unknown-linux-gnu-13.1.0.drv' failed with exit code 2;
       last 10 log lines:
       > make[2]: *** [../../../gcc-13.1.0/libgcc/shared-object.mk:14: truncdfbf2.o] Error 1
       > In file included from ../../../gcc-13.1.0/libgcc/soft-fp/truncsfbf2.c:30:
       > ../../../gcc-13.1.0/libgcc/soft-fp/brain.h:62:1: error: unable to emulate 'BF'
       >    62 | typedef float BFtype __attribute__ ((mode (BF)));
       >       | ^~~~~~~
       > make[2]: *** [../../../gcc-13.1.0/libgcc/shared-object.mk:14: truncsfbf2.o] Error 1
       > make[2]: Leaving directory '/build/build/aarch64-unknown-linux-gnu/libgcc'
       > make[1]: *** [Makefile:14026: all-target-libgcc] Error 2
       > make[1]: Leaving directory '/build/build'
       > make: *** [Makefile:1040: all] Error 2
       For full logs, run 'nix log /nix/store/fqck696srdzk73mlfllflwklaw3ddgwr-gcc-aarch64-unknown-linux-gnu-13.1.0.drv'.
   ```
   I think this happens because building `target-gcc` (and it'slibraries) requires the same version of `cross-gcc` to be present.

With this context I don't think it matters much if you move target libraries out to a separate derivation (and make the build even more deviating from upstream) or use a booter `gcc` driver even more different from what `gcc` expects today. Incidentally I removed a standalone `libgcc` [recently](https://github.com/NixOS/nixpkgs/commit/9818d120be614c478f569c21d4b9d358632e651e) because it was completely broken.

Both will probably increase amount of `.nix` code to "just build the thing" and violate more upstream assumptions along the way. You can violate only so many of them to have a working result :) I don't think solving the problem purely downstream is a viable option.
