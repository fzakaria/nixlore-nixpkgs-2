From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mtools: 4.0.24 -> 4.0.25
Date: Fri, 06 Nov 2020 18:10:32 +0000
Message-ID: <102606.c723224024@nixpkgs.nixlore.dev>
In-Reply-To: <102606@nixpkgs.nixlore.dev>
References: <102606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102606#issuecomment-723224024
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 102606` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- multibootusb
- wimlib

  2 packages failed to build:

- fwup
- mtools
```
54 warnings generated.
clang  -DHAVE_CONFIG_H -DSYSCONFDIR=\"/nix/store/ywmrlj2kj94w18qmc2801cgdmxqm1p02-mtools-4.0.25/etc\" -DCPU_x86_64 -DVENDOR_apple -DOS_darwin19_6_0 -DOS_darwin19 -DOS_darwin -g -O2 -Wall -fno-strict-aliasing -I.  -I.  -c config.c
config.c:182:8: error: unknown type name 'locale_t'
static locale_t C=NULL;
       ^
config.c:186:6: warning: implicit declaration of function 'newlocale' is invalid in C99 [-Wimplicit-function-declaration]
        C = newlocale(LC_CTYPE_MASK, "C", NULL);
            ^
config.c:186:16: error: use of undeclared identifier 'LC_CTYPE_MASK'
        C = newlocale(LC_CTYPE_MASK, "C", NULL);
                      ^
config.c:193:15: warning: implicit declaration of function 'toupper_l' is invalid in C99 [-Wimplicit-function-declaration]
    int ret = toupper_l(drive, C);
              ^
config.c:205:12: warning: implicit declaration of function 'strncasecmp_l' is invalid in C99 [-Wimplicit-function-declaration]
    return strncasecmp_l(a, b, len, C);
           ^
3 warnings and 2 errors generated.
make: *** [Makefile:156: config.o] Error 1
```
