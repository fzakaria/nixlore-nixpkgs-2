From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] pkgsMusl.systemd: fix build for 250.4
Date: Fri, 25 Mar 2022 13:19:34 +0000
Message-ID: <165755.c1079020893@nixpkgs.nixlore.dev>
In-Reply-To: <165755@nixpkgs.nixlore.dev>
References: <165755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165755#issuecomment-1079020893
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyssais it seems `cryptsetup` fails to build in its tests (when running `nix-build -A pkgsMusl.systemd`)

```
FAILED backtrace:
276 ./compat-test
FAIL: compat-test
[…]
=======================
1 of 6 tests failed
(23 tests were not run)
=======================
make[3]: *** [Makefile:802: check-TESTS] Error 1
make[3]: Leaving directory '/build/cryptsetup-2.4.3/tests'
make[2]: *** [Makefile:928: check-am] Error 2
make[2]: Leaving directory '/build/cryptsetup-2.4.3/tests'
make[1]: *** [Makefile:930: check] Error 2
make[1]: Leaving directory '/build/cryptsetup-2.4.3/tests'
make: *** [Makefile:2604: check-recursive] Error 1
error: builder for '/nix/store/a7ycpsqi9c9lgflhf6rc3yib5drqa74c-cryptsetup-2.4.3.drv' failed with exit code 2;
       last 10 log lines:
       > 1 of 6 tests failed
       > (23 tests were not run)
       > =======================
       > make[3]: *** [Makefile:802: check-TESTS] Error 1
       > make[3]: Leaving directory '/build/cryptsetup-2.4.3/tests'
       > make[2]: *** [Makefile:928: check-am] Error 2
       > make[2]: Leaving directory '/build/cryptsetup-2.4.3/tests'
       > make[1]: *** [Makefile:930: check] Error 2
       > make[1]: Leaving directory '/build/cryptsetup-2.4.3/tests'
       > make: *** [Makefile:2604: check-recursive] Error 1
       For full logs, run 'nix log /nix/store/a7ycpsqi9c9lgflhf6rc3yib5drqa74c-cryptsetup-2.4.3.drv'.
error: 1 dependencies of derivation '/nix/store/n0spz83536vqb036d2x2fn7pmmkwc0qz-systemd-250.4.drv' failed to build
```
