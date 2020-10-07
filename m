From: "malte-v" <malte-v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskellPackages.HTF is broken
Date: Wed, 07 Oct 2020 16:51:25 +0000
Message-ID: <99963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99963
X-GitHub-Login: malte-v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
There seems to be some issue with the C compiler:
```
➜  nixpkgs git:(master) nix-build --no-out-link -A haskellPackages.HTF --arg config '{allowBroken = true;}'
these derivations will be built:
  /nix/store/ygrpp8pl24nyb6ij1221kskpi035zpq9-HTF-0.14.0.3.drv
building '/nix/store/ygrpp8pl24nyb6ij1221kskpi035zpq9-HTF-0.14.0.3.drv'...
setupCompilerEnvironmentPhase
Build with /nix/store/w30rhw13ji6vkv0zksms5h7897cxvl90-ghc-8.8.4.
unpacking sources
unpacking source archive /nix/store/lwvbd17zw9hj1bl7sqz16f3f3ns3ds66-HTF-0.14.0.3.tar.gz
source root is HTF-0.14.0.3
setting SOURCE_DATE_EPOCH to timestamp 1576232895 of file HTF-0.14.0.3/ChangeLog
patching sources
compileBuildDriverPhase
setupCompileFlags: -package-db=/build/setup-package.conf.d -j4 +RTS -A64M -RTS -threaded -rtsopts
[1 of 1] Compiling Main             ( Setup.hs, /build/Main.o )
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/2i5abg5pgxv3mds2y0xh36115mcbgbd4-HTF-0.14.0.3 --libdir=$prefix/lib/$compiler --libsubdir=$abi/$libname --docdir=/nix/store/82pckzmwj25addpgsh8jwm07ax2qgm4c-HTF-0.14.0.3-doc/share/doc/HTF-0.14.0.3 --with-gcc=gcc --package-db=/build/package.conf.d --ghc-options=-j4 +RTS -A64M -RTS --disable-split-objs --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --disable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --ghc-option=-split-sections --extra-lib-dirs=/nix/store/pk73wc0x32y2bmbiqiddb084w398ab6y-ncurses-6.2/lib --extra-lib-dirs=/nix/store/s0mblhs5vmjza9dmipn74rwqflxy1fw7-libffi-3.3/lib --extra-lib-dirs=/nix/store/fphpbj8jpyibz0l2xspidg6s7zm7xyb5-gmp-6.2.0/lib
Preparing everything for building ...
Done with preparing!
Using Parsec parser
Configuring HTF-0.14.0.3...
Dependency Diff >=0.3: using Diff-0.4.0
Dependency HUnit >=1.2.5: using HUnit-1.6.0.0
Dependency QuickCheck >=2.3: using QuickCheck-2.13.2
Dependency aeson >=0.11: using aeson-1.4.7.1
Dependency array -any: using array-0.5.4.0
Dependency base ==4.*: using base-4.13.0.0
Dependency base64-bytestring -any: using base64-bytestring-1.0.0.3
Dependency bytestring >=0.9: using bytestring-0.10.10.1
Dependency containers >=0.5: using containers-0.6.2.1
Dependency cpphs >=1.19: using cpphs-1.20.9.1
Dependency directory >=1.0: using directory-1.3.6.0
Dependency haskell-src -any: using haskell-src-1.0.3.1
Dependency lifted-base >=0.1: using lifted-base-0.2.3.12
Dependency monad-control >=0.3: using monad-control-1.0.2.3
Dependency mtl >=1.1: using mtl-2.2.2
Dependency old-time >=1.0: using old-time-1.1.0.3
Dependency pretty >=1.0: using pretty-1.1.3.6
Dependency process >=1.0: using process-1.6.9.0
Dependency random >=1.0: using random-1.1
Dependency regex-compat >=0.92: using regex-compat-0.95.2.0
Dependency text >=0.11: using text-1.2.4.0
Dependency time -any: using time-1.9.3
Dependency unix >=2.4: using unix-2.7.2.2
Dependency vector -any: using vector-0.12.1.2
Dependency xmlgen >=0.6: using xmlgen-0.6.2.2
Dependency HTF -any: using HTF-0.14.0.3
Dependency HUnit -any: using HUnit-1.6.0.0
Dependency array -any: using array-0.5.4.0
Dependency base ==4.*: using base-4.13.0.0
Dependency cpphs >=1.19: using cpphs-1.20.9.1
Dependency directory >=1.0: using directory-1.3.6.0
Dependency mtl >=1.1: using mtl-2.2.2
Dependency old-time >=1.0: using old-time-1.1.0.3
Dependency random >=1.0: using random-1.1
Dependency text -any: using text-1.2.4.0
Source component graph:
    component lib
    component exe:htfpp dependency lib
Configured component graph:
    component HTF-0.14.0.3-1R7jX2AwQIk9RCfKHYvmOv
        include Diff-0.4.0-2mjKm06J7q93AfCNNQ75Rh
        include HUnit-1.6.0.0-2wWfbkOZRuDFC7zpVxnAK0
        include QuickCheck-2.13.2-4wWbKcyoHya6ofaj2IHJWD
        include aeson-1.4.7.1-GSnIImkzXX43SpebCh2lMp
        include array-0.5.4.0
        include base-4.13.0.0
        include base64-bytestring-1.0.0.3-LWthRXtQS3gFBMgkoPVig7
        include bytestring-0.10.10.1
        include containers-0.6.2.1
        include cpphs-1.20.9.1-C3nRqcZsMTNIK88xtxvJqV
        include directory-1.3.6.0
        include haskell-src-1.0.3.1-H5ZnFkUVSOoB1EbSuSnHc0
        include lifted-base-0.2.3.12-Liy6RxYj38fDhHXKqdzdQ6
        include monad-control-1.0.2.3-9JJ59PoAW9O7QnVNU7pcB6
        include mtl-2.2.2
        include old-time-1.1.0.3-75MCuoGSdcPG1Cpmm1miBJ
        include pretty-1.1.3.6
        include process-1.6.9.0
        include random-1.1-CUqV1zxrwrE4K5XCdTZSYy
        include regex-compat-0.95.2.0-JHAKjtvPnHX3kNlqiIV2uY
        include text-1.2.4.0
        include time-1.9.3
        include unix-2.7.2.2
        include vector-0.12.1.2-x4yMQmfbiF2xaJk4vZJ1P
        include xmlgen-0.6.2.2-1RaiJoPhtdKFOejuMJ5f3a
    component HTF-0.14.0.3-K7RJvpwBOwbKgKxv7NSh9o-htfpp
        include HTF-0.14.0.3-1R7jX2AwQIk9RCfKHYvmOv
        include HUnit-1.6.0.0-2wWfbkOZRuDFC7zpVxnAK0
        include array-0.5.4.0
        include base-4.13.0.0
        include cpphs-1.20.9.1-C3nRqcZsMTNIK88xtxvJqV
        include directory-1.3.6.0
        include mtl-2.2.2
        include old-time-1.1.0.3-75MCuoGSdcPG1Cpmm1miBJ
        include random-1.1-CUqV1zxrwrE4K5XCdTZSYy
        include text-1.2.4.0
Linked component graph:
    unit HTF-0.14.0.3-1R7jX2AwQIk9RCfKHYvmOv
        include Diff-0.4.0-2mjKm06J7q93AfCNNQ75Rh
        include HUnit-1.6.0.0-2wWfbkOZRuDFC7zpVxnAK0
        include QuickCheck-2.13.2-4wWbKcyoHya6ofaj2IHJWD
        include aeson-1.4.7.1-GSnIImkzXX43SpebCh2lMp
        include array-0.5.4.0
        include base-4.13.0.0
        include base64-bytestring-1.0.0.3-LWthRXtQS3gFBMgkoPVig7
        include bytestring-0.10.10.1
        include containers-0.6.2.1
        include cpphs-1.20.9.1-C3nRqcZsMTNIK88xtxvJqV
        include directory-1.3.6.0
        include haskell-src-1.0.3.1-H5ZnFkUVSOoB1EbSuSnHc0
        include lifted-base-0.2.3.12-Liy6RxYj38fDhHXKqdzdQ6
        include monad-control-1.0.2.3-9JJ59PoAW9O7QnVNU7pcB6
        include mtl-2.2.2
        include old-time-1.1.0.3-75MCuoGSdcPG1Cpmm1miBJ
        include pretty-1.1.3.6
        include process-1.6.9.0
        include random-1.1-CUqV1zxrwrE4K5XCdTZSYy
        include regex-compat-0.95.2.0-JHAKjtvPnHX3kNlqiIV2uY
        include text-1.2.4.0
        include time-1.9.3
        include unix-2.7.2.2
        include vector-0.12.1.2-x4yMQmfbiF2xaJk4vZJ1P
        include xmlgen-0.6.2.2-1RaiJoPhtdKFOejuMJ5f3a
        Test.Framework=HTF-0.14.0.3-1R7jX2AwQIk9RCfKHYvmOv:Test.Framework,Test.Framework.AssertM=HTF-0.14.0.3-1R7jX2AwQIk9RCfKHYvmOv:Test.Framework.AssertM,Test.Framework.BlackBoxTest=HTF-0.14.0.3-1R7jX2AwQIk9RCfKHYvmOv:Test.Framework.BlackBoxTest,Test.Framework.CmdlineOptions=HTF-0.14.0.3-1R7jX2AwQIk9RCfKHYvmOv:Test.Framework.CmdlineOptions,Test.Framework.Colors=HTF-0.14.0.3-1R7jX2AwQIk9RCfKHYvmOv:Test.Framework.Colors,Test.Framework.HUnitWrapper=HTF-0.14.0.3-1R7jX2AwQIk9RCfKHYvmOv:Test.Framework.HUnitWrapper,Test.Framework.History=HTF-0.14.0.3-1R7jX2AwQIk9RCfKHYvmOv:Test.Framework.History,Test.Framework.JsonOutput=HTF-0.14.0.3-1R7jX2AwQIk9RCfKHYvmOv:Test.Framework.JsonOutput,Test.Framework.Location=HTF-0.14.0.3-1R7jX2AwQIk9RCfKHYvmOv:Test.Framework.Location,Test.Framework.Preprocessor=HTF-0.14.0.3-1R7jX2AwQIk9RCfKHYvmOv:Test.Framework.Preprocessor,Test.Framework.Pretty=HTF-0.14.0.3-1R7jX2AwQIk9RCfKHYvmOv:Test.Framework.Pretty,Test.Framework.PrettyHaskell=HTF-0.14.0.3-1R7jX2AwQIk9RCfKHYvmOv:Test.Framework.PrettyHaskell,Test.Framework.QuickCheckWrapper=HTF-0.14.0.3-1R7jX2AwQIk9RCfKHYvmOv:Test.Framework.QuickCheckWrapper,Test.Framework.TestInterface=HTF-0.14.0.3-1R7jX2AwQIk9RCfKHYvmOv:Test.Framework.TestInterface,Test.Framework.TestManager=HTF-0.14.0.3-1R7jX2AwQIk9RCfKHYvmOv:Test.Framework.TestManager,Test.Framework.TestReporter=HTF-0.14.0.3-1R7jX2AwQIk9RCfKHYvmOv:Test.Framework.TestReporter,Test.Framework.TestTypes=HTF-0.14.0.3-1R7jX2AwQIk9RCfKHYvmOv:Test.Framework.TestTypes,Test.Framework.ThreadPool=HTF-0.14.0.3-1R7jX2AwQIk9RCfKHYvmOv:Test.Framework.ThreadPool,Test.Framework.Tutorial=HTF-0.14.0.3-1R7jX2AwQIk9RCfKHYvmOv:Test.Framework.Tutorial,Test.Framework.XmlOutput=HTF-0.14.0.3-1R7jX2AwQIk9RCfKHYvmOv:Test.Framework.XmlOutput
    unit HTF-0.14.0.3-K7RJvpwBOwbKgKxv7NSh9o-htfpp
        include HTF-0.14.0.3-1R7jX2AwQIk9RCfKHYvmOv
        include HUnit-1.6.0.0-2wWfbkOZRuDFC7zpVxnAK0
        include array-0.5.4.0
        include base-4.13.0.0
        include cpphs-1.20.9.1-C3nRqcZsMTNIK88xtxvJqV
        include directory-1.3.6.0
        include mtl-2.2.2
        include old-time-1.1.0.3-75MCuoGSdcPG1Cpmm1miBJ
        include random-1.1-CUqV1zxrwrE4K5XCdTZSYy
        include text-1.2.4.0
Ready component graph:
    definite HTF-0.14.0.3-1R7jX2AwQIk9RCfKHYvmOv
        depends Diff-0.4.0-2mjKm06J7q93AfCNNQ75Rh
        depends HUnit-1.6.0.0-2wWfbkOZRuDFC7zpVxnAK0
        depends QuickCheck-2.13.2-4wWbKcyoHya6ofaj2IHJWD
        depends aeson-1.4.7.1-GSnIImkzXX43SpebCh2lMp
        depends array-0.5.4.0
        depends base-4.13.0.0
        depends base64-bytestring-1.0.0.3-LWthRXtQS3gFBMgkoPVig7
        depends bytestring-0.10.10.1
        depends containers-0.6.2.1
        depends cpphs-1.20.9.1-C3nRqcZsMTNIK88xtxvJqV
        depends directory-1.3.6.0
        depends haskell-src-1.0.3.1-H5ZnFkUVSOoB1EbSuSnHc0
        depends lifted-base-0.2.3.12-Liy6RxYj38fDhHXKqdzdQ6
        depends monad-control-1.0.2.3-9JJ59PoAW9O7QnVNU7pcB6
        depends mtl-2.2.2
        depends old-time-1.1.0.3-75MCuoGSdcPG1Cpmm1miBJ
        depends pretty-1.1.3.6
        depends process-1.6.9.0
        depends random-1.1-CUqV1zxrwrE4K5XCdTZSYy
        depends regex-compat-0.95.2.0-JHAKjtvPnHX3kNlqiIV2uY
        depends text-1.2.4.0
        depends time-1.9.3
        depends unix-2.7.2.2
        depends vector-0.12.1.2-x4yMQmfbiF2xaJk4vZJ1P
        depends xmlgen-0.6.2.2-1RaiJoPhtdKFOejuMJ5f3a
    definite HTF-0.14.0.3-K7RJvpwBOwbKgKxv7NSh9o-htfpp
        depends HTF-0.14.0.3-1R7jX2AwQIk9RCfKHYvmOv
        depends HUnit-1.6.0.0-2wWfbkOZRuDFC7zpVxnAK0
        depends array-0.5.4.0
        depends base-4.13.0.0
        depends cpphs-1.20.9.1-C3nRqcZsMTNIK88xtxvJqV
        depends directory-1.3.6.0
        depends mtl-2.2.2
        depends old-time-1.1.0.3-75MCuoGSdcPG1Cpmm1miBJ
        depends random-1.1-CUqV1zxrwrE4K5XCdTZSYy
        depends text-1.2.4.0
Using Cabal-3.0.1.0 compiled by ghc-8.8
Using compiler: ghc-8.8.4
Using install prefix: /nix/store/2i5abg5pgxv3mds2y0xh36115mcbgbd4-HTF-0.14.0.3
Executables installed in:
/nix/store/2i5abg5pgxv3mds2y0xh36115mcbgbd4-HTF-0.14.0.3/bin
Libraries installed in:
/nix/store/2i5abg5pgxv3mds2y0xh36115mcbgbd4-HTF-0.14.0.3/lib/ghc-8.8.4/x86_64-linux-ghc-8.8.4/HTF-0.14.0.3-1R7jX2AwQIk9RCfKHYvmOv
Dynamic Libraries installed in:
/nix/store/2i5abg5pgxv3mds2y0xh36115mcbgbd4-HTF-0.14.0.3/lib/ghc-8.8.4/x86_64-linux-ghc-8.8.4
Private executables installed in:
/nix/store/2i5abg5pgxv3mds2y0xh36115mcbgbd4-HTF-0.14.0.3/libexec/x86_64-linux-ghc-8.8.4/HTF-0.14.0.3
Data files installed in:
/nix/store/2i5abg5pgxv3mds2y0xh36115mcbgbd4-HTF-0.14.0.3/share/x86_64-linux-ghc-8.8.4/HTF-0.14.0.3
Documentation installed in:
/nix/store/82pckzmwj25addpgsh8jwm07ax2qgm4c-HTF-0.14.0.3-doc/share/doc/HTF-0.14.0.3
Configuration files installed in:
/nix/store/2i5abg5pgxv3mds2y0xh36115mcbgbd4-HTF-0.14.0.3/etc
No alex found
Using ar found on system at:
/nix/store/p792j5f44l3f0xi7ai5jllwnxqwnka88-binutils-2.31.1/bin/ar
No c2hs found
Using cpphs version 1.20.9 found on system at:
/nix/store/m4fgmv9s58kq4gv0kfnsyf8cwp7nbv6k-cpphs-1.20.9.1/bin/cpphs
No doctest found
Using gcc version 9.3.0 given by user at:
/nix/store/8pbwywcj6vbswz7xmy2dh716x8blgh8w-gcc-wrapper-9.3.0/bin/gcc
Using ghc version 8.8.4 found on system at:
/nix/store/w30rhw13ji6vkv0zksms5h7897cxvl90-ghc-8.8.4/bin/ghc
Using ghc-pkg version 8.8.4 found on system at:
/nix/store/w30rhw13ji6vkv0zksms5h7897cxvl90-ghc-8.8.4/bin/ghc-pkg
No ghcjs found
No ghcjs-pkg found
No greencard found
Using haddock version 2.23.0 found on system at:
/nix/store/w30rhw13ji6vkv0zksms5h7897cxvl90-ghc-8.8.4/bin/haddock
No happy found
Using haskell-suite found on system at: haskell-suite-dummy-location
Using haskell-suite-pkg found on system at: haskell-suite-pkg-dummy-location
No hmake found
Using hpc version 0.67 found on system at:
/nix/store/w30rhw13ji6vkv0zksms5h7897cxvl90-ghc-8.8.4/bin/hpc
Using hsc2hs version 0.68.7 found on system at:
/nix/store/w30rhw13ji6vkv0zksms5h7897cxvl90-ghc-8.8.4/bin/hsc2hs
Using hscolour version 1.24 found on system at:
/nix/store/5f0fkiar1rx01wna3yhiajsyy1pi4dvm-hscolour-1.24.4/bin/HsColour
No jhc found
Using ld found on system at:
/nix/store/5sj06x18pd8an12ndl65hlwmp8afnrwa-binutils-wrapper-2.31.1/bin/ld.gold
No pkg-config found
Using runghc version 8.8.4 found on system at:
/nix/store/w30rhw13ji6vkv0zksms5h7897cxvl90-ghc-8.8.4/bin/runghc
Using strip version 2.31 found on system at:
/nix/store/p792j5f44l3f0xi7ai5jllwnxqwnka88-binutils-2.31.1/bin/strip
Using tar found on system at:
/nix/store/1yyn6aar4kw3vjn2fs5xv5jxywdly8wn-gnutar-1.32/bin/tar
No uhc found
building
Preprocessing library for HTF-0.14.0.3..
Building library for HTF-0.14.0.3..
[ 1 of 24] Compiling Paths_HTF        ( dist/build/autogen/Paths_HTF.hs, dist/build/Paths_HTF.o )
[ 2 of 24] Compiling Test.Framework.Colors ( Test/Framework/Colors.hs, dist/build/Test/Framework/Colors.o )
[ 3 of 24] Compiling Test.Framework.Diff ( Test/Framework/Diff.hs, dist/build/Test/Framework/Diff.o )
[ 4 of 24] Compiling Test.Framework.Location ( Test/Framework/Location.hs, dist/build/Test/Framework/Location.o )
[ 5 of 24] Compiling Test.Framework.Preprocessor ( Test/Framework/Preprocessor.hs, dist/build/Test/Framework/Preprocessor.o )
[ 6 of 24] Compiling Test.Framework.Pretty ( Test/Framework/Pretty.hs, dist/build/Test/Framework/Pretty.o )
[ 7 of 24] Compiling Test.Framework.Process ( Test/Framework/Process.hs, dist/build/Test/Framework/Process.o )
[ 8 of 24] Compiling Test.Framework.TestInterface ( Test/Framework/TestInterface.hs, dist/build/Test/Framework/TestInterface.o )
[ 9 of 24] Compiling Test.Framework.History ( Test/Framework/History.hs, dist/build/Test/Framework/History.o )
[10 of 24] Compiling Test.Framework.AssertM ( Test/Framework/AssertM.hs, dist/build/Test/Framework/AssertM.o )

Test/Framework/AssertM.hs:16:1: warning: [-Wunused-imports]
    The import of ‘Control.Applicative’ is redundant
      except perhaps to import instances from ‘Control.Applicative’
    To import instances alone, use: import Control.Applicative()
   |
16 | import Control.Applicative (Applicative(..))
   | ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
[11 of 24] Compiling Test.Framework.TestTypes ( Test/Framework/TestTypes.hs, dist/build/Test/Framework/TestTypes.o )
[12 of 24] Compiling Test.Framework.JsonOutput ( Test/Framework/JsonOutput.hs, dist/build/Test/Framework/JsonOutput.o )
[13 of 24] Compiling Test.Framework.ThreadPool ( Test/Framework/ThreadPool.hs, dist/build/Test/Framework/ThreadPool.o )
[14 of 24] Compiling Test.Framework.Tutorial ( Test/Framework/Tutorial.hs, dist/build/Test/Framework/Tutorial.o )
[15 of 24] Compiling Test.Framework.Utils ( Test/Framework/Utils.hs, dist/build/Test/Framework/Utils.o )
[16 of 24] Compiling Test.Framework.QuickCheckWrapper ( Test/Framework/QuickCheckWrapper.hs, dist/build/Test/Framework/QuickCheckWrapper.o )
[17 of 24] Compiling Test.Framework.PrettyHaskell ( Test/Framework/PrettyHaskell.hs, dist/build/Test/Framework/PrettyHaskell.o )
[18 of 24] Compiling Test.Framework.HUnitWrapper ( Test/Framework/HUnitWrapper.hs, dist/build/Test/Framework/HUnitWrapper.o )
[19 of 24] Compiling Test.Framework.XmlOutput ( Test/Framework/XmlOutput.hs, dist/build/Test/Framework/XmlOutput.o )
[20 of 24] Compiling Test.Framework.TestReporter ( Test/Framework/TestReporter.hs, dist/build/Test/Framework/TestReporter.o )
[21 of 24] Compiling Test.Framework.CmdlineOptions ( Test/Framework/CmdlineOptions.hs, dist/build/Test/Framework/CmdlineOptions.o )
[22 of 24] Compiling Test.Framework.TestManager ( Test/Framework/TestManager.hs, dist/build/Test/Framework/TestManager.o )
[23 of 24] Compiling Test.Framework.BlackBoxTest ( Test/Framework/BlackBoxTest.hs, dist/build/Test/Framework/BlackBoxTest.o )
[24 of 24] Compiling Test.Framework   ( Test/Framework.hs, dist/build/Test/Framework.o )
[ 1 of 24] Compiling Paths_HTF        ( dist/build/autogen/Paths_HTF.hs, dist/build/Paths_HTF.p_o )
[ 2 of 24] Compiling Test.Framework.Colors ( Test/Framework/Colors.hs, dist/build/Test/Framework/Colors.p_o )
[ 3 of 24] Compiling Test.Framework.Diff ( Test/Framework/Diff.hs, dist/build/Test/Framework/Diff.p_o )
[ 4 of 24] Compiling Test.Framework.Location ( Test/Framework/Location.hs, dist/build/Test/Framework/Location.p_o )
[ 5 of 24] Compiling Test.Framework.Preprocessor ( Test/Framework/Preprocessor.hs, dist/build/Test/Framework/Preprocessor.p_o )
cc1: error: unrecognized command line option ‘--layout’
cc1: error: unrecognized command line option ‘--hashes’
cc1: error: unrecognized command line option ‘--cpp’

<no location info>: error:
    `cc' failed in phase `C Compiler'. (Exit code: 1)
