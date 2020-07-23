From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.CryptOpenPGP: init at 1.12
Date: Thu, 23 Jul 2020 09:52:20 +0000
Message-ID: <93599.c662918071@nixpkgs.nixlore.dev>
In-Reply-To: <93599@nixpkgs.nixlore.dev>
References: <93599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93599#issuecomment-662918071
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @stigtsp ping on `darwin` failure.

Unable to reproduce locally on darwin, need to look at the tests. Could be some impurity perhaps.

https://logs.nix.ci/?key=nixos/nixpkgs.93599&attempt_id=f9be3dab-1b4c-4ef9-82af-1487dce275ba
```
t/13-keygen.t .... 15/29
#   Failed test 'public key_id matches secret key_id'
#   at t/13-keygen.t line 29.
Non-UTF8 data omitted from the log.
Non-UTF8 data omitted from the log.
#   Failed test 'serialized public key_id matches secret key_id'
#   at t/13-keygen.t line 50.
Non-UTF8 data omitted from the log.
Non-UTF8 data omitted from the log.
# Looks like you failed 2 tests of 29.
t/13-keygen.t .... Dubious, test returned 2 (wstat 512, 0x200)
Failed 2/29 subtests
t/51-gh7.t ....... ok
Test Summary Report
-------------------
t/13-keygen.t  (Wstat: 512 Tests: 29 Failed: 2)
  Failed tests:  19, 28
  Non-zero exit status: 2
Files=15, Tests=340, 17 wallclock secs ( 0.13 usr  0.07 sys + 13.90 cusr  3.43 csys = 17.53 CPU)
Result: FAIL
Failed 1/15 test programs. 2/340 subtests failed.
make: *** [Makefile:1028: test_dynamic] Error 255
builder for '/nix/store/maviaxag9bf4mj2qx4a8qzim9sljy2ia-perl5.30.3-Crypt-OpenPGP-1.12.drv' failed with exit code 2
```

@GrahamcOfBorg build perlPackages.CryptOpenPGP perldevelPackages.CryptOpenPGP
