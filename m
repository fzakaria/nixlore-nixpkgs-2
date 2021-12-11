From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aflplusplus: qemu: move to python3
Date: Sat, 11 Dec 2021 13:28:47 +0000
Message-ID: <150242.c991644440@nixpkgs.nixlore.dev>
In-Reply-To: <150242@nixpkgs.nixlore.dev>
References: <150242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150242#issuecomment-991644440
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build fails for me, also for different reasons:
```
$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/joerg/.cache/nixpkgs-review/pr-150242/build.nix
error: builder for '/nix/store/9z5l87cv1j5hqw6rglz69pb8ajlsif56-aflplusplus-2.65c.drv' failed with exit code 1;
       last 10 log lines:
       > test/unittests/unit_maybe_alloc.c:5:10: fatal error: cmocka.h: No such file or directory
       >     5 | #include <cmocka.h>
       >       |          ^~~~~~~~~~
       > compilation terminated.
       > make: *** [GNUmakefile:374: test/unittests/unit_maybe_alloc.o] Error 1
       > make: Leaving directory '/build/source'
       > ./test.sh: line 1089: 1: not found
       > [*] all test cases completed.
       > [-] not all test cases were executed
       > [!] failure in tests :-(
       For full logs, run 'nix log /nix/store/9z5l87cv1j5hqw6rglz69pb8ajlsif56-aflplusplus-2.65c.drv'.
```
