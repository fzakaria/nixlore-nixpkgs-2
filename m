From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: Fortran: disable stackprotector hardening on darwin aarch64
Date: Wed, 13 Apr 2022 11:17:04 +0000
Message-ID: <151983.c1097928579@nixpkgs.nixlore.dev>
In-Reply-To: <151983@nixpkgs.nixlore.dev>
References: <151983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151983#issuecomment-1097928579
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's not good, I think:
```
error: builder for '/nix/store/914fhpz4gpfnf7b248lyh6xampaj9ac9-apfel-3.0.6.drv' failed with exit code 2;
       last 10 log lines:
       > f951: Warning: '-Werror=' argument '-Werror=format-security' is not valid for Fortran
       > /private/tmp/nix-build-apfel-3.0.6.drv-0/ccsnYzSU.s:80:15: error: index must be an integer in range [-256, 255].
       >         ldr     x4, [x4, ___stack_chk_guard];momd
       >                          ^
       > /private/tmp/nix-build-apfel-3.0.6.drv-0/ccsnYzSU.s:596:15: error: index must be an integer in range [-256, 255].
       >         ldr     x0, [x0, ___stack_chk_guard];momd
       >                          ^
       > make[1]: *** [Makefile:1255: FTDY/src/ComputeHardCrossSectionsDY.lo] Error 1
       > make[1]: Leaving directory '/private/tmp/nix-build-apfel-3.0.6.drv-0/source/src'
       > make: *** [Makefile:500: all-recursive] Error 1
       For full logs, run 'nix log /nix/store/914fhpz4gpfnf7b248lyh6xampaj9ac9-apfel-3.0.6.drv'.
```
It affects `apfel`, `python3Packages.primer3` and `python3Packages.word2vec` according to your log. I don't know if they're all Fortran-related, but the `f951` warning above suggests `apfel` is.
