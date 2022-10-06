From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libressl: 3.5.3 -> 3.6.0
Date: Thu, 06 Oct 2022 23:38:08 +0000
Message-ID: <194800.r1133743767@nixpkgs.nixlore.dev>
In-Reply-To: <194800@nixpkgs.nixlore.dev>
References: <194800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194800#pullrequestreview-1133743767
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

A package is broken (x86_64-darwin error doesn't seem Darwin only) either mark this as such or fix it:
```
error: builder for '/nix/store/ca3dkn8bfzb97rgpjjmyn4xh7dk091pk-geomyidae-0.51.drv' failed with exit code 2;
       last 10 log lines:
       > building
       > build flags: SHELL=/nix/store/8q570yrfxa7f2yslrqal1jscx79939dy-bash-5.1-p16/bin/bash PREFIX=/nix/store/gd90cyx15yg4q1pqlg855cyjpmjjz1wd-geomyidae-0.51
       > clang -D_DEFAULT_SOURCE -I. -I/usr/include -DENABLE_TLS -O1 -c main.c
       > clang -D_DEFAULT_SOURCE -I. -I/usr/include -DENABLE_TLS -O1 -c ind.c
       > clang -D_DEFAULT_SOURCE -I. -I/usr/include -DENABLE_TLS -O1 -c handlr.c
       > handlr.c:74:21: error: no member named 'st_mtim' in 'struct stat'
       >                                         humantime(&(st.st_mtim.tv_sec)),
       >                                                     ~~ ^
       > 1 error generated.
       > make: *** [Makefile:30: handlr.o] Error 1
       For full logs, run 'nix log /nix/store/ca3dkn8bfzb97rgpjjmyn4xh7dk091pk-geomyidae-0.51.drv'.
error: builder for '/nix/store/i1p3arb2sy7ja0zd2q1k0d9pb8kgadpc-kamid-0.2.drv' failed with exit code 2;
       last 10 log lines:
       > In file included from ctl_parser.c:25:
       > ../kamid/kamid.h:112:14: error: use of undeclared identifier 'LOGIN_NAME_MAX'
       >         char            uname[LOGIN_NAME_MAX];
       >                               ^
       > 1 error generated.
       > make[2]: *** [Makefile:442: ctl_parser.o] Error 1
       > make[2]: Leaving directory '/private/tmp/nix-build-kamid-0.2.drv-0/kamid-0.2/kamictl'
       > make[1]: *** [Makefile:395: all-recursive] Error 1
       > make[1]: Leaving directory '/private/tmp/nix-build-kamid-0.2.drv-0/kamid-0.2'
       > make: *** [Makefile:336: all] Error 2
       For full logs, run 'nix log /nix/store/i1p3arb2sy7ja0zd2q1k0d9pb8kgadpc-kamid-0.2.drv'.
```

geomyidae and kamid seem broken before the PR so not related.
