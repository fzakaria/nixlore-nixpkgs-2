From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Re-add ghcjs
Date: Thu, 12 Aug 2021 22:21:26 +0000
Message-ID: <133271.c898006310@nixpkgs.nixlore.dev>
In-Reply-To: <133271@nixpkgs.nixlore.dev>
References: <133271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133271#issuecomment-898006310
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some more progress. As of my previous comment, `${bootGhcjs}` builds; now I'm working on getting `buildPhase` in `development/compilers/ghcjs-ng/default.nix` to work.

Currently, I'm stuck on a confusing problem: when `ghcjs-boot` is running, the first package's `Setup` script complains that `ghcjs` and `ghcjs-pkg` were built with different ghc versions:
```
...
jodid25519@1.0.2 /nix/store/pwf36mvrl8hqqq0vkfksg0ikk430jbbs-ghcjs-8.10.5/lib/ghcjs-node/node_modules/jodid25519
source-map@0.2.0 /nix/store/pwf36mvrl8hqqq0vkfksg0ikk430jbbs-ghcjs-8.10.5/lib/ghcjs-node/node_modules/source-map
/nix/store/pwf36mvrl8hqqq0vkfksg0ikk430jbbs-ghcjs-8.10.5/lib$ current directory: /nix/store/pwf36mvrl8hqqq0vkfksg0ikk430jbbs-ghcjs-8.10.5/lib
/nix/store/pwf36mvrl8hqqq0vkfksg0ikk430jbbs-ghcjs-8.10.5/lib$ [ghc]: /nix/store/kp4hnhfkd7c6gf3fnb8z897nwnpvg5w7-ghc-8.10.4/bin/ghc "-c" "empty.c"
RTS prepared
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
/build/configured-ghcjs-src/lib/boot/pkg/ghc-prim$ ./Setup "configure" "--global" "--ghcjs" "--builddir" "dist" "--with-compiler" "/nix/store/pwf36mvrl8hqqq0vkfksg0ikk430jbbs-ghcjs-8.10.5/bin/ghcjs" "--with-hc-pkg" "/nix/store/pwf36mvrl8hqqq0vkfksg0ikk430jbbs-ghcjs-8.10.5/bin/ghcjs-pkg" "--with-haddock" "/nix/store/pwf36mvrl8hqqq0vkfksg0ikk430jbbs-ghcjs-8.10.5/bin/haddock" "--with-gcc" "/nix/store/pwf36mvrl8hqqq0vkfksg0ikk430jbbs-ghcjs-8.10.5/lib/bin/emcc" "--prefix" "/nix/store/pwf36mvrl8hqqq0vkfksg0ikk430jbbs-ghcjs-8.10.5" "--configure-option" "--host=js-unknown-ghcjs" "--ghcjs-options=-fwrite-ide-info" "--enable-debug-info" "--disable-library-stripping" "--disable-executable-stripping" "-fghci" "--enable-profiling" "--enable-shared"
Configuring ghc-prim-0.6.1...
Setup: Version mismatch between ghcjs and ghcjs-pkg:
/nix/store/pwf36mvrl8hqqq0vkfksg0ikk430jbbs-ghcjs-8.10.5/bin/ghcjs was built
with GHC version 8.10.4
/nix/store/pwf36mvrl8hqqq0vkfksg0ikk430jbbs-ghcjs-8.10.5/bin/ghcjs-pkg was
built with GHC version 8.10.5

fatal: program ./Setup returned a nonzero exit code
```

I don't understand how they could end up being built with different ghc versions. As far as I understand, both are built by `8.10/stage0.nix`, which I'm guessing simply asks `cabal` to build everything. I don't see any magic in `ghcjs.cabal` that indicates the `Executable ghcjs` and `Executable ghcjs-pkg` binaries should be built with different ghc versions. As far as I know, the only ghc 8.10.5 that's getting built is ghcjs itself.

The above output is from commit https://github.com/falsifian/nixpkgs/commit/492400ab28dac6f7ed97db4ba989500c6e647b9e, which fixes some other issues with running `boot-ghcjs`.
