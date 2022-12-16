From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskell.packages.ghc902.haskell-language-server: fix
Date: Fri, 16 Dec 2022 12:55:26 +0000
Message-ID: <205902.c1354727975@nixpkgs.nixlore.dev>
In-Reply-To: <205902@nixpkgs.nixlore.dev>
References: <205902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205902#issuecomment-1354727975
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build is still failing for two reasons:

- I changed `self` to `super` for testing and accidentally committed it (fixed in https://github.com/NixOS/nixpkgs/pull/202022/commits/e19cdbebc991fa1e7e3ecd00464c848066841ccd)
- The `hls-pragmas-plugin` tests are failing on Hydra (looks like they're running out of file descriptors or something?). If this keeps happening we'll probably just want to disable them, as they are on ARM and darwin.

Failure log
```
setupCompilerEnvironmentPhase
Build with /nix/store/jqi90yfqplcfa37rqnf7a8gcrz3c0s0f-ghc-9.0.2.
unpacking sources
unpacking source archive /nix/store/hxgs3iwszm5dkmlp5iiy2pp51ss2m8j1-hls-pragmas-plugin-1.0.3.0.tar.gz
source root is hls-pragmas-plugin-1.0.3.0
setting SOURCE_DATE_EPOCH to timestamp 1000000000 of file hls-pragmas-plugin-1.0.3.0/test/testdata/UnusedImports.hs
patching sources
compileBuildDriverPhase
setupCompileFlags: -package-db=/build/tmp.daIh5B44Tq/setup-package.conf.d -j2 +RTS -A64M -RTS -threaded -rtsopts
[1 of 1] Compiling Main             ( /nix/store/4mdp8nhyfddh7bllbi7xszz7k9955n79-Setup.hs, /build/tmp.daIh5B44Tq/Main.o )
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/81gq70fij8i7y29iys6nnxklir7acn7w-hls-pragmas-plugin-1.0.3.0 --libdir=$prefix/lib/$compiler --libsubdir=$abi/$libname --docdir=/nix/store/j9sl4hzn2krka8452m3qcm7slv3h5zzm-hls-pragmas-plugin-1.0.3.0-doc/share/doc/hls-pragmas-plugin-1.0.3.0 --with-gcc=gcc --package-db=/build/tmp.daIh5B44Tq/package.conf.d --ghc-options=-j2 +RTS -A64M -RTS --disable-split-objs --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --ghc-option=-split-sections --ghc-options=-haddock --extra-lib-dirs=/nix/store/rngsf0rl2dcdzmyf6j4nxdw3a0i82i6k-ncurses-6.3-p20220507/lib --extra-lib-dirs=/nix/store/in8r0c0ls1hasw582ygi7phk8dr8v95q-libffi-3.4.4/lib --extra-lib-dirs=/nix/store/livc81i2i1dyiffyba17b8z0c0379l4d-gmp-with-cxx-6.2.1/lib --extra-lib-dirs=/nix/store/jqi90yfqplcfa37rqnf7a8gcrz3c0s0f-ghc-9.0.2/lib
Using Parsec parser
Configuring hls-pragmas-plugin-1.0.3.0...
Dependency base >=4.12 && <5: using base-4.15.1.0
Dependency containers: using containers-0.6.4.1
Dependency extra: using extra-1.7.12
Dependency fuzzy: using fuzzy-0.1.0.1
Dependency ghc: using ghc-9.0.2
Dependency ghcide >=1.8 && <1.9: using ghcide-1.8.0.0
Dependency hls-plugin-api >=1.5 && <1.6: using hls-plugin-api-1.5.0.0
Dependency lens: using lens-5.1.1
Dependency lsp: using lsp-1.6.0.0
Dependency text: using text-1.2.5.0
Dependency transformers: using transformers-0.5.6.2
Dependency unordered-containers: using unordered-containers-0.2.19.1
Dependency base: using base-4.15.1.0
Dependency filepath: using filepath-1.4.2.1
Dependency hls-pragmas-plugin: using hls-pragmas-plugin-1.0.3.0
Dependency hls-test-utils >=1.4 && <1.5: using hls-test-utils-1.4.0.0
Dependency lens: using lens-5.1.1
Dependency lsp-types: using lsp-types-1.6.0.0
Dependency text: using text-1.2.5.0
Source component graph:
    component lib
    component test:tests dependency lib
Configured component graph:
    component hls-pragmas-plugin-1.0.3.0-CzGRon9H0ir82sq7dkTPhk
        include base-4.15.1.0
        include containers-0.6.4.1
        include extra-1.7.12-2BGJMvVRikt58zZQfi4z2D
        include fuzzy-0.1.0.1-2LX97K8vBYZJXOLsr2rAWw
        include ghc-9.0.2
        include ghcide-1.8.0.0-6flEsFBdOf3Eg70KKeu0dp
        include hls-plugin-api-1.5.0.0-GBLJilbTMey4rkIHlJtvGr
        include lens-5.1.1-KMOmXLuZT3Q9fCjECIh0IK
        include lsp-1.6.0.0-GqgabPSki8jI0OxGbQTg70
        include text-1.2.5.0
        include transformers-0.5.6.2
        include unordered-containers-0.2.19.1-R8Ozv1JhpwKCtOokch974
    component hls-pragmas-plugin-1.0.3.0-8Gm6b7chp5U3P7mjPIMKZZ-tests
        include base-4.15.1.0
        include filepath-1.4.2.1
        include hls-pragmas-plugin-1.0.3.0-CzGRon9H0ir82sq7dkTPhk
        include hls-test-utils-1.4.0.0-Fvk56g8DxCKH9Vm89pAC1h
        include lens-5.1.1-KMOmXLuZT3Q9fCjECIh0IK
        include lsp-types-1.6.0.0-9M95o4v9b46HIU056eX3Fl
        include text-1.2.5.0
Linked component graph:
    unit hls-pragmas-plugin-1.0.3.0-CzGRon9H0ir82sq7dkTPhk
        include base-4.15.1.0
        include containers-0.6.4.1
        include extra-1.7.12-2BGJMvVRikt58zZQfi4z2D
        include fuzzy-0.1.0.1-2LX97K8vBYZJXOLsr2rAWw
        include ghc-9.0.2
        include ghcide-1.8.0.0-6flEsFBdOf3Eg70KKeu0dp
        include hls-plugin-api-1.5.0.0-GBLJilbTMey4rkIHlJtvGr
        include lens-5.1.1-KMOmXLuZT3Q9fCjECIh0IK
        include lsp-1.6.0.0-GqgabPSki8jI0OxGbQTg70
        include text-1.2.5.0
        include transformers-0.5.6.2
        include unordered-containers-0.2.19.1-R8Ozv1JhpwKCtOokch974
        Ide.Plugin.Pragmas=hls-pragmas-plugin-1.0.3.0-CzGRon9H0ir82sq7dkTPhk:Ide.Plugin.Pragmas
    unit hls-pragmas-plugin-1.0.3.0-8Gm6b7chp5U3P7mjPIMKZZ-tests
        include base-4.15.1.0
        include filepath-1.4.2.1
        include hls-pragmas-plugin-1.0.3.0-CzGRon9H0ir82sq7dkTPhk
        include hls-test-utils-1.4.0.0-Fvk56g8DxCKH9Vm89pAC1h
        include lens-5.1.1-KMOmXLuZT3Q9fCjECIh0IK
        include lsp-types-1.6.0.0-9M95o4v9b46HIU056eX3Fl
        include text-1.2.5.0
Ready component graph:
    definite hls-pragmas-plugin-1.0.3.0-CzGRon9H0ir82sq7dkTPhk
        depends base-4.15.1.0
        depends containers-0.6.4.1
        depends extra-1.7.12-2BGJMvVRikt58zZQfi4z2D
        depends fuzzy-0.1.0.1-2LX97K8vBYZJXOLsr2rAWw
        depends ghc-9.0.2
        depends ghcide-1.8.0.0-6flEsFBdOf3Eg70KKeu0dp
        depends hls-plugin-api-1.5.0.0-GBLJilbTMey4rkIHlJtvGr
        depends lens-5.1.1-KMOmXLuZT3Q9fCjECIh0IK
        depends lsp-1.6.0.0-GqgabPSki8jI0OxGbQTg70
        depends text-1.2.5.0
        depends transformers-0.5.6.2
        depends unordered-containers-0.2.19.1-R8Ozv1JhpwKCtOokch974
    definite hls-pragmas-plugin-1.0.3.0-8Gm6b7chp5U3P7mjPIMKZZ-tests
        depends base-4.15.1.0
        depends filepath-1.4.2.1
        depends hls-pragmas-plugin-1.0.3.0-CzGRon9H0ir82sq7dkTPhk
        depends hls-test-utils-1.4.0.0-Fvk56g8DxCKH9Vm89pAC1h
        depends lens-5.1.1-KMOmXLuZT3Q9fCjECIh0IK
        depends lsp-types-1.6.0.0-9M95o4v9b46HIU056eX3Fl
        depends text-1.2.5.0
Using Cabal-3.4.1.0 compiled by ghc-9.0
Using compiler: ghc-9.0.2
Using install prefix:
/nix/store/81gq70fij8i7y29iys6nnxklir7acn7w-hls-pragmas-plugin-1.0.3.0
Executables installed in:
/nix/store/81gq70fij8i7y29iys6nnxklir7acn7w-hls-pragmas-plugin-1.0.3.0/bin
Libraries installed in:
/nix/store/81gq70fij8i7y29iys6nnxklir7acn7w-hls-pragmas-plugin-1.0.3.0/lib/ghc-9.0.2/x86_64-linux-ghc-9.0.2/hls-pragmas-plugin-1.0.3.0-CzGRon9H0ir82sq7dkTPhk
Dynamic Libraries installed in:
/nix/store/81gq70fij8i7y29iys6nnxklir7acn7w-hls-pragmas-plugin-1.0.3.0/lib/ghc-9.0.2/x86_64-linux-ghc-9.0.2
Private executables installed in:
/nix/store/81gq70fij8i7y29iys6nnxklir7acn7w-hls-pragmas-plugin-1.0.3.0/libexec/x86_64-linux-ghc-9.0.2/hls-pragmas-plugin-1.0.3.0
Data files installed in:
/nix/store/81gq70fij8i7y29iys6nnxklir7acn7w-hls-pragmas-plugin-1.0.3.0/share/x86_64-linux-ghc-9.0.2/hls-pragmas-plugin-1.0.3.0
Documentation installed in:
/nix/store/j9sl4hzn2krka8452m3qcm7slv3h5zzm-hls-pragmas-plugin-1.0.3.0-doc/share/doc/hls-pragmas-plugin-1.0.3.0
Configuration files installed in:
/nix/store/81gq70fij8i7y29iys6nnxklir7acn7w-hls-pragmas-plugin-1.0.3.0/etc
No alex found
Using ar found on system at:
/nix/store/92h8cksyz9gycda22dgbvvj2ksm01ca4-binutils-2.39/bin/ar
No c2hs found
No cpphs found
No doctest found
Using gcc version 11.3.0 given by user at:
/nix/store/k04h29hz6qs45pn0mzaqbyca63lrz2s0-gcc-wrapper-11.3.0/bin/gcc
Using ghc version 9.0.2 found on system at:
/nix/store/jqi90yfqplcfa37rqnf7a8gcrz3c0s0f-ghc-9.0.2/bin/ghc
Using ghc-pkg version 9.0.2 found on system at:
/nix/store/jqi90yfqplcfa37rqnf7a8gcrz3c0s0f-ghc-9.0.2/bin/ghc-pkg
No ghcjs found
No ghcjs-pkg found
No greencard found
Using haddock version 2.25.1 found on system at:
/nix/store/jqi90yfqplcfa37rqnf7a8gcrz3c0s0f-ghc-9.0.2/bin/haddock
No happy found
Using haskell-suite found on system at: haskell-suite-dummy-location
Using haskell-suite-pkg found on system at: haskell-suite-pkg-dummy-location
No hmake found
Using hpc version 0.68 found on system at:
/nix/store/jqi90yfqplcfa37rqnf7a8gcrz3c0s0f-ghc-9.0.2/bin/hpc
Using hsc2hs version 0.68.7 found on system at:
/nix/store/jqi90yfqplcfa37rqnf7a8gcrz3c0s0f-ghc-9.0.2/bin/hsc2hs
Using hscolour version 1.24 found on system at:
/nix/store/w9kngv8y1pnbf5w3jsgf8xsrcfq1lmz9-hscolour-1.24.4/bin/HsColour
No jhc found
Using ld found on system at:
/nix/store/hz9w5kjpnwia847r4zvnd1dya6viqpz1-binutils-wrapper-2.39/bin/ld.gold
No pkg-config found
Using runghc version 9.0.2 found on system at:
/nix/store/jqi90yfqplcfa37rqnf7a8gcrz3c0s0f-ghc-9.0.2/bin/runghc
Using strip version 2.39 found on system at:
/nix/store/k04h29hz6qs45pn0mzaqbyca63lrz2s0-gcc-wrapper-11.3.0/bin/strip
Using tar found on system at:
/nix/store/155dnm4rmzhmfh6c1nh24y2lhh8l3whp-gnutar-1.34/bin/tar
No uhc found
building
Preprocessing library for hls-pragmas-plugin-1.0.3.0..
Building library for hls-pragmas-plugin-1.0.3.0..
[1 of 1] Compiling Ide.Plugin.Pragmas ( src/Ide/Plugin/Pragmas.hs, dist/build/Ide/Plugin/Pragmas.o, dist/build/Ide/Plugin/Pragmas.dyn_o )
[1 of 1] Compiling Ide.Plugin.Pragmas ( src/Ide/Plugin/Pragmas.hs, dist/build/Ide/Plugin/Pragmas.p_o )
Preprocessing test suite 'tests' for hls-pragmas-plugin-1.0.3.0..
Building test suite 'tests' for hls-pragmas-plugin-1.0.3.0..
[1 of 1] Compiling Main             ( test/Main.hs, dist/build/tests/tests-tmp/Main.o )
Linking dist/build/tests/tests ...
buildPhase completed in 30 seconds
running tests
Running 1 test suites...
Test suite tests: RUNNING...
pragmas
  code actions
    Block comment then line comment doesn't split line:                                 OK (10.37s)
    Block comment then single-line block comment doesn't split line:                    tests: <file descriptor: 275>: hPutBuf: resource vanished (Broken pipe)
OK (43.57s)
    Block comment then multi-line block comment doesn't split line:                     OK (6.45s)
    Block comment then line haddock splits line:                                        error: Could not access 'test/testdata/PragmaThenSingleLineBlockHaddockSingleLineBlockComment.expected.hs'
error: Could not access 'test/testdata/PragmaThenLineHaddock.expected.hs'
error: Could not access 'test/testdata/BlockCommentThenMultiLineBlockHaddock.expected.hs'
OK (92.64s)
      Golden file did not exist; created
    Block comment then single-line block haddock splits line:                           OK (14.21s)
    Block comment then multi-line block haddock splits line:                            FAIL (77.34s)
      Test output was different from 'test/testdata/BlockCommentThenMultiLineBlockHaddock.expected.hs'. Output of ["git","-c","core.fileMode=false","diff","--no-index","--text","--exit-code","test/testdata/BlockCommentThenMultiLineBlockHaddock.expected.hs","/build/BlockCommentThenMultiLineBlockHaddock.expected732-15.actual"]:
      
      Use -p '/Block comment then multi-line block haddock splits line/' to rerun this test only.
    Pragma then line comment doesn't split line:                                        error: Could not access 'test/testdata/UnusedImports.expected.hs'
tests: <file descriptor: 270>: hPutBuf: resource vanished (Broken pipe)
tests: <file descriptor: 273>: hPutBuf: resource vanished (Broken pipe)
tests: <file descriptor: 275>: hPutBuf: resource vanished (Broken pipe)
TIMEOUT (600.06s)
      Timed out after 600s
      Use -p '/Pragma then line comment doesn'\''t split line/' to rerun this test only.
    Pragma then single-line block comment doesn't split line:                           OK (46.60s)
    Pragma then multi-line block comment splits line:                                   OK (18.17s)
    Pragma then line haddock splits line:                                               FAIL (65.19s)
      Test output was different from 'test/testdata/PragmaThenLineHaddock.expected.hs'. Output of ["git","-c","core.fileMode=false","diff","--no-index","--text","--exit-code","test/testdata/PragmaThenLineHaddock.expected.hs","/build/PragmaThenLineHaddock.expected732-12.actual"]:
      
      Use -p '/Pragma then line haddock splits line/' to rerun this test only.
    Pragma then single-line block haddock splits line:                                  OK (72.24s)
    Pragma then multi-line block haddock splits line:                                   OK (26.19s)
    Pragma then single-line block haddock single-line block comment splits line:        FAIL (57.55s)
      Test output was different from 'test/testdata/PragmaThenSingleLineBlockHaddockSingleLineBlockComment.expected.hs'. Output of ["git","-c","core.fileMode=false","diff","--no-index","--text","--exit-code","test/testdata/PragmaThenSingleLineBlockHaddockSingleLineBlockComment.expected.hs","/build/PragmaThenSingleLineBlockHaddockSingleLineBlockComment.expected732-10.actual"]:
      
      Use -p '/Pragma then single-line block haddock single-line block comment splits line/' to rerun this test only.
    Block comment then single-line block haddock single-line block comment splits line: OK (53.96s)
    Pragma then line haddock then newline line comment splits line:                     OK (35.82s)
    does not add pragma after OPTIONS_GHC pragma located after a declaration:           OK (60.52s)
    adds LANGUAGE with no other pragmas at start ignoring later INLINE pragma:          OK (50.57s)
    adds LANGUAGE before Doc comments after interchanging pragmas:                      OK (98.19s)
    Add language after altering OPTIONS_GHC and Language:                               OK (84.44s)
    Add language after pragmas with non standard space between prefix and name:         OK (68.95s)
    adds LANGUAGE after OptGHC at start ignoring later INLINE pragma:                   OK (122.35s)
    adds LANGUAGE ignore later Ann pragma:                                              OK (80.41s)
    adds LANGUAGE after interchanging pragmas ignoring later Ann pragma:                OK (95.44s)
    adds LANGUAGE after OptGHC preceded by another language pragma:                     OK (87.98s)
    adds LANGUAGE pragma after shebang and last language pragma:                        OK (101.99s)
    adds above module keyword on first line:                                            OK (117.53s)
    adds LANGUAGE pragma after GHC_OPTIONS:                                             OK (106.70s)
    adds LANGUAGE pragma after shebang and GHC_OPTIONS:                                 OK (112.25s)
      Golden file did not exist; created
    adds LANGUAGE pragma after shebang, GHC_OPTIONS and language pragma:                OK (115.37s)
    adds LANGUAGE pragma after all others ignoring later INLINE pragma:                 OK (120.38s)
    adds LANGUAGE pragma after all others ignoring multiple later INLINE pragma:        OK (126.34s)
    adds LANGUAGE pragma correctly ignoring later INLINE pragma:                        OK (143.73s)
    adds TypeApplications pragma:                                                       OK (130.40s)
    after shebang:                                                                      OK (135.11s)
    append to existing pragmas:                                                         TIMEOUT (600.06s)
      Timed out after 600s
      Use -p '/append to existing pragmas/' to rerun this test only.
    before doc comments:                                                                OK (140.67s)
    before doc comments:                                                                OK (146.58s)
    before doc comments:                                                                FAIL (149.32s)
      Test output was different from 'test/testdata/UnusedImports.expected.hs'. Output of ["git","-c","core.fileMode=false","diff","--no-index","--text","--exit-code","test/testdata/UnusedImports.expected.hs","/build/UnusedImports.expected732-35.actual"]:
      
      Use -p '$0=="pragmas.code actions.before doc comments"' to rerun this test only.
    adds TypeSynonymInstances pragma:                                                   OK (152.36s)
  additional code actions
    no duplication:                                                                     OK (159.63s)
    doesn't suggest disabling type errors:                                              OK (157.48s)
  completions
    completes pragmas:                                                                  FAIL
      Exception: Timed out waiting to receive a message from the server.
      Last message received:
      {
          "jsonrpc": "2.0",
          "method": "kick/done",
          "params": [
              "/build/hls-pragmas-plugin-1.0.3.0/test/testdata/Completion.hs"
          ]
      }
      Use -p '$0=="pragmas.completions.completes pragmas"' to rerun this test only.
    completes pragmas with existing closing pragma bracket:                             FAIL
      Exception: Timed out waiting to receive a message from the server.
      Last message received:
      {
          "jsonrpc": "2.0",
          "method": "kick/done",
          "params": [
              "/build/hls-pragmas-plugin-1.0.3.0/test/testdata/Completion.hs"
          ]
      }
      Use -p '/completes pragmas with existing closing pragma bracket/' to rerun this test only.
    completes pragmas with existing closing comment bracket:                            FAIL
      Exception: Timed out waiting to receive a message from the server.
      Last message received:
      {
          "jsonrpc": "2.0",
          "method": "kick/done",
          "params": [
              "/build/hls-pragmas-plugin-1.0.3.0/test/testdata/Completion.hs"
          ]
      }
      Use -p '/completes pragmas with existing closing comment bracket/' to rerun this test only.
    completes pragmas with existing closing bracket:                                    TIMEOUT (600.06s)
      Timed out after 600s
      Use -p '/completes pragmas with existing closing bracket/' to rerun this test only.
    completes options pragma:                                                           FAIL
      Exception: Timed out waiting to receive a message from the server.
      Last message received:
      {
          "jsonrpc": "2.0",
          "method": "kick/done",
          "params": [
              "/build/hls-pragmas-plugin-1.0.3.0/test/testdata/Completion.hs"
          ]
      }
      Use -p '/completes options pragma/' to rerun this test only.
    completes ghc options pragma values:                                                FAIL
      Exception: Timed out waiting to receive a message from the server.
      Last message received:
      {
          "jsonrpc": "2.0",
          "method": "kick/done",
          "params": [
              "/build/hls-pragmas-plugin-1.0.3.0/test/testdata/Completion.hs"
          ]
      }
      Use -p '/completes ghc options pragma values/' to rerun this test only.
    completes language extensions:                                                      TIMEOUT (600.06s)
      Timed out after 600s
      Use -p '$0=="pragmas.completions.completes language extensions"' to rerun this test only.
    completes language extensions case insensitive:                                     TIMEOUT (600.06s)
      Timed out after 600s
      Use -p '/completes language extensions case insensitive/' to rerun this test only.
    completes the Strict language extension:                                            TIMEOUT (600.06s)
      Timed out after 600s
      Use -p '/completes the Strict language extension/' to rerun this test only.
    completes No- language extensions:                                                  TIMEOUT (600.05s)
      Timed out after 600s
      Use -p '/completes No- language extensions/' to rerun this test only.
    completes GHC2021 extensions:                                                       TIMEOUT (expected: GHC2021 flag introduced since ghc9.2) (600.19s)
      Timed out after 600s (expected failure)
  expand snippet to pragma
    LANGUAGE:                                                                           TIMEOUT (600.05s)
      Timed out after 600s
      Use -p '/expand snippet to pragma.LANGUAGE/' to rerun this test only.
    OPTIONS_GHC:                                                                        TIMEOUT (600.05s)
      Timed out after 600s
      Use -p '/expand snippet to pragma.OPTIONS_GHC/' to rerun this test only.
    INLINE:                                                                             TIMEOUT (600.05s)
      Timed out after 600s
      Use -p '/expand snippet to pragma.INLINE/' to rerun this test only.
    NOINLINE:                                                                           TIMEOUT (600.05s)
      Timed out after 600s
      Use -p '/NOINLINE/' to rerun this test only.
    INLINABLE:                                                                          TIMEOUT (600.04s)
      Timed out after 600s
      Use -p '/INLINABLE/' to rerun this test only.
    WARNING:                                                                            TIMEOUT (600.04s)
      Timed out after 600s
      Use -p '/WARNING/' to rerun this test only.
    DEPRECATED:                                                                         TIMEOUT (600.04s)
      Timed out after 600s
      Use -p '/DEPRECATED/' to rerun this test only.
    ANN:                                                                                TIMEOUT (600.04s)
      Timed out after 600s
      Use -p '/ANN/' to rerun this test only.
    RULES:                                                                              TIMEOUT (600.04s)
      Timed out after 600s
      Use -p '/RULES/' to rerun this test only.
    SPECIALIZE:                                                                         TIMEOUT (600.03s)
      Timed out after 600s
      Use -p '$0=="pragmas.expand snippet to pragma.SPECIALIZE"' to rerun this test only.
    SPECIALIZE INLINE:                                                                  TIMEOUT (600.03s)
      Timed out after 600s
      Use -p '/SPECIALIZE INLINE/' to rerun this test only.
    SPECIALISE:                                                                         TIMEOUT (600.03s)
      Timed out after 600s
      Use -p '$0=="pragmas.expand snippet to pragma.SPECIALISE"' to rerun this test only.
    SPECIALISE INLINE:                                                                  TIMEOUT (600.06s)
      Timed out after 600s
      Use -p '/SPECIALISE INLINE/' to rerun this test only.
    MINIMAL:                                                                            TIMEOUT (602.70s)
      Timed out after 600s
      Use -p '/MINIMAL/' to rerun this test only.
    UNPACK:                                                                             TIMEOUT (600.07s)
      Timed out after 600s
      Use -p '/expand snippet to pragma.UNPACK/' to rerun this test only.
    NOUNPACK:                                                                           TIMEOUT (600.00s)
      Timed out after 600s
      Use -p '/NOUNPACK/' to rerun this test only.
    COMPLETE:                                                                           TIMEOUT (600.06s)
      Timed out after 600s
      Use -p '/COMPLETE/' to rerun this test only.
    OVERLAPPING:                                                                        TIMEOUT (600.01s)
      Timed out after 600s
      Use -p '/OVERLAPPING/' to rerun this test only.
    OVERLAPPABLE:                                                                       TIMEOUT (600.03s)
      Timed out after 600s
      Use -p '/OVERLAPPABLE/' to rerun this test only.
    OVERLAPS:                                                                           TIMEOUT (600.01s)
      Timed out after 600s
      Use -p '/OVERLAPS/' to rerun this test only.
    INCOHERENT:                                                                         TIMEOUT (600.02s)
      Timed out after 600s
      Use -p '/INCOHERENT/' to rerun this test only.

37 out of 73 tests failed (651.70s)
Test suite tests: FAIL
Test suite logged to: dist/test/hls-pragmas-plugin-1.0.3.0-tests.log
0 of 1 test suites (0 of 1 test cases) passed.
```
