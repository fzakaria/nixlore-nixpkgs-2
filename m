From: "ursi" <ursi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: spago-0.17.0 fails to build
Date: Wed, 11 Nov 2020 20:46:50 +0000
Message-ID: <103497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103497
X-GitHub-Login: ursi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`spago` fails to build

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-env -iA nixos.spago`

**Output**
```
installing 'spago-0.17.0'
these derivations will be built:
  /nix/store/5qwlkv0c6vrgnsxv9l8dgmzx0ln55p9a-binary-instances-1.0.1.drv
  /nix/store/fri9wfn5vcilys88c5v1f3vincgyakdb-github-0.26.drv
  /nix/store/qlgb0rvvzdclj53vn3b8wfrcp0bpx317-spago-0.17.0.drv
building '/nix/store/5qwlkv0c6vrgnsxv9l8dgmzx0ln55p9a-binary-instances-1.0.1.drv'...
setupCompilerEnvironmentPhase
Build with /nix/store/vydgrva7hyizaw8410ihmswk4b6mlbdj-ghc-8.8.4.
unpacking sources
unpacking source archive /nix/store/z03mpvfx2jfg8x6w0biwm0mzp8v9x4hk-binary-instances-1.0.1.tar.gz
source root is binary-instances-1.0.1
setting SOURCE_DATE_EPOCH to timestamp 1000000000 of file binary-instances-1.0.1/test/Tests.hs
patching sources
compileBuildDriverPhase
setupCompileFlags: -package-db=/build/setup-package.conf.d -j4 +RTS -A64M -RTS -threaded -rtsopts
[1 of 1] Compiling Main             ( Setup.hs, /build/Main.o )
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/2imnf5md2s5i3j9m1qik6g8k0lfs93xr-binary-instances-1.0.1 --libdir=$prefix/lib/$compiler --libsubdir=$abi/$libname --docdir=/nix/store/2wfjp97f80a0zgkxb992is3n1m5aaw0i-binary-instances-1.0.1-doc/share/doc/binary-instances-1.0.1 --with-gcc=gcc --package-db=/build/package.conf.d --ghc-options=-j4 +RTS -A64M -RTS --disable-split-objs --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --ghc-option=-split-sections --extra-lib-dirs=/nix/store/ilvkcyc9h6b5vg8yxi8gbkajc9044jms-ncurses-6.2/lib --extra-lib-dirs=/nix/store/nvjd9mkfqdzbgbw4gsrj98kvxda7piri-libffi-3.3/lib --extra-lib-dirs=/nix/store/m24r30pk12ckb1hsr9ylg6i7r64jbg38-gmp-6.2.0/lib
Using Parsec parser
Configuring binary-instances-1.0.1...
CallStack (from HasCallStack):
  die', called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:1022:20 in Cabal-3.0.1.0:Distribution.Simple.Configure
  configureFinalizedPackage, called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:475:12 in Cabal-3.0.1.0:Distribution.Simple.Configure
  configure, called at libraries/Cabal/Cabal/Distribution/Simple.hs:625:20 in Cabal-3.0.1.0:Distribution.Simple
  confHook, called at libraries/Cabal/Cabal/Distribution/Simple/UserHooks.hs:65:5 in Cabal-3.0.1.0:Distribution.Simple.UserHooks
  configureAction, called at libraries/Cabal/Cabal/Distribution/Simple.hs:180:19 in Cabal-3.0.1.0:Distribution.Simple
  defaultMainHelper, called at libraries/Cabal/Cabal/Distribution/Simple.hs:116:27 in Cabal-3.0.1.0:Distribution.Simple
  defaultMain, called at Setup.hs:2:8 in main:Main
Setup: Encountered missing or private dependencies:
quickcheck-instances >=0.3.25 && <0.4, time-compat >=1.9.4 && <1.10

builder for '/nix/store/5qwlkv0c6vrgnsxv9l8dgmzx0ln55p9a-binary-instances-1.0.1.drv' failed with exit code 1
cannot build derivation '/nix/store/fri9wfn5vcilys88c5v1f3vincgyakdb-github-0.26.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/qlgb0rvvzdclj53vn3b8wfrcp0bpx317-spago-0.17.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/qlgb0rvvzdclj53vn3b8wfrcp0bpx317-spago-0.17.0.drv' failed
```
**Notify maintainers**
@cdepillabout

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.75, NixOS, 21.03pre251123.b839d4a8557 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.8`
 - channels(mason): `"nixpkgs-21.03pre243895.72b9660dc18"`
 - channels(root): `"nixos-21.03pre251123.b839d4a8557"`
 - nixpkgs: `/home/mason/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/103497
