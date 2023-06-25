From: "mpilgrem" <mpilgrem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Changing pkgsMusl.haskell.compiler.ghc927 to .ghc945: segmentation fault with hsc2hs-created executable
Date: Sun, 25 Jun 2023 18:23:14 +0000
Message-ID: <239357.c1606210484@nixpkgs.nixlore.dev>
In-Reply-To: <239357@nixpkgs.nixlore.dev>
References: <239357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239357#issuecomment-1606210484
X-GitHub-Login: mpilgrem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a second step, I have added `hsc2hs` verbosity to the output. In each case, the step that builds the executable that fails segmentation (in the case of GHC 9.4.5)  looks very similar to me, with 9.4.5 substituting for 9.2.7 and different GHC boot package versions, accordingly.

The former (GHC 9.2.7) calls `gcc-wrapper-12.2.0/bin/cc` and the latter (GHC 9.4.5) calls `gcc-wrapper-12.3.0/bin/cc`.

GHC 9.2.7/Alpine 13.7.2 (passes)

~~~text
Executing: (@.stack-work/dist/x86_64-linux-dk4f31dc93c12465b48238129ec7324625/Cabal-3.6.3.0/build/simple-hsc2hs-test/simple-hsc2hs-test-tmp/hsc2hscall160-2.rsp) 
/nix/store/hx7djyc7ll74gj0ansrs92p59n7y2578-gcc-wrapper-12.2.0/bin/cc 
.stack-work/dist/x86_64-linux-dk4f31dc93c12465b48238129ec7324625/Cabal-3.6.3.0/build/simple-hsc2hs-test/simple-hsc2hs-test-tmp/Lib_hsc_make.o
.stack-work/dist/x86_64-linux-dk4f31dc93c12465b48238129ec7324625/Cabal-3.6.3.0/build/simple-hsc2hs-test/simple-hsc2hs-test-tmp/Lib_hsc_utils.o 
-o .stack-work/dist/x86_64-linux-dk4f31dc93c12465b48238129ec7324625/Cabal-3.6.3.0/build/simple-hsc2hs-test/simple-hsc2hs-test-tmp/Lib_hsc_make 
-L/lib 
-L/usr/lib 
-Wl,-R,/lib 
-Wl,-R,/usr/lib 
-L/nix/store/z7z6kw76wnp86r7k9srxzkl3aaa7nn6r-ghc-musl-9.2.7/lib/ghc-9.2.7/base-4.16.4.0 
-L/nix/store/xclfsa4ag6vsbxh4kmlv771q1sndin24-musl-iconv-1.2.3/lib 
-Wl,-R,/nix/store/z7z6kw76wnp86r7k9srxzkl3aaa7nn6r-ghc-musl-9.2.7/lib/ghc-9.2.7/base-4.16.4.0 
-Wl,-R,/nix/store/xclfsa4ag6vsbxh4kmlv771q1sndin24-musl-iconv-1.2.3/lib 
-L/nix/store/z7z6kw76wnp86r7k9srxzkl3aaa7nn6r-ghc-musl-9.2.7/lib/ghc-9.2.7/ghc-bignum-1.2 
-L/nix/store/mmxzxfn2k32qdn47vpvkc67yncq6lyfn-gmp-with-cxx-6.2.1/lib 
-Wl,-R,/nix/store/z7z6kw76wnp86r7k9srxzkl3aaa7nn6r-ghc-musl-9.2.7/lib/ghc-9.2.7/ghc-bignum-1.2 
-Wl,-R,/nix/store/mmxzxfn2k32qdn47vpvkc67yncq6lyfn-gmp-with-cxx-6.2.1/lib 
-lgmp 
-L/nix/store/z7z6kw76wnp86r7k9srxzkl3aaa7nn6r-ghc-musl-9.2.7/lib/ghc-9.2.7/ghc-prim-0.8.0 
-Wl,-R,/nix/store/z7z6kw76wnp86r7k9srxzkl3aaa7nn6r-ghc-musl-9.2.7/lib/ghc-9.2.7/ghc-prim-0.8.0 
-lc 
-lm 
-L/nix/store/z7z6kw76wnp86r7k9srxzkl3aaa7nn6r-ghc-musl-9.2.7/lib/ghc-9.2.7/rts 
-L/nix/store/qzhyx755hlawwlaldgmg1cc9734nj09l-libffi-3.4.4/lib 
-Wl,-R,/nix/store/z7z6kw76wnp86r7k9srxzkl3aaa7nn6r-ghc-musl-9.2.7/lib/ghc-9.2.7/rts 
-Wl,-R,/nix/store/qzhyx755hlawwlaldgmg1cc9734nj09l-libffi-3.4.4/lib 
-lm 
-lrt 
-ldl 
-lffi
~~~

