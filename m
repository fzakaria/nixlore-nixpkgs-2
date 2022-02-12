From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgcrypt: 1.9.4 -> 1.10.0
Date: Sat, 12 Feb 2022 14:28:50 +0000
Message-ID: <159504.c1037240580@nixpkgs.nixlore.dev>
In-Reply-To: <159504@nixpkgs.nixlore.dev>
References: <159504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159504#issuecomment-1037240580
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to break the `pkgsMusl` build:
```
libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I.. -I../src -I../src -I/nix/store/956n6q5vqzikp4iybw0ls5p7cy1wxhkh-libgpg-error-1.42-dev/include -g -O0 -fvisibility=hidden -fno-delete-null-pointer-checks -Wall -c ./rndjent.c  -fPIC -DPIC -o .libs/rndjent.o
In file included from ./jitterentropy.h:98,
                 from ./jitterentropy-base.c:32,
                 from ./rndjent.c:88:
./jitterentropy-base-user.h: In function 'jent_get_cachesize':
./jitterentropy-base-user.h:191:8: warning: implicit declaration of function 'open'; did you mean 'popen'? [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
  191 |   fd = open(file, O_RDONLY);
      |        ^~~~
      |        popen
./jitterentropy-base-user.h:191:19: error: 'O_RDONLY' undeclared (first use in this function)
  191 |   fd = open(file, O_RDONLY);
      |                   ^~~~~~~~
./jitterentropy-base-user.h:191:19: note: each undeclared identifier is reported only once for each function it appears in
./jitterentropy-base-user.h:226:14: error: 'LONG_MAX' undeclared (first use in this function)
  226 |   if (val == LONG_MAX)
      |              ^~~~~~~~
./jitterentropy-base-user.h:1:1: note: 'LONG_MAX' is defined in header '<limits.h>'; did you forget to '#include <limits.h>'?
  +++ |+#include <limits.h>
    1 | /*

```
cc @Mic92 you seem to care about this
