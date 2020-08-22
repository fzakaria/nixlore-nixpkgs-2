From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskell.packages.ghc865.base-noprelude is broken (breaks pandoc on ghc865)
Date: Sat, 22 Aug 2020 07:58:45 +0000
Message-ID: <95970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95970
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The build for `nixpkgs.haskell.packages.ghc865.base-noprelude` is broken, also breaking pandoc. It is not broken on the `nixos-20.03` branch.

This regression appears to have happened in ea1aae15ae62c59641cfb84f1138a8a0d3b365e2.
`git bisect run nix-build . -A haskell.packages.ghc865.base-noprelude`

Fail log
<pre>`
running nix-build . -A haskell.packages.ghc865.base-noprelude
these derivations will be built:
  /nix/store/ybvpahvhmkzl017826k9q2dhyh1jr9w7-base-noprelude-4.13.0.0.drv
building '/nix/store/ybvpahvhmkzl017826k9q2dhyh1jr9w7-base-noprelude-4.13.0.0.drv'...
setupCompilerEnvironmentPhase
Build with /nix/store/hzj3fpcfcm6cjp2lnjlqxfyzwqvp8nmb-ghc-8.6.5.
unpacking sources
unpacking source archive /nix/store/wij1zy1f3kw6pnh32a7vrk8qj2mdhn5q-base-noprelude-4.13.0.0.tar.gz
source root is base-noprelude-4.13.0.0
setting SOURCE_DATE_EPOCH to timestamp 1000000000 of file base-noprelude-4.13.0.0/LICENSE
patching sources
compileBuildDriverPhase
setupCompileFlags: -package-db=/build/setup-package.conf.d -j4 -threaded
[1 of 1] Compiling Main             ( /nix/store/4mdp8nhyfddh7bllbi7xszz7k9955n79-Setup.hs, /build/Main.o )
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/kmmg81gi14qx07n37p8cs7s2331skgh9-base-noprelude-4.13.0.0 --libdir=$prefix/lib/$compiler --libsubdir=$abi/
$libname --with-gcc=gcc --package-db=/build/package.conf.d --ghc-option=-j4 --disable-split-objs --enable-library-profiling --profiling-detail=exported
-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --en
able-library-vanilla --disable-library-for-ghci --ghc-option=-split-sections --extra-lib-dirs=/nix/store/7yjv8l75a8b1x3vmmnbsdwd5b0gzngga-ncurses-6.1-2
0190112/lib --extra-lib-dirs=/nix/store/phwyg24nm8z4r91iyrhmdfljxpw1ihd5-libffi-3.3/lib --extra-lib-dirs=/nix/store/r05vk4zq34sps98izq4v4n9h7m1a6wgx-gm
p-6.2.0/lib
Using Parsec parser
Configuring base-noprelude-4.13.0.0...
CallStack (from HasCallStack):
  die', called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:950:20 in Cabal-2.4.0.1:Distribution.Simple.Configure
  configureFinalizedPackage, called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:460:12 in Cabal-2.4.0.1:Distribution.Simple.Configure
  configure, called at libraries/Cabal/Cabal/Distribution/Simple.hs:596:20 in Cabal-2.4.0.1:Distribution.Simple
  confHook, called at libraries/Cabal/Cabal/Distribution/Simple/UserHooks.hs:67:5 in Cabal-2.4.0.1:Distribution.Simple.UserHooks
  configureAction, called at libraries/Cabal/Cabal/Distribution/Simple.hs:178:19 in Cabal-2.4.0.1:Distribution.Simple
  defaultMainHelper, called at libraries/Cabal/Cabal/Distribution/Simple.hs:115:27 in Cabal-2.4.0.1:Distribution.Simple
  defaultMain, called at /nix/store/4mdp8nhyfddh7bllbi7xszz7k9955n79-Setup.hs:2:8 in main:Main
Setup: Encountered missing dependencies:
base ==4.13.0.0

builder for '/nix/store/ybvpahvhmkzl017826k9q2dhyh1jr9w7-base-noprelude-4.13.0.0.drv' failed with exit code 1
error: build of '/nix/store/ybvpahvhmkzl017826k9q2dhyh1jr9w7-base-noprelude-4.13.0.0.drv' failed
</pre>`

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-build -A haskell.packages.ghc865.base-noprelude`

**Expected behavior**
Package should build.

**Additional context**
This broke the build for `pandoc` and probably many other packages.

**Notify maintainers**

@peti

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.104-microsoft-standard, Arch Linux, noversion`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(jade): `"nixpkgs-20.09pre239330.beb9180019b"`
 - nixpkgs: `/home/jade/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - haskell.packages.ghc865.base-noprelude
  - haskell.packages.ghc865.pandoc
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/95970
