From: "mpilgrem" <mpilgrem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Changing pkgsMusl.haskell.compiler.ghc927 to .ghc945: segmentation fault with hsc2hs-created executable
Date: Sun, 25 Jun 2023 17:06:03 +0000
Message-ID: <239357.c1606163315@nixpkgs.nixlore.dev>
In-Reply-To: <239357@nixpkgs.nixlore.dev>
References: <239357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239357#issuecomment-1606163315
X-GitHub-Login: mpilgrem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a first step, to my 'test' respository, I added package `simple-hsc2hs-test` which uses a simple `Lib.hsc` file (so simple, the `*.hsc` file itself uses no hsc2hs functionality). Same result (pass on GHC 9.2.7/Alpine 13.7.2; segmentation fault on GHC 9.4.5/Apline 13.8.2). I also turned on full Stack and Cabal (the library) 'normal' verbosity.

*   `hsc2hs` has supported response files by passing `@<file_path_to_response_file>` since 0.68.5. GHC 9.2.7 and GHC 9.4.5 come with hsc2hs 0.68.8; and
*   Cabal makes use of that facility, but does not output the content of the response file EDIT: unless Cabal verbosity is set to 'deafening'. 'Normal' Cabal verbosity is opaque. All you get is:
    ~~~text
    [info] Preprocessing executable 'simple-hsc2hs-test' for simple-hsc2hs-test-0.1.0.0..
    [info] creating
    [info] .stack-work/dist/x86_64-linux-dkbbc7701fbbddb5591b4899472412e28d/Cabal-3.8.1.0/build/simple-hsc2hs-test/simple-hsc2hs-test-tmp
    [info] /bin/hsc2hs '@.stack-work/dist/x86_64-linux-dkbbc7701fbbddb5591b4899472412e28d/Cabal-3.8.1.0/build/simple-hsc2hs-test/simple-hsc2hs-test-tmp/hsc2hs-response167-2.txt'
    [warn] running .stack-work/dist/x86_64-linux-dkbbc7701fbbddb5591b4899472412e28d/Cabal-3.8.1.0/build/simple-hsc2hs-test/simple-hsc2hs-test-tmp/Lib_hsc_make failed (exit code -11)
    [warn] rsp file was: ".stack-work/dist/x86_64-linux-dkbbc7701fbbddb5591b4899472412e28d/Cabal-3.8.1.0/build/simple-hsc2hs-test/simple-hsc2hs-test-tmp/hsc2hscall174-3.rsp"
    [warn] output file:".stack-work/dist/x86_64-linux-dkbbc7701fbbddb5591b4899472412e28d/Cabal-3.8.1.0/build/simple-hsc2hs-test/simple-hsc2hs-test-tmp/Lib.hs"
    [warn] command was: .stack-work/dist/x86_64-linux-dkbbc7701fbbddb5591b4899472412e28d/Cabal-3.8.1.0/build/simple-hsc2hs-test/simple-hsc2hs-test-tmp/Lib_hsc_make  >.stack-work/dist/x86_64-linux-dkbbc7701fbbddb5591b4899472412e28d/Cabal-3.8.1.0/build/simple-hsc2hs-test/simple-hsc2hs-test-tmp/Lib.hs
    [warn] error:
    ~~~

