From: "knl" <knl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libressl: 3.4.0 -> 3.4.1, libressl_3_2: 3.2.5 -> 3.2.7, fix generated pkg-config files
Date: Mon, 01 Nov 2021 08:56:13 +0000
Message-ID: <142232.c956049176@nixpkgs.nixlore.dev>
In-Reply-To: <142232@nixpkgs.nixlore.dev>
References: <142232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142232#issuecomment-956049176
X-GitHub-Login: knl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know if I'm doing something wrong, but neither this version nor 3.4.0 build on my macOS. I have test failures with the following message:
```
dyld: Library not loaded: libssl.50.dylib
  Referenced from: /private/tmp/nix-build-libressl-3.4.0.drv-0/libressl-3.4.1/build/tests/../apps/openssl/openssl
  Reason: image not found
/tmp/nix-build-libressl-3.4.0.drv-0/libressl-3.4.1/tests/testdsa.sh: line 24: 27614 Abort trap: 6           $cmd dsaparam 512 -out dsa512.pem

55/58 Test #48: ssltest ..........................***Failed    1.26 sec
dyld: Library not loaded: libssl.50.dylib
  Referenced from: /private/tmp/nix-build-libressl-3.4.0.drv-0/libressl-3.4.1/build/tests/../apps/openssl/openssl
  Reason: image not found
/tmp/nix-build-libressl-3.4.0.drv-0/libressl-3.4.1/tests/testssl: line 10: 27883 Abort trap: 6           $openssl version

56/58 Test #51: testrsa ..........................***Failed    1.15 sec
dyld: Library not loaded: libssl.50.dylib
  Referenced from: /private/tmp/nix-build-libressl-3.4.0.drv-0/libressl-3.4.1/build/tests/../apps/openssl/openssl
  Reason: image not found
/tmp/nix-build-libressl-3.4.0.drv-0/libressl-3.4.1/tests/testrsa.sh: line 24: 27652 Abort trap: 6           $cmd genrsa -out rsakey.pem

57/58 Test #50: testenc ..........................***Failed    1.19 sec
cat
dyld: Library not loaded: libssl.50.dylib
  Referenced from: /private/tmp/nix-build-libressl-3.4.0.drv-0/libressl-3.4.1/build/tests/../apps/openssl/openssl
  Reason: image not found
/tmp/nix-build-libressl-3.4.0.drv-0/libressl-3.4.1/tests/testenc.sh: line 24: 27639 Abort trap: 6           $cmd enc < $test > $test.cipher
dyld: Library not loaded: libssl.50.dylib
  Referenced from: /private/tmp/nix-build-libressl-3.4.0.drv-0/libressl-3.4.1/build/tests/../apps/openssl/openssl
  Reason: image not found
/tmp/nix-build-libressl-3.4.0.drv-0/libressl-3.4.1/tests/testenc.sh: line 25: 27908 Abort trap: 6           $cmd enc < $test.cipher > $test.clear
cmp: EOF on p.clear which is empty

58/58 Test #54: tlstest ..........................***Failed    1.04 sec
dyld: Library not loaded: libtls.22.dylib
  Referenced from: /private/tmp/nix-build-libressl-3.4.0.drv-0/libressl-3.4.1/build/tests/./tlstest
  Reason: image not found
/tmp/nix-build-libressl-3.4.0.drv-0/libressl-3.4.1/tests/tlstest.sh: line 13: 27751 Abort trap: 6           $tlstest_bin $srcdir/ca.pem $srcdir/server.pem $srcdir/server.pem


90% tests passed, 6 tests failed out of 58

Total Test time (real) =   3.21 sec

The following tests FAILED:
          3 - arc4randomforktest (Failed)
         48 - ssltest (Failed)
         49 - testdsa (Failed)
         50 - testenc (Failed)
         51 - testrsa (Failed)
         54 - tlstest (Failed)
Errors while running CTest
make: *** [Makefile:103: test] Error 8
note: keeping build directory '/private/tmp/nix-build-libressl-3.4.0.drv-0'
builder for '/nix/store/4pwkk86kdq9iq2lsvy3q9py3q5hh47gm-libressl-3.4.0.drv' failed with exit code 2
error: build of '/nix/store/4pwkk86kdq9iq2lsvy3q9py3q5hh47gm-libressl-3.4.0.drv' failed
```
The directory for the derivation contains 3.4.0 because I just did an `overrideAttrs` in the latest (as of this morning) nixpkgs.
