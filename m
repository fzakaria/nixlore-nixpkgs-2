From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pandoc build dependency, Data.Digest.Pure.SHA, is broken on i686-linux
Date: Sun, 05 Sep 2021 19:34:10 +0000
Message-ID: <136802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136802
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
pandoc is not compiling because one of the build dependencies, namely Data.Digest.Pure.SHA (pname is simply `SHA`) is running out of memory.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix build nixpkgs#legacyPackages.i686-linux.pandoc`
2. Observe a build dependency failure

Please note that apparently GHC is a little-bit memory hungry as it is, so if you got less than 8 gigs of RAM you might be in trouble when building, like me.

### Expected behavior
SHA builds and allows the pandoc build to proceed.

### Screenshots

Build log of SHA (click to reveal)
<pre>
@nix { "action": "setPhase", "phase": "setupCompilerEnvironmentPhase" }
setupCompilerEnvironmentPhase
Build with /nix/store/n11yp7hqsl87wxmm5088vpb5bsicjysx-ghc-8.10.4.
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/ycp1zbir38w1vmpi5qj2gindib7l8kv0-SHA-1.6.4.4.tar.gz
source root is SHA-1.6.4.4
setting SOURCE_DATE_EPOCH to timestamp 1521074294 of file SHA-1.6.4.4/src/Test.hs
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "compileBuildDriverPhase" }
compileBuildDriverPhase
setupCompileFlags: -package-db=/build/setup-package.conf.d -j4 +RTS -A64M -RTS -threaded -rtsopts
[1 of 1] Compiling Main             ( Setup.hs, /build/Main.o )
Linking Setup ...
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
configureFlags: --verbose --prefix=/nix/store/l4j47i2ax9gd0dfarmigywy39iv5gl3b-SHA-1.6.4.4 --libdir=$prefix/lib/$compiler --libsubdir=$abi/$libname --docdir=/nix/store/8vc02mfjqq0dnr1aim9bqkplb74x172v-SHA-1.6.4.4-doc/share/doc/SHA-1.6.4.4 --with-gcc=gcc --package-db=/build/package.conf.d --ghc-options=-j4 +RTS -A64M -RTS --disable-split-objs --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --ghc-option=-split-sections --extra-lib-dirs=/nix/store/5wzqfqrdcsfqrmizmijr447and87jihd-ncurses-6.2/lib --extra-lib-dirs=/nix/store/029vwxq4yiqjz6c7vyrjlsi01x9kpnkk-libffi-3.3/lib --extra-lib-dirs=/nix/store/gzvqayajz9mybk594mvpw62pj1lv2fdj-gmp-6.2.1/lib
Using Parsec parser
Configuring SHA-1.6.4.4...
Flags chosen: exe=False
Dependency array >0 && <10000: using array-0.5.4.0
Dependency base >=4 && <6: using base-4.14.1.0
Dependency binary >=0.7 && <10000: using binary-0.8.8.0
Dependency bytestring >0.8 && <10000: using bytestring-0.10.12.0
Dependency QuickCheck >=2.5 && <3: using QuickCheck-2.14.2
Dependency array >0 && <10000: using array-0.5.4.0
Dependency base >4.3 && <7: using base-4.14.1.0
Dependency binary >=0.7 && <10000: using binary-0.8.8.0
Dependency bytestring >0.8 && <10000: using bytestring-0.10.12.0
Dependency test-framework >=0.8.0.3 && <10000: using test-framework-0.8.2.0
Dependency test-framework-quickcheck2 >=0.3.0.2 && <10000: using
test-framework-quickcheck2-0.3.0.5
Source component graph:
    component test:test-sha
    component lib
Configured component graph:
    component SHA-1.6.4.4-HSZ2egT8UYEJq9usxpdv1M-test-sha
        include QuickCheck-2.14.2-1nXrGtwtRp61bfajuQjq0X
        include array-0.5.4.0
        include base-4.14.1.0
        include binary-0.8.8.0
        include bytestring-0.10.12.0
        include test-framework-0.8.2.0-2vXDmDjWy8Q68guNZRkFo7
        include test-framework-quickcheck2-0.3.0.5-7dbPbVbJJ0nFK2uFcv0ZBV
    component SHA-1.6.4.4-Dz94o1VCJW37O5q6cnweGF
        include array-0.5.4.0
        include base-4.14.1.0
        include binary-0.8.8.0
        include bytestring-0.10.12.0