EDIT: With Cabal verbosity at deafening, the contents of the response file are reported as:
~~~text
--cflag=-D__GLASGOW_HASKELL__=904
--cflag=-Dlinux_BUILD_OS=1
--cflag=-Dx86_64_BUILD_ARCH=1
--cflag=-Dlinux_HOST_OS=1
--cflag=-Dx86_64_HOST_ARCH=1
--cflag=-I/usr/include
--cflag=-I/usr/include
--cflag=-I.stack-work/dist/x86_64-linux-dkbbc7701fbbddb5591b4899472412e28d/Cabal-3.8.1.0/build/simple-hsc2hs-test/autogen
--cflag=-I.stack-work/dist/x86_64-linux-dkbbc7701fbbddb5591b4899472412e28d/Cabal-3.8.1.0/build/global-autogen
--cflag=-include
--cflag=.stack-work/dist/x86_64-linux-dkbbc7701fbbddb5591b4899472412e28d/Cabal-3.8.1.0/build/simple-hsc2hs-test/autogen/cabal_macros.h
--lflag=-L/lib
--lflag=-L/usr/lib
--lflag=-Wl,-R,/lib
--lflag=-Wl,-R,/usr/lib
--cflag=-I/nix/store/yrifsrp9qdzl37g4igfi5yamxn9k50kn-musl-iconv-1.2.3/include
--cflag=-I/nix/store/wglsb50rz27mqffxikmjcvbi64rh7kk1-ghc-musl-9.4.5/lib/ghc-9.4.5/base-4.17.1.0/include
--cflag=-I/nix/store/4rxddkc6dv61pvmqxa61n13xd79w3s3k-gmp-with-cxx-6.2.1-dev/include
--cflag=-I/nix/store/wglsb50rz27mqffxikmjcvbi64rh7kk1-ghc-musl-9.4.5/lib/ghc-9.4.5/ghc-bignum-1.3/include
--cflag=-I/nix/store/wglsb50rz27mqffxikmjcvbi64rh7kk1-ghc-musl-9.4.5/lib/ghc-9.4.5/rts/include
--cflag=-I/nix/store/nl33i58lqpid7mxk275f08bw4wpkkci2-libffi-3.4.4-dev/include
--lflag=-L/nix/store/wglsb50rz27mqffxikmjcvbi64rh7kk1-ghc-musl-9.4.5/lib/ghc-9.4.5/base-4.17.1.0
--lflag=-L/nix/store/yrifsrp9qdzl37g4igfi5yamxn9k50kn-musl-iconv-1.2.3/lib
--lflag=-Wl,-R,/nix/store/wglsb50rz27mqffxikmjcvbi64rh7kk1-ghc-musl-9.4.5/lib/ghc-9.4.5/base-4.17.1.0
--lflag=-Wl,-R,/nix/store/yrifsrp9qdzl37g4igfi5yamxn9k50kn-musl-iconv-1.2.3/lib
--lflag=-L/nix/store/wglsb50rz27mqffxikmjcvbi64rh7kk1-ghc-musl-9.4.5/lib/ghc-9.4.5/ghc-bignum-1.3
--lflag=-L/nix/store/09py17b9ba8jkfardf1dib1hpxvhdwb3-gmp-with-cxx-6.2.1/lib
--lflag=-Wl,-R,/nix/store/wglsb50rz27mqffxikmjcvbi64rh7kk1-ghc-musl-9.4.5/lib/ghc-9.4.5/ghc-bignum-1.3
--lflag=-Wl,-R,/nix/store/09py17b9ba8jkfardf1dib1hpxvhdwb3-gmp-with-cxx-6.2.1/lib
--lflag=-lgmp
--lflag=-L/nix/store/wglsb50rz27mqffxikmjcvbi64rh7kk1-ghc-musl-9.4.5/lib/ghc-9.4.5/ghc-prim-0.9.0
--lflag=-Wl,-R,/nix/store/wglsb50rz27mqffxikmjcvbi64rh7kk1-ghc-musl-9.4.5/lib/ghc-9.4.5/ghc-prim-0.9.0
--lflag=-lc
--lflag=-lm
--lflag=-L/nix/store/wglsb50rz27mqffxikmjcvbi64rh7kk1-ghc-musl-9.4.5/lib/ghc-9.4.5/rts
--lflag=-L/nix/store/pnw21w9arlyhzl5q4y9kw00jmgdi5iza-libffi-3.4.4/lib
--lflag=-Wl,-R,/nix/store/wglsb50rz27mqffxikmjcvbi64rh7kk1-ghc-musl-9.4.5/lib/ghc-9.4.5/rts
--lflag=-Wl,-R,/nix/store/pnw21w9arlyhzl5q4y9kw00jmgdi5iza-libffi-3.4.4/lib
--lflag=-lm
--lflag=-lrt
--lflag=-ldl
--lflag=-lffi
--cc=/nix/store/lb6ppdjg4wrpzdk994pnp53xhjrn53qa-gcc-wrapper-12.3.0/bin/cc
--ld=/nix/store/lb6ppdjg4wrpzdk994pnp53xhjrn53qa-gcc-wrapper-12.3.0/bin/cc
 -o
.stack-work/dist/x86_64-linux-dkbbc7701fbbddb5591b4899472412e28d/Cabal-3.8.1.0/build/simple-hsc2hs-test/simple-hsc2hs-test-tmp/Lib.hs
app/Lib.hsc
~~~
