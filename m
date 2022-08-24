From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patchelf: 0.14.5 -> 0.15.0
Date: Wed, 24 Aug 2022 06:59:27 +0000
Message-ID: <183715.c1225281437@nixpkgs.nixlore.dev>
In-Reply-To: <183715@nixpkgs.nixlore.dev>
References: <183715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183715#issuecomment-1225281437
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this update [broke](https://hydra.armv7l.xyz/build/1294/nixlog/233) `cryptsetup` on `armv7l-linux`.
```
building '/nix/store/3md0i19y9xq67fmk9a7pi7h89mbkzphq-cryptsetup-2.4.3.drv'...
error: builder for '/nix/store/3md0i19y9xq67fmk9a7pi7h89mbkzphq-cryptsetup-2.4.3.drv' failed with exit code 2;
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
       For full logs, run 'nix log /nix/store/3md0i19y9xq67fmk9a7pi7h89mbkzphq-cryptsetup-2.4.3.drv'.
c826b18a286e27686495f6035d57167cf99a1109 is the first bad commit
commit c826b18a286e27686495f6035d57167cf99a1109
Author: R. Ryantm <ryantm-bot@ryantm.com>
Date:   Fri Jul 29 15:34:13 2022 +0000

    patchelf: 0.14.5 -> 0.15.0

 pkgs/development/tools/misc/patchelf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)
bisect found first bad commitgit bisect run nix-build . --no-out-link --fallback -A pkgs.cryptsetup   -Q  6,54s user 6,95s system 0% cpu 4:11:36,77 total
```
