From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hackagePackages: dontCheck cryptohash-sha512, dontCheck hnix-store-remote
Date: Thu, 31 Dec 2020 05:13:47 +0000
Message-ID: <108010.c752846830@nixpkgs.nixlore.dev>
In-Reply-To: <108010@nixpkgs.nixlore.dev>
References: <108010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108010#issuecomment-752846830
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I tried building `hnix-store-remote`, but it doesn't look like it is able to build:
```console
$ git rev-parse HEAD
2ad09b6771bc76f5691cbd612f847528daceff9a
$ NIXPKGS_ALLOW_BROKEN=1 nix-build -A haskellPackages.hnix-store-remote
these derivations will be built:
  /nix/store/fwg6v2p9f9mnrjvq6836v40pwbi69ai1-hnix-store-remote-0.3.0.0.drv
building '/nix/store/fwg6v2p9f9mnrjvq6836v40pwbi69ai1-hnix-store-remote-0.3.0.0.drv'...
setupCompilerEnvironmentPhase
Build with /nix/store/kfc4428g15gzv5xq4wi7vjs1m2qzkkqh-ghc-8.10.3.
unpacking sources
unpacking source archive /nix/store/vpkdq310w3bz1h3rml8106b1qanv2s9r-hnix-store-remote-0.3.0.0.tar.gz
source root is hnix-store-remote-0.3.0.0
setting SOURCE_DATE_EPOCH to timestamp 1000000000 of file hnix-store-remote-0.3.0.0/tests/Util.hs
patching sources
compileBuildDriverPhase
setupCompileFlags: -package-db=/build/setup-package.conf.d -j8 +RTS -A64M -RTS -threaded -rtsopts
[1 of 1] Compiling Main             ( /nix/store/4mdp8nhyfddh7bllbi7xszz7k9955n79-Setup.hs, /build/Main.o )
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/0mzmlb7sx5ynlx76ylfcw1l6k3gz6a6f-hnix-store-remote-0.3.0.0 --libdir=$prefix/lib/$compiler --libsubdir=$abi/$libname --docdir=/nix/store/q97drw4qk265478rhjkv5kk13m25j06f-hnix-store-remote-0.3.0.0-doc/share/doc/hnix-store-remote-0.3.0.0 --with-gcc=gcc --package-db=/build/package.conf.d --ghc-options=-j8 +RTS -A64M -RTS --disable-split-objs --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --disable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --ghc-option=-split-sections --extra-lib-dirs=/nix/store/diaimgl27ri62wkf44jxan3m5vpj4f1y-ncurses-6.2/lib --extra-lib-dirs=/nix/store/zb3fx7zx5pafnqk1c6nxk1fy84k3cnxz-libffi-3.3/lib --extra-lib-dirs=/nix/store/gk72n6pafkh603q9syxgj0i3pwp4fqf4-gmp-6.2.1/lib
Using Parsec parser
Configuring hnix-store-remote-0.3.0.0...
...
building
Preprocessing library for hnix-store-remote-0.3.0.0..
Building library for hnix-store-remote-0.3.0.0..
[1 of 8] Compiling System.Nix.Store.Remote.Binary ( src/System/Nix/Store/Remote/Binary.hs, dist/build/System/Nix/Store/Remote/Binary.o, dist/build/System/Nix/Store/Remote/Binary.dyn_o )
[2 of 8] Compiling System.Nix.Store.Remote.Builders ( src/System/Nix/Store/Remote/Builders.hs, dist/build/System/Nix/Store/Remote/Builders.o, dist/build/System/Nix/Store/Remote/Builders.dyn_o )
[3 of 8] Compiling System.Nix.Store.Remote.Parsers ( src/System/Nix/Store/Remote/Parsers.hs, dist/build/System/Nix/Store/Remote/Parsers.o, dist/build/System/Nix/Store/Remote/Parsers.dyn_o )

src/System/Nix/Store/Remote/Parsers.hs:37:13: error:
    • Variable not in scope:
        decodeBase32 :: Data.Text.Text -> Either String (Digest 'SHA256)
    • Perhaps you meant ‘encodeBase32’ (imported from System.Nix.Hash)
   |
37 |   digest <- decodeBase32 @'SHA256 <$> parseHash
   |             ^^^^^^^^^^^^

src/System/Nix/Store/Remote/Parsers.hs:49:20: error:
    Variable not in scope:
      mkNamedDigest
        :: Data.Text.Text
           -> Data.Text.Text -> Either String SomeNamedDigest
   |
49 | parseTypedDigest = mkNamedDigest <$> parseHashType <*> parseHash
   |                    ^^^^^^^^^^^^^
[4 of 8] Compiling System.Nix.Store.Remote.Types ( src/System/Nix/Store/Remote/Types.hs, dist/build/System/Nix/Store/Remote/Types.o, dist/build/System/Nix/Store/Remote/Types.dyn_o )
[5 of 8] Compiling System.Nix.Store.Remote.Util ( src/System/Nix/Store/Remote/Util.hs, dist/build/System/Nix/Store/Remote/Util.o, dist/build/System/Nix/Store/Remote/Util.dyn_o )

src/System/Nix/Store/Remote/Util.hs:27:1: error:
    Could not find module ‘System.Nix.Build’
    Perhaps you meant System.Nix.Util (from hnix-store-core-0.2.0.0)
    Use -v (or `:set -v` in ghci) to see a list of the files searched for.
   |
27 | import           System.Nix.Build
   | ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

builder for '/nix/store/fwg6v2p9f9mnrjvq6836v40pwbi69ai1-hnix-store-remote-0.3.0.0.drv' failed with exit code 1
error: build of '/nix/store/fwg6v2p9f9mnrjvq6836v40pwbi69ai1-hnix-store-remote-0.3.0.0.drv' failed