Linked component graph:
    unit SHA-1.6.4.4-HSZ2egT8UYEJq9usxpdv1M-test-sha
        include QuickCheck-2.14.2-1nXrGtwtRp61bfajuQjq0X
        include array-0.5.4.0
        include base-4.14.1.0
        include binary-0.8.8.0
        include bytestring-0.10.12.0
        include test-framework-0.8.2.0-2vXDmDjWy8Q68guNZRkFo7
        include test-framework-quickcheck2-0.3.0.5-7dbPbVbJJ0nFK2uFcv0ZBV
    unit SHA-1.6.4.4-Dz94o1VCJW37O5q6cnweGF
        include array-0.5.4.0
        include base-4.14.1.0
        include binary-0.8.8.0
        include bytestring-0.10.12.0
        Data.Digest.Pure.SHA=SHA-1.6.4.4-Dz94o1VCJW37O5q6cnweGF:Data.Digest.Pure.SHA
Ready component graph:
    definite SHA-1.6.4.4-HSZ2egT8UYEJq9usxpdv1M-test-sha
        depends QuickCheck-2.14.2-1nXrGtwtRp61bfajuQjq0X
        depends array-0.5.4.0
        depends base-4.14.1.0
        depends binary-0.8.8.0
        depends bytestring-0.10.12.0
        depends test-framework-0.8.2.0-2vXDmDjWy8Q68guNZRkFo7
        depends test-framework-quickcheck2-0.3.0.5-7dbPbVbJJ0nFK2uFcv0ZBV
    definite SHA-1.6.4.4-Dz94o1VCJW37O5q6cnweGF
        depends array-0.5.4.0
        depends base-4.14.1.0
        depends binary-0.8.8.0
        depends bytestring-0.10.12.0