GHC 9.4.5/Alpine 3.18.2 (executable segfaults when run)

~~~text
Executing: (@.stack-work/dist/x86_64-linux-dkbbc7701fbbddb5591b4899472412e28d/Cabal-3.8.1.0/build/simple-hsc2hs-test/simple-hsc2hs-test-tmp/hsc2hscall174-2.rsp)
/nix/store/lb6ppdjg4wrpzdk994pnp53xhjrn53qa-gcc-wrapper-12.3.0/bin/cc
.stack-work/dist/x86_64-linux-dkbbc7701fbbddb5591b4899472412e28d/Cabal-3.8.1.0/build/simple-hsc2hs-test/simple-hsc2hs-test-tmp/Lib_hsc_make.o 
.stack-work/dist/x86_64-linux-dkbbc7701fbbddb5591b4899472412e28d/Cabal-3.8.1.0/build/simple-hsc2hs-test/simple-hsc2hs-test-tmp/Lib_hsc_utils.o
-o .stack-work/dist/x86_64-linux-dkbbc7701fbbddb5591b4899472412e28d/Cabal-3.8.1.0/build/simple-hsc2hs-test/simple-hsc2hs-test-tmp/Lib_hsc_make
-L/lib
-L/usr/lib 
-Wl,-R,/lib 
-Wl,-R,/usr/lib 
-L/nix/store/wglsb50rz27mqffxikmjcvbi64rh7kk1-ghc-musl-9.4.5/lib/ghc-9.4.5/base-4.17.1.0 
-L/nix/store/yrifsrp9qdzl37g4igfi5yamxn9k50kn-musl-iconv-1.2.3/lib 
-Wl,-R,/nix/store/wglsb50rz27mqffxikmjcvbi64rh7kk1-ghc-musl-9.4.5/lib/ghc-9.4.5/base-4.17.1.0 
-Wl,-R,/nix/store/yrifsrp9qdzl37g4igfi5yamxn9k50kn-musl-iconv-1.2.3/lib 
-L/nix/store/wglsb50rz27mqffxikmjcvbi64rh7kk1-ghc-musl-9.4.5/lib/ghc-9.4.5/ghc-bignum-1.3 
-L/nix/store/09py17b9ba8jkfardf1dib1hpxvhdwb3-gmp-with-cxx-6.2.1/lib 
-Wl,-R,/nix/store/wglsb50rz27mqffxikmjcvbi64rh7kk1-ghc-musl-9.4.5/lib/ghc-9.4.5/ghc-bignum-1.3 
-Wl,-R,/nix/store/09py17b9ba8jkfardf1dib1hpxvhdwb3-gmp-with-cxx-6.2.1/lib 
-lgmp 
-L/nix/store/wglsb50rz27mqffxikmjcvbi64rh7kk1-ghc-musl-9.4.5/lib/ghc-9.4.5/ghc-prim-0.9.0 
-Wl,-R,/nix/store/wglsb50rz27mqffxikmjcvbi64rh7kk1-ghc-musl-9.4.5/lib/ghc-9.4.5/ghc-prim-0.9.0 
-lc 
-lm 
-L/nix/store/wglsb50rz27mqffxikmjcvbi64rh7kk1-ghc-musl-9.4.5/lib/ghc-9.4.5/rts 
-L/nix/store/pnw21w9arlyhzl5q4y9kw00jmgdi5iza-libffi-3.4.4/lib 
-Wl,-R,/nix/store/wglsb50rz27mqffxikmjcvbi64rh7kk1-ghc-musl-9.4.5/lib/ghc-9.4.5/rts 
-Wl,-R,/nix/store/pnw21w9arlyhzl5q4y9kw00jmgdi5iza-libffi-3.4.4/lib 
-lm 
-lrt 
-ldl 
-lffi
~~~

I understand (if ChatGPT is reliable) that the `-L` options specify where to look for libraries; the `-Wl,-R,` options specify runtime library seach paths (`-Wl` passing the `-R` option to the linker); the `-l` options specify libraries to be linked against (`libgmp`, `libc`, `libm` (x2), `librt`, `libdl` and `libffi`).
