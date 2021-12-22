From: "AlexKnauth" <AlexKnauth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Gambit and Gerbil Scheme: fixes for aarch64-darwin, Leveldb: 1.20 -> 1.23
Date: Wed, 22 Dec 2021 17:48:16 +0000
Message-ID: <151780.c999758137@nixpkgs.nixlore.dev>
In-Reply-To: <151780@nixpkgs.nixlore.dev>
References: <151780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151780#issuecomment-999758137
X-GitHub-Login: AlexKnauth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There may be some errors in packages that depend on the packages changed... when I run:
```
nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"
```
I get these errors showing up:
```
$ nix --experimental-features nix-command build --no-link --keep-going -f /Users/Alex/.cache/nixpkgs-review/rev-4cd5481f71a76e331ea04101c1656a6b8090d2d1/build.nix
error: builder for '/nix/store/w19zf5bxaybh6ggc6zcawg2lp8cw9pir-irrlicht-mac-1.8.4.drv' failed with exit code 2;
       last 10 log lines:
       > /tmp/nix-build-irrlicht-mac-1.8.4.drv-0/source/source/Irrlicht/MacOSX/CIrrDeviceMacOSX.mm:1842:25: warning: 'CGDisplayModeCopyPixelEncoding' is deprecated: first deprecated in macOS 10.11 - No longer supported [-Wdeprecated-declarations]
       >                         CFStringRef pixEnc = CGDisplayModeCopyPixelEncoding(CurrentMode);
       >                                              ^
       > /nix/store/j0n5nx9jwmdir8hs7nz3x35g6jx9r84f-apple-framework-CoreGraphics-11.0.0/Library/Frameworks/CoreGraphics.framework/Headers/CGDirectDisplay.h:177:34: note: 'CGDisplayModeCopyPixelEncoding' has been explicitly marked deprecated here
       > CG_EXTERN CFStringRef __nullable CGDisplayModeCopyPixelEncoding(
       >                                  ^
       > 88 warnings and 2 errors generated.
       > make[2]: *** [CMakeFiles/Irrlicht.dir/build.make:4332: CMakeFiles/Irrlicht.dir/source/Irrlicht/MacOSX/CIrrDeviceMacOSX.mm.o] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:83: CMakeFiles/Irrlicht.dir/all] Error 2
       > make: *** [Makefile:136: all] Error 2
       For full logs, run 'nix log /nix/store/w19zf5bxaybh6ggc6zcawg2lp8cw9pir-irrlicht-mac-1.8.4.drv'.
error: 1 dependencies of derivation '/nix/store/c5y63axjf514wcq1s05ahcxqamn76bgv-minetest-0.4.17.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jqi4477hv50l5px2k7ib0h8zdx3pncyb-minetest-5.4.1.drv' failed to build
error: builder for '/nix/store/jam6997lnz1y357kzr635di0gysrjlx0-python3.8-plyvel-1.3.0.drv' failed with exit code 1;
       last 10 log lines:
       >     from ._plyvel import (  # noqa
       > ImportError: dlopen(/private/tmp/nix-build-python3.8-plyvel-1.3.0.drv-0/plyvel-1.3.0/plyvel/_plyvel.cpython-38-darwin.so, 0x0002): symbol not found in flat namespace '__ZTIN7leveldb10ComparatorE'
       >
       >
       > ----------------------------------------------------------------------
       > Ran 3 tests in 0.000s
       >
       > FAILED (errors=3)
       > Test failed: <unittest.runner.TextTestResult run=3 errors=3 failures=0>
       > error: Test failed: <unittest.runner.TextTestResult run=3 errors=3 failures=0>
       For full logs, run 'nix log /nix/store/jam6997lnz1y357kzr635di0gysrjlx0-python3.8-plyvel-1.3.0.drv'.
error: builder for '/nix/store/3ajhh4gdyv9kr2j3p31nqgr0g3b6ia3q-python3.9-plyvel-1.3.0.drv' failed with exit code 1;
       last 10 log lines:
       >     from ._plyvel import (  # noqa
       > ImportError: dlopen(/private/tmp/nix-build-python3.9-plyvel-1.3.0.drv-0/plyvel-1.3.0/plyvel/_plyvel.cpython-39-darwin.so, 0x0002): symbol not found in flat namespace '__ZTIN7leveldb10ComparatorE'
       >
       >
       > ----------------------------------------------------------------------
       > Ran 3 tests in 0.000s
       >
       > FAILED (errors=3)
       > Test failed: <unittest.runner.TextTestResult run=3 errors=3 failures=0>
       > error: Test failed: <unittest.runner.TextTestResult run=3 errors=3 failures=0>
       For full logs, run 'nix log /nix/store/3ajhh4gdyv9kr2j3p31nqgr0g3b6ia3q-python3.9-plyvel-1.3.0.drv'.
error: 4 dependencies of derivation '/nix/store/vjqc05jqz0wp7q5fr4yqvwxnrp2j4lwg-review-shell.drv' failed to build
4 packages failed to build:
minetestserver_4 minetestserver_5 python38Packages.plyvel python39Packages.plyvel
```
The first error mentions something's been deprecated since `macOS 10.11` (OS X El Capitan released over 6 years ago)... I'm on `macOS 12.1`.

Edit: the first deprecation warning was only a warning at the end of the same log as an error, the actual first error is this:
```
/tmp/nix-build-irrlicht-mac-1.8.4.drv-0/source/source/Irrlicht/MacOSX/CIrrDeviceMacOSX.mm:645:7: error: cast from pointer to smaller type 'NSOpenGLPixelFormatAttribute' (aka 'unsigned int') loses information
                                                (NSOpenGLPixelFormatAttribute)nil
                                                ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
```
and the 2nd error in that same log is this:
```
/tmp/nix-build-irrlicht-mac-1.8.4.drv-0/source/source/Irrlicht/MacOSX/CIrrDeviceMacOSX.mm:671:26: error: cast from pointer to smaller type 'NSOpenGLPixelFormatAttribute' (aka 'unsigned int') loses information
                                                        windowattribs[14]=(NSOpenGLPixelFormatAttribute)nil;
                                                                          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
```
This may be related:
https://github.com/shybovycha/irrlicht-newton-game1#clang-60-compilation-errors-for-irrlicht
The suggested fix there was to change `nil` to `0`. I'll try adding that to the `mac_device.patch` file.