Using Cabal-3.2.1.0 compiled by ghc-8.10
Using compiler: ghc-8.10.4
Using install prefix: /nix/store/l4j47i2ax9gd0dfarmigywy39iv5gl3b-SHA-1.6.4.4
Executables installed in:
/nix/store/l4j47i2ax9gd0dfarmigywy39iv5gl3b-SHA-1.6.4.4/bin
Libraries installed in:
/nix/store/l4j47i2ax9gd0dfarmigywy39iv5gl3b-SHA-1.6.4.4/lib/ghc-8.10.4/i386-linux-ghc-8.10.4/SHA-1.6.4.4-Dz94o1VCJW37O5q6cnweGF
Dynamic Libraries installed in:
/nix/store/l4j47i2ax9gd0dfarmigywy39iv5gl3b-SHA-1.6.4.4/lib/ghc-8.10.4/i386-linux-ghc-8.10.4
Private executables installed in:
/nix/store/l4j47i2ax9gd0dfarmigywy39iv5gl3b-SHA-1.6.4.4/libexec/i386-linux-ghc-8.10.4/SHA-1.6.4.4
Data files installed in:
/nix/store/l4j47i2ax9gd0dfarmigywy39iv5gl3b-SHA-1.6.4.4/share/i386-linux-ghc-8.10.4/SHA-1.6.4.4
Documentation installed in:
/nix/store/8vc02mfjqq0dnr1aim9bqkplb74x172v-SHA-1.6.4.4-doc/share/doc/SHA-1.6.4.4
Configuration files installed in:
/nix/store/l4j47i2ax9gd0dfarmigywy39iv5gl3b-SHA-1.6.4.4/etc
No alex found
Using ar found on system at:
/nix/store/5c0w4vyxxg6zlxwajcssnknh12ps1dgk-binutils-2.35.1/bin/ar
No c2hs found
No cpphs found
No doctest found
Using gcc version 10.3.0 given by user at:
/nix/store/wjg50hjgmjxy76dikggxi6pbcyjss5za-gcc-wrapper-10.3.0/bin/gcc
Using ghc version 8.10.4 found on system at:
/nix/store/n11yp7hqsl87wxmm5088vpb5bsicjysx-ghc-8.10.4/bin/ghc
Using ghc-pkg version 8.10.4 found on system at:
/nix/store/n11yp7hqsl87wxmm5088vpb5bsicjysx-ghc-8.10.4/bin/ghc-pkg
No ghcjs found
No ghcjs-pkg found
No greencard found
Using haddock version 2.24.0 found on system at:
/nix/store/n11yp7hqsl87wxmm5088vpb5bsicjysx-ghc-8.10.4/bin/haddock
No happy found
Using haskell-suite found on system at: haskell-suite-dummy-location
Using haskell-suite-pkg found on system at: haskell-suite-pkg-dummy-location
No hmake found
Using hpc version 0.68 found on system at:
/nix/store/n11yp7hqsl87wxmm5088vpb5bsicjysx-ghc-8.10.4/bin/hpc
Using hsc2hs version 0.68.7 found on system at:
/nix/store/n11yp7hqsl87wxmm5088vpb5bsicjysx-ghc-8.10.4/bin/hsc2hs
Using hscolour version 1.24 found on system at:
/nix/store/ai1c2wq5kg9n3mhbm9fvdj8c7mzvnjp7-hscolour-1.24.4/bin/HsColour
No jhc found
Using ld found on system at:
/nix/store/ddj4zljp77l59srl7vl4l2l5sq03qlxk-binutils-wrapper-2.35.1/bin/ld.gold
No pkg-config found
Using runghc version 8.10.4 found on system at:
/nix/store/n11yp7hqsl87wxmm5088vpb5bsicjysx-ghc-8.10.4/bin/runghc
Using strip version 2.35 found on system at:
/nix/store/5c0w4vyxxg6zlxwajcssnknh12ps1dgk-binutils-2.35.1/bin/strip
Using tar found on system at:
/nix/store/xnxwiby237risq8phndpvk4qlli0vgbn-gnutar-1.34/bin/tar
No uhc found
@nix { "action": "setPhase", "phase": "buildPhase" }
building
Preprocessing test suite 'test-sha' for SHA-1.6.4.4..
Building test suite 'test-sha' for SHA-1.6.4.4..

[;1m<no location info>: [;1m[35mwarning:[0m[0m[;1m [[;1m[35m-Wmissing-home-modules[0m[0m[;1m][0m[0m[;1m
    These modules are needed for compilation but not listed in your .cabal file's other-modules:
        Data.Digest.Pure.SHA[0m[0m
[0m[0m[0m[1 of 2] Compiling Data.Digest.Pure.SHA ( src/Data/Digest/Pure/SHA.hs, dist/build/test-sha/test-sha-tmp/Data/Digest/Pure/SHA.o )
</pre>

### Additional context
The build is reproducible on latest `nixos-unstable` and breaking important stuff, such as the entirety of XFCE.

### Notify maintainers
```nix
nix-repl> :p (builtins.getFlake "github:NixOS/nixpkgs/nixos-unstable").legacyPackages.${builtins.currentSystem}.haskellPackages.SHA.meta.maintainers or []
[]
```
cc @peti - was the last one who touched the lines (git blame) and happens to be the maintainer for Pandoc, so I guess they'll be the most competent person to investigate this

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.57, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210802_47e96bb`
 - channels(root): `""`
 - nixpkgs: `/nix/store/cykxhgky0kfgv37afd3xms9iscsnh0dh-source`
```
Please note: this is reproducible on the latest unstable version. Haven't tried master yet, but since my `git changelog` doesn't show updates to haskellPackages nor to Pandoc, I assume it'll be the same.

For the record: the latest unstable at the time of writing this is `a51aa6523bd8ee985bc70987909eff235900197a`.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
 - pandoc
 - haskellPackages.SHA
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/136802
