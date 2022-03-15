From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Haskell-language-sever fails to build on nixos-unstable because hls-class-plugin fails to build
Date: Tue, 15 Mar 2022 20:44:09 +0000
Message-ID: <164315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164315
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

### Steps To Reproduce
Steps to reproduce the behavior:
1. checkout nixos-unstable (https://github.com/NixOS/nixpkgs/tree/73ad5f9e147c0d2a2061f1d4bd91e05078dc0b58)
2. run `nix build .#haskell-language-server`

### Expected behavior
builds

### Screenshots

`nix log /nix/store/pj7pgm0pzr3yzjhc85qa6401fs2xr9jj-hls-class-plugin-1.0.2.0.drv`
```
@nix { "action": "setPhase", "phase": "setupCompilerEnvironmentPhase" }
setupCompilerEnvironmentPhase
Build with /nix/store/syajv0yv821p29s15516a9mxi0j54gwp-ghc-8.8.4.
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/agh0hbxzf7jgxa8vnvbzhiy37f9wysyi-hls-class-plugin-1.0.2.0.tar.gz
source root is hls-class-plugin-1.0.2.0
setting SOURCE_DATE_EPOCH to timestamp 1000000000 of file hls-class-plugin-1.0.2.0/test/testdata/T4.hs
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
Replace Cabal file with edited version from mirror://hackage/hls-class-plugin-1.0.2.0/revision/1.cabal.
@nix { "action": "setPhase", "phase": "compileBuildDriverPhase" }
compileBuildDriverPhase
setupCompileFlags: -package-db=/build/setup-package.conf.d -j12 +RTS -A64M -RTS -threaded -rtsopts
[1 of 1] Compiling Main             ( /nix/store/4mdp8nhyfddh7bllbi7xszz7k9955n79-Setup.hs, /build/Main.o )
Linking Setup ...
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
configureFlags: --verbose --prefix=/nix/store/6h15gj5iqq7jrk4jh6n3k5yc34b8jvxf-hls-class-plugin-1.0.2.0 --libdir=$prefix/lib/$compiler --libsubdir=$abi/$libname --docdir=/nix/store/ps28f0d2s6vwvdh2w4icrglcw7ii5dm8-hls-class-plugin-1.0.2.0-doc/share/doc/hls-class-plugin-1.0.2.0 --with-gcc=gcc --package-db=/build/package.conf.d --ghc-options=-j12 +RTS -A64M -RTS --disable-split-objs --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --ghc-option=-split-sections --extra-lib-dirs=/nix/store/fdmd7x56kqgz60agaj1d2hlwa87snlyl-ncurses-6.3/lib --extra-lib-dirs=/nix/store/5kmd81rnn4i8a9pd0z6hcv5skyd9hxfd-libffi-3.4.2/lib --extra-lib-dirs=/nix/store/cvffg9qx4m3kl4f093x6mqvqdvah4sx1-gmp-6.2.1/lib --extra-lib-dirs=/nix/store/syajv0yv821p29s15516a9mxi0j54gwp-ghc-8.8.4/lib
Using Parsec parser
Configuring hls-class-plugin-1.0.2.0...
Dependency aeson -any: using aeson-1.5.6.0
Dependency base >=4.12 && <5: using base-4.13.0.0
Dependency containers -any: using containers-0.6.2.1
Dependency ghc -any: using ghc-8.8.4
Dependency ghc-exactprint >=0.6.4: using ghc-exactprint-0.6.4
Dependency ghcide ==1.6.*: using ghcide-1.6.0.0
Dependency hls-plugin-api ==1.3.*: using hls-plugin-api-1.3.0.0
Dependency lens -any: using lens-4.19.2
Dependency lsp -any: using lsp-1.4.0.0
Dependency text -any: using text-1.2.4.0
Dependency transformers -any: using transformers-0.5.6.2
Dependency base -any: using base-4.13.0.0
Dependency filepath -any: using filepath-1.4.2.1
Dependency hls-class-plugin -any: using hls-class-plugin-1.0.2.0
Dependency hls-test-utils ==1.2.*: using hls-test-utils-1.2.0.0
Dependency lens -any: using lens-4.19.2
Dependency lsp-types -any: using lsp-types-1.4.0.1
Source component graph:
    component lib
    component test:tests dependency lib
Configured component graph:
    component hls-class-plugin-1.0.2.0-FLo8cQArflwCtqHeDX83bk
        include aeson-1.5.6.0-Jmyg73BMCCgA8TovdnITzA
        include base-4.13.0.0
        include containers-0.6.2.1
        include ghc-8.8.4
        include ghc-exactprint-0.6.4-FHA3YBxGy88IN4COfiEz6J
        include ghcide-1.6.0.0-FmbwTr7lahKErKUmp6Zs3n
        include hls-plugin-api-1.3.0.0-F2TUTBCSbM5DzvdhrDBsCt
        include lens-4.19.2-5FXbB5J4pfXAKEWR5yeZ6R
        include lsp-1.4.0.0-CK4NQaqUHSiJa07c4PfuYK
        include text-1.2.4.0
        include transformers-0.5.6.2
    component hls-class-plugin-1.0.2.0-6bmsFni8BO6Kx0cLmuittC-tests
        include base-4.13.0.0
        include filepath-1.4.2.1
        include hls-class-plugin-1.0.2.0-FLo8cQArflwCtqHeDX83bk
        include hls-test-utils-1.2.0.0-7sPlTohyJf47DFMrCs67n4
        include lens-4.19.2-5FXbB5J4pfXAKEWR5yeZ6R
        include lsp-types-1.4.0.1-LhNXm2LU9uJC7w0JrO32O5
Linked component graph:
    unit hls-class-plugin-1.0.2.0-FLo8cQArflwCtqHeDX83bk
        include aeson-1.5.6.0-Jmyg73BMCCgA8TovdnITzA
        include base-4.13.0.0
        include containers-0.6.2.1
        include ghc-8.8.4
        include ghc-exactprint-0.6.4-FHA3YBxGy88IN4COfiEz6J
        include ghcide-1.6.0.0-FmbwTr7lahKErKUmp6Zs3n
        include hls-plugin-api-1.3.0.0-F2TUTBCSbM5DzvdhrDBsCt
        include lens-4.19.2-5FXbB5J4pfXAKEWR5yeZ6R
        include lsp-1.4.0.0-CK4NQaqUHSiJa07c4PfuYK
        include text-1.2.4.0
        include transformers-0.5.6.2
        Ide.Plugin.Class=hls-class-plugin-1.0.2.0-FLo8cQArflwCtqHeDX83bk:Ide.Plugin.Class
    unit hls-class-plugin-1.0.2.0-6bmsFni8BO6Kx0cLmuittC-tests
        include base-4.13.0.0
        include filepath-1.4.2.1
        include hls-class-plugin-1.0.2.0-FLo8cQArflwCtqHeDX83bk
        include hls-test-utils-1.2.0.0-7sPlTohyJf47DFMrCs67n4
        include lens-4.19.2-5FXbB5J4pfXAKEWR5yeZ6R
        include lsp-types-1.4.0.1-LhNXm2LU9uJC7w0JrO32O5
Ready component graph:
    definite hls-class-plugin-1.0.2.0-FLo8cQArflwCtqHeDX83bk
        depends aeson-1.5.6.0-Jmyg73BMCCgA8TovdnITzA
        depends base-4.13.0.0
        depends containers-0.6.2.1
        depends ghc-8.8.4
        depends ghc-exactprint-0.6.4-FHA3YBxGy88IN4COfiEz6J
        depends ghcide-1.6.0.0-FmbwTr7lahKErKUmp6Zs3n
        depends hls-plugin-api-1.3.0.0-F2TUTBCSbM5DzvdhrDBsCt
        depends lens-4.19.2-5FXbB5J4pfXAKEWR5yeZ6R
        depends lsp-1.4.0.0-CK4NQaqUHSiJa07c4PfuYK
        depends text-1.2.4.0
        depends transformers-0.5.6.2
    definite hls-class-plugin-1.0.2.0-6bmsFni8BO6Kx0cLmuittC-tests
        depends base-4.13.0.0
        depends filepath-1.4.2.1
        depends hls-class-plugin-1.0.2.0-FLo8cQArflwCtqHeDX83bk
        depends hls-test-utils-1.2.0.0-7sPlTohyJf47DFMrCs67n4
        depends lens-4.19.2-5FXbB5J4pfXAKEWR5yeZ6R
        depends lsp-types-1.4.0.1-LhNXm2LU9uJC7w0JrO32O5
Using Cabal-3.0.1.0 compiled by ghc-8.8
Using compiler: ghc-8.8.4
Using install prefix:
/nix/store/6h15gj5iqq7jrk4jh6n3k5yc34b8jvxf-hls-class-plugin-1.0.2.0
Executables installed in:
/nix/store/6h15gj5iqq7jrk4jh6n3k5yc34b8jvxf-hls-class-plugin-1.0.2.0/bin
Libraries installed in:
/nix/store/6h15gj5iqq7jrk4jh6n3k5yc34b8jvxf-hls-class-plugin-1.0.2.0/lib/ghc-8.8.4/x86_64-linux-ghc-8.8.4/hls-class-plugin-1.0.2.0-FLo8cQArflwCtqHeDX83bk
Dynamic Libraries installed in:
/nix/store/6h15gj5iqq7jrk4jh6n3k5yc34b8jvxf-hls-class-plugin-1.0.2.0/lib/ghc-8.8.4/x86_64-linux-ghc-8.8.4
Private executables installed in:
/nix/store/6h15gj5iqq7jrk4jh6n3k5yc34b8jvxf-hls-class-plugin-1.0.2.0/libexec/x86_64-linux-ghc-8.8.4/hls-class-plugin-1.0.2.0
Data files installed in:
/nix/store/6h15gj5iqq7jrk4jh6n3k5yc34b8jvxf-hls-class-plugin-1.0.2.0/share/x86_64-linux-ghc-8.8.4/hls-class-plugin-1.0.2.0
Documentation installed in:
/nix/store/ps28f0d2s6vwvdh2w4icrglcw7ii5dm8-hls-class-plugin-1.0.2.0-doc/share/doc/hls-class-plugin-1.0.2.0
Configuration files installed in:
/nix/store/6h15gj5iqq7jrk4jh6n3k5yc34b8jvxf-hls-class-plugin-1.0.2.0/etc
No alex found
Using ar found on system at:
/nix/store/sga0l55gm9nlwglk79lmihwb2bpv597j-binutils-2.35.2/bin/ar
No c2hs found
No cpphs found
No doctest found
Using gcc version 10.3.0 given by user at:
/nix/store/pja9g36cy32z3d51942jqk91a6l2d5nv-gcc-wrapper-10.3.0/bin/gcc
Using ghc version 8.8.4 found on system at:
/nix/store/syajv0yv821p29s15516a9mxi0j54gwp-ghc-8.8.4/bin/ghc
Using ghc-pkg version 8.8.4 found on system at:
/nix/store/syajv0yv821p29s15516a9mxi0j54gwp-ghc-8.8.4/bin/ghc-pkg
No ghcjs found
No ghcjs-pkg found
No greencard found
Using haddock version 2.23.0 found on system at:
/nix/store/syajv0yv821p29s15516a9mxi0j54gwp-ghc-8.8.4/bin/haddock
No happy found
Using haskell-suite found on system at: haskell-suite-dummy-location
Using haskell-suite-pkg found on system at: haskell-suite-pkg-dummy-location
No hmake found
Using hpc version 0.67 found on system at:
/nix/store/syajv0yv821p29s15516a9mxi0j54gwp-ghc-8.8.4/bin/hpc
Using hsc2hs version 0.68.7 found on system at:
/nix/store/syajv0yv821p29s15516a9mxi0j54gwp-ghc-8.8.4/bin/hsc2hs
Using hscolour version 1.24 found on system at:
/nix/store/vm70bzx97p06yxv4rgy3sfjmya7r0jn7-hscolour-1.24.4/bin/HsColour
No jhc found
Using ld found on system at:
/nix/store/fwcjqi04xx8hyq45d7dfag5mnhfsxxr6-binutils-wrapper-2.35.2/bin/ld.gold
No pkg-config found
Using runghc version 8.8.4 found on system at:
/nix/store/syajv0yv821p29s15516a9mxi0j54gwp-ghc-8.8.4/bin/runghc
Using strip version 2.35 found on system at:
/nix/store/pja9g36cy32z3d51942jqk91a6l2d5nv-gcc-wrapper-10.3.0/bin/strip
Using tar found on system at:
/nix/store/xpsby2ij67wc9jms5m3c8fd1jlsq9h0d-gnutar-1.34/bin/tar
No uhc found
@nix { "action": "setPhase", "phase": "buildPhase" }
building
Preprocessing library for hls-class-plugin-1.0.2.0..
Building library for hls-class-plugin-1.0.2.0..
[1 of 1] Compiling Ide.Plugin.Class ( src/Ide/Plugin/Class.hs, dist/build/Ide/Plugin/Class.o )
[1 of 1] Compiling Ide.Plugin.Class ( src/Ide/Plugin/Class.hs, dist/build/Ide/Plugin/Class.p_o )
Preprocessing test suite 'tests' for hls-class-plugin-1.0.2.0..
Building test suite 'tests' for hls-class-plugin-1.0.2.0..
[1 of 1] Compiling Main             ( test/Main.hs, dist/build/tests/tests-tmp/Main.o )
Linking dist/build/tests/tests ...
@nix { "action": "setPhase", "phase": "checkPhase" }
running tests
Running 1 test suites...
Test suite tests: RUNNING...
class
  Produces addMinimalMethodPlaceholders code actions for one instance: lsp:Got EOF, exiting 1 ...

lsp:Got EOF, exiting 1 ...

OK (49.20s)
  Creates a placeholder for '==':                                      OK (34.04s)
  Creates a placeholder for '/=':                                      lsp:Got EOF, exiting 1 ...

error: Could not access 'test/testdata/T3.2.expected.hs'
lsp:Got EOF, exiting 1 ...

OK (102.74s)
  Creates a placeholder for 'fmap':                                    OK (63.80s)
  Creates a placeholder for multiple methods 1:                        OK (89.39s)
  Creates a placeholder for multiple methods 2:                        FAIL (77.70s)
    Test output was different from 'test/testdata/T3.2.expected.hs'. Output of ["git","-c","core.fileMode=false","diff","--no-index","--text","--exit-code","test/testdata/T3.2.expected.hs","/build/T3.2.expected868-8.actual"]:
    
    Use -p '/Creates a placeholder for multiple methods 2/' to rerun this test only.
  Creates a placeholder for a method starting with '_':                OK (18.69s)

1 out of 7 tests failed (102.74s)
Test suite tests: FAIL
Test suite logged to: dist/test/hls-class-plugin-1.0.2.0-tests.log
0 of 1 test suites (0 of 1 test cases) passed.


```
### Additional context
Add any other context about the problem here.

### Notify maintainers

@maralorn

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/164315