[ 6 of 24] Compiling Test.Framework.Pretty ( Test/Framework/Pretty.hs, dist/build/Test/Framework/Pretty.p_o )
[ 7 of 24] Compiling Test.Framework.Process ( Test/Framework/Process.hs, dist/build/Test/Framework/Process.p_o )
[ 8 of 24] Compiling Test.Framework.TestInterface ( Test/Framework/TestInterface.hs, dist/build/Test/Framework/TestInterface.p_o )
[ 9 of 24] Compiling Test.Framework.History ( Test/Framework/History.hs, dist/build/Test/Framework/History.p_o )
[10 of 24] Compiling Test.Framework.AssertM ( Test/Framework/AssertM.hs, dist/build/Test/Framework/AssertM.p_o )

Test/Framework/AssertM.hs:16:1: warning: [-Wunused-imports]
    The import of ‘Control.Applicative’ is redundant
      except perhaps to import instances from ‘Control.Applicative’
    To import instances alone, use: import Control.Applicative()
   |
16 | import Control.Applicative (Applicative(..))
   | ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
[11 of 24] Compiling Test.Framework.TestTypes ( Test/Framework/TestTypes.hs, dist/build/Test/Framework/TestTypes.p_o )
[12 of 24] Compiling Test.Framework.JsonOutput ( Test/Framework/JsonOutput.hs, dist/build/Test/Framework/JsonOutput.p_o )
[13 of 24] Compiling Test.Framework.ThreadPool ( Test/Framework/ThreadPool.hs, dist/build/Test/Framework/ThreadPool.p_o )
[14 of 24] Compiling Test.Framework.Tutorial ( Test/Framework/Tutorial.hs, dist/build/Test/Framework/Tutorial.p_o )
[15 of 24] Compiling Test.Framework.Utils ( Test/Framework/Utils.hs, dist/build/Test/Framework/Utils.p_o )
[16 of 24] Compiling Test.Framework.QuickCheckWrapper ( Test/Framework/QuickCheckWrapper.hs, dist/build/Test/Framework/QuickCheckWrapper.p_o )
[17 of 24] Compiling Test.Framework.PrettyHaskell ( Test/Framework/PrettyHaskell.hs, dist/build/Test/Framework/PrettyHaskell.p_o )
[18 of 24] Compiling Test.Framework.HUnitWrapper ( Test/Framework/HUnitWrapper.hs, dist/build/Test/Framework/HUnitWrapper.p_o )
cc1: error: unrecognized command line option ‘--layout’
cc1: error: unrecognized command line option ‘--hashes’
cc1: error: unrecognized command line option ‘--cpp’

