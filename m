From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Re-add ghcjs
Date: Fri, 13 Aug 2021 20:46:12 +0000
Message-ID: <133271.c898711778@nixpkgs.nixlore.dev>
In-Reply-To: <133271@nixpkgs.nixlore.dev>
References: <133271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133271#issuecomment-898711778
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I can work around the `Version mismatch` error in my previous comment with an awful hack: `sed -i 's/Version:        8.10.5/Version: 8.10.4/' ghcjs.cabal` in `configured-ghcjs-src.nix`. Now both versions are 8.10.4.

Next error I run into:
```
configuring package: ghc-prim
/build/configured-ghcjs-src/lib/boot/pkg/ghc-prim$ /nix/store/kp4hnhfkd7c6gf3fnb8z897nwnpvg5w7-ghc-8.10.4/bin/ghc "Setup.hs"
[1 of 1] Compiling Main             ( Setup.hs, Setup.o )

Setup.hs:18:1: warning: [-Wdeprecations]
    Module `System.Cmd' is deprecated: Use "System.Process" instead
   |
18 | import System.Cmd
   | ^^^^^^^^^^^^^^^^^
Linking Setup ...
/nix/store/hy3lz2vfv9qq2v5jz9nzlx6mmiaq79rj-binutils-2.35.1/bin/ld.gold: warning: /nix/store/cvr0kjg2q7z2wwhjblx6c73rv422k8cm-glibc-2.33-47/lib/crt1.o: unknown program property type 0xc0008002 in .note.gnu.property section
/build/configured-ghcjs-src/lib/boot/pkg/ghc-prim$ ./Setup "configure" "--global" "--ghcjs" "--builddir" "dist" "--with-compiler" "/nix/store/zsvkx2hvl731ahyskxas94bf1b25gg8f-ghcjs-8.10.5/bin/ghcjs" "--with-hc-pkg" "/nix/store/zsvkx2hvl731ahyskxas94bf1b25gg8f-ghcjs-8.10.5/bin/ghcjs-pkg" "--with-haddock" "/nix/store/zsvkx2hvl731ahyskxas94bf1b25gg8f-ghcjs-8.10.5/bin/haddock" "--with-gcc" "/nix/store/zsvkx2hvl731ahyskxas94bf1b25gg8f-ghcjs-8.10.5/lib/bin/emcc" "--prefix" "/nix/store/zsvkx2hvl731ahyskxas94bf1b25gg8f-ghcjs-8.10.5" "--configure-option" "--host=js-unknown-ghcjs" "--ghcjs-options=-fwrite-ide-info" "--enable-debug-info" "--disable-library-stripping" "--disable-executable-stripping" "-fghci" "--enable-profiling" "--enable-shared"
Configuring ghc-prim-0.6.1...
/build/configured-ghcjs-src/lib/boot/pkg/ghc-prim$ ./Setup "build"
Preprocessing library for ghc-prim-0.6.1..
Building library for ghc-prim-0.6.1..
ghcjs: could not execute: /nix/store/bmq11559lj1mzfb6i0yvqdvw7sl9sgsm-emscripten-2.0.10/upstream/bin/clang
fatal: program ./Setup returned a nonzero exit code
note: keeping build directory '/tmp/nix-build-ghcjs-8.10.5.drv-31'
builder for '/nix/store/vj2syrraxfjpynzhbj88jcfj4scv2815-ghcjs-8.10.5.drv' failed with exit code 1
error: build of '/nix/store/vj2syrraxfjpynzhbj88jcfj4scv2815-ghcjs-8.10.5.drv' failed
```

(Edit to add:) The direct cause of the error is that `/nix/store/bmq11559lj1mzfb6i0yvqdvw7sl9sgsm-emscripten-2.0.10/upstream/bin/clang` doesn't exist:
```
falsifian moth nixpkgs $ ls /nix/store/bmq11559lj1mzfb6i0yvqdvw7sl9sgsm-emscripten-2.0.10{,/bin}
/nix/store/bmq11559lj1mzfb6i0yvqdvw7sl9sgsm-emscripten-2.0.10:
bin  share

/nix/store/bmq11559lj1mzfb6i0yvqdvw7sl9sgsm-emscripten-2.0.10/bin:
em++       emar          emcc     emconfigure  emranlib  emscons
em-config  embuilder.py  emcmake  emmake       emrun
```

At this point I don't think I have time to get it working; I'll just find some other way to run ghcjs. I will close this issue, but if anyone else feels like taking over, feel free to re-open!
