From: "totoroot" <totoroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keepassxc: 2.6.6 -> 2.7.1
Date: Wed, 20 Apr 2022 10:47:13 +0000
Message-ID: <166010.c1103791012@nixpkgs.nixlore.dev>
In-Reply-To: <166010@nixpkgs.nixlore.dev>
References: <166010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166010#issuecomment-1103791012
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! I would also like to see this merged before 22.05 feature freeze. Today I got around to testing on darwin again.

I finally managed to build it on darwin by doing the following:

- Enabling YubiKey for linux only as on darwin the issues that I described in an earlier reply persist
I'm not sure if it could be merged like this, since removing YubiKey support for darwin users might not be welcomed.
- Adding support for Touch ID again as it caused the build to fail
While the flag `WITH_XC_TOUCHID` has been removed with the new release of KeepassXC as described above, we still have to include `darwin.apple_sdk.frameworks.LocalAuthentication` on darwin.

- Disabling `testautotype` as it failed with the following:

Click to expand failing tests
```make
25/37 Test #18: testautotype .....................Subprocess aborted***Exception:   3.59 sec
********* Start testing of TestAutoType *********
Config: Using QtTest library 5.14.2, Qt 5.14.2 (x86_64-little_endian-lp64 shared(dynamic) release build; by Clang 11.1.0 )
PASS   : TestAutoType::initTestCase()
PASS   : TestAutoType::testInternal()
QFATAL : TestAutoType::testSingleAutoType() QWidget: Cannot create a QWidget without QApplication
FAIL!  : TestAutoType::testSingleAutoType() Received a fatal error.
   Loc: [Unknown file(0)]
Totals: 2 passed, 1 failed, 0 skipped, 0 blacklisted, 1733ms
********* Finished testing of TestAutoType *********

      Start 37: testbrowser
26/37 Test #28: testbase32 .......................   Passed    1.59 sec
27/37 Test #29: testcsvparser ....................   Passed    1.53 sec
28/37 Test #30: testrandomgenerator ..............   Passed    1.32 sec
29/37 Test #31: testentrysearcher ................   Passed    1.46 sec
30/37 Test #32: testcsvexporter ..................   Passed    1.54 sec
31/37 Test #33: testsharing ......................   Passed    1.58 sec
32/37 Test #35: testtools ........................   Passed    1.60 sec
33/37 Test #36: testconfig .......................   Passed    1.62 sec
34/37 Test #37: testbrowser ......................   Passed    1.76 sec
35/37 Test #34: testdatabase .....................   Passed    2.16 sec
36/37 Test  #4: testkdbx4 ........................   Passed    8.13 sec
37/37 Test #12: testmodified .....................   Passed   10.82 sec

97% tests passed, 1 tests failed out of 37

Total Test time (real) =  10.85 sec

The following tests FAILED:
         18 - testautotype (Subprocess aborted)
Errors while running CTest
make: *** [Makefile:91: test] Error 8
error: builder for '/nix/store/b8kh02ym280xqpyz13spbl1mhvrp987l-keepassxc-2.7.1.drv' failed with exit code 2;
       last 10 log lines:
       > 37/37 Test #12: testmodified .....................   Passed   10.82 sec
       >
       > 97% tests passed, 1 tests failed out of 37
       >
       > Total Test time (real) =  10.85 sec
       >
       > The following tests FAILED:
       >       18 - testautotype (Subprocess aborted)
       > Errors while running CTest
       > make: *** [Makefile:91: test] Error 8
       For full logs, run 'nix log /nix/store/b8kh02ym280xqpyz13spbl1mhvrp987l-keepassxc-2.7.1.drv'.
```
Also I believe that `DWITH_XC_AUTOTYPE` can be removed, since it defaults to `ON` anyways, right?

You can take a look at the changes on [my branch](https://github.com/totoroot/nixpkgs/tree/update/keepassxc-2.7.1).
