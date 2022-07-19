From: "jiegec" <jiegec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tinycc: fix for darwin
Date: Tue, 19 Jul 2022 01:25:01 +0000
Message-ID: <181990.c1188494119@nixpkgs.nixlore.dev>
In-Reply-To: <181990@nixpkgs.nixlore.dev>
References: <181990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181990#issuecomment-1188494119
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failing on aarch64-darwin:

```
../arm64-osx-tcc -ar rcs ../arm64-osx-libtcc1.a arm64-osx-lib-arm64.o arm64-osx-fetch_and_add.o arm64-osx-va_list.o
make[1]: Leaving directory '/private/tmp/nix-build-tcc-0.9.27+date=2022-01-11.drv-0/source/lib'
clang -o c67-tcc.o -c tcc.c -DTCC_TARGET_C67 -w  -DTCC_LIBTCC1="\"c67-libtcc1.a\""       -Wall -O2 -Wdeclaration-after-statement -fno-strict-aliasing -fheinous-gnu-extensions -Wno-pointer-sign -Wno-sign-compare -Wno-unused-result -Wno-string-plus-int -I.
clang -o c67-tcc c67-tcc.o -lm -lpthread -ldl -flat_namespace -undefined warning
ld: warning: ignoring file /nix/store/w864nsavm6gm97aqy5654dc1dppg7fw8-libSystem-11.0.0/lib/crt1.10.6.o, building for macOS-arm64 but attempting to link with file built for macOS-x86_64
buildPhase completed in 4 minutes 8 seconds
running tests
check flags: SHELL=/nix/store/m6pqblbr77ady86apyl7ickafgprjd9f-bash-5.1-p16/bin/bash VERBOSE=y test
make[1]: Entering directory '/private/tmp/nix-build-tcc-0.9.27+date=2022-01-11.drv-0/source/tests'
------------ hello-exe ------------
FIXME: handle reloc type 9 at 1052 [0x600002248022] to 1050
/nix/store/m6pqblbr77ady86apyl7ickafgprjd9f-bash-5.1-p16/bin/bash: line 1: 84412 Bus error: 10           ./hello
+ ../tcc -vv
tcc version 0.9.27 (AArch64 Darwin)
install: /nix/store/23rkk8fib8fb8ljv5dxqc492jam4n26w-tcc-0.9.27+date=2022-01-11/lib/tcc
include:
  /nix/store/w864nsavm6gm97aqy5654dc1dppg7fw8-libSystem-11.0.0/include
  /nix/store/23rkk8fib8fb8ljv5dxqc492jam4n26w-tcc-0.9.27+date=2022-01-11/lib/tcc/include
libraries:
  /nix/store/w864nsavm6gm97aqy5654dc1dppg7fw8-libSystem-11.0.0/lib
  /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/lib
libtcc1:
  /nix/store/23rkk8fib8fb8ljv5dxqc492jam4n26w-tcc-0.9.27+date=2022-01-11/lib/tcc/libtcc1.a
crt:
  -
elfinterp:
  /usr/lib/dyld
+ otool -L ../tcc
../tcc:
        @rpath/libtcc.dylib (compatibility version 0.9.27, current version 0.9.27)
        /usr/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1292.60.1)
+ exit 1
make[2]: *** [Makefile:87: hello-exe] Error 1
make[1]: *** [Makefile:83: all] Error 2
make[1]: Leaving directory '/private/tmp/nix-build-tcc-0.9.27+date=2022-01-11.drv-0/source/tests'
make: *** [Makefile:427: test] Error 2
error: builder for '/nix/store/sbhsnbrsqxz9dg3ldp3vilai4k5x1ysj-tcc-0.9.27+date=2022-01-11.drv' failed with exit code 2;

```