<no location info>: error:
    `cc' failed in phase `C Compiler'. (Exit code: 1)
[19 of 24] Compiling Test.Framework.XmlOutput ( Test/Framework/XmlOutput.hs, dist/build/Test/Framework/XmlOutput.p_o )
[20 of 24] Compiling Test.Framework.TestReporter ( Test/Framework/TestReporter.hs, dist/build/Test/Framework/TestReporter.p_o )
[21 of 24] Compiling Test.Framework.CmdlineOptions ( Test/Framework/CmdlineOptions.hs, dist/build/Test/Framework/CmdlineOptions.p_o )
[22 of 24] Compiling Test.Framework.TestManager ( Test/Framework/TestManager.hs, dist/build/Test/Framework/TestManager.p_o )
[23 of 24] Compiling Test.Framework.BlackBoxTest ( Test/Framework/BlackBoxTest.hs, dist/build/Test/Framework/BlackBoxTest.p_o )
builder for '/nix/store/ygrpp8pl24nyb6ij1221kskpi035zpq9-HTF-0.14.0.3.drv' failed with exit code 1
error: build of '/nix/store/ygrpp8pl24nyb6ij1221kskpi035zpq9-HTF-0.14.0.3.drv' failed
```
HTF is a testing framework so fixing it may very well unbreak a couple of packages (I'd like to use `cases`, for example).

**To Reproduce**
Steps to reproduce the behavior:
See command above. Nixpkgs rev is 2c0dc389b40c96b8763e2206f46dca7889220ca5.

**Expected behavior**
The package builds.

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.7.12-arch1-1, Arch Linux, noversion`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `"nixpkgs-21.03pre244772.502845c3e31"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- haskellPackages.HTF
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/99963
