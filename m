From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_polkit:_0.119_=E2=86=92_0.120?=
Date: Sun, 31 Oct 2021 03:13:39 +0000
Message-ID: <143834.c955629219@nixpkgs.nixlore.dev>
In-Reply-To: <143834@nixpkgs.nixlore.dev>
References: <143834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143834#issuecomment-955629219
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it is failing now for some reason. Weirdly, the error message points to a file that does not contain the include directive the message says.

```
[64/86] Compiling C object test/polkit/polkitidentitytest.p/polkitidentitytest.c.o-agent-1.so.0.0.0.symbols
FAILED: test/polkit/polkitidentitytest.p/polkitidentitytest.c.o 
gcc -Itest/polkit/polkitidentitytest.p -Itest/polkit -I../test/polkit -Isrc -I../src -Isrc/polkit -I/nix/store/150bwrv7p7qhb0vm0zwkw9z980gc58nq-glib-2.70.1-dev/include -I/nix/store/150bwrv7p7qhb0vm0zwkw9z980gc58nq-glib-2.70.1-dev/include/glib-2.0 -I/nix/store/5dckamm3ls6mgyp4p0nd8dvpv499m1a4-glib-2.70.1/lib/glib-2.0/include -fdiagnostics-color=always -pipe -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -std=c99 -DHAVE_CONFIG_H -D_POLKIT_COMPILATION -D_POLKIT_BACKEND_COMPILATION -MD -MQ test/polkit/polkitidentitytest.p/polkitidentitytest.c.o -MF test/polkit/polkitidentitytest.p/polkitidentitytest.c.o.d -o test/polkit/polkitidentitytest.p/polkitidentitytest.c.o -c ../test/polkit/polkitidentitytest.c
../test/polkit/polkitidentitytest.c:22:10: fatal error: config.h: No such file or directory
   22 | #include "config.h"
      |          ^~~~~~~~~~
compilation terminated.
[65/86] Compiling C object test/polkit/polkitunixnetgrouptest.p/polkitunixnetgrouptest.c.o
FAILED: test/polkit/polkitunixnetgrouptest.p/polkitunixnetgrouptest.c.o 
gcc -Itest/polkit/polkitunixnetgrouptest.p -Itest/polkit -I../test/polkit -Isrc -I../src -Isrc/polkit -I/nix/store/150bwrv7p7qhb0vm0zwkw9z980gc58nq-glib-2.70.1-dev/include -I/nix/store/150bwrv7p7qhb0vm0zwkw9z980gc58nq-glib-2.70.1-dev/include/glib-2.0 -I/nix/store/5dckamm3ls6mgyp4p0nd8dvpv499m1a4-glib-2.70.1/lib/glib-2.0/include -fdiagnostics-color=always -pipe -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -std=c99 -DHAVE_CONFIG_H -D_POLKIT_COMPILATION -D_POLKIT_BACKEND_COMPILATION -MD -MQ test/polkit/polkitunixnetgrouptest.p/polkitunixnetgrouptest.c.o -MF test/polkit/polkitunixnetgrouptest.p/polkitunixnetgrouptest.c.o.d -o test/polkit/polkitunixnetgrouptest.p/polkitunixnetgrouptest.c.o -c ../test/polkit/polkitunixnetgrouptest.c
../test/polkit/polkitunixnetgrouptest.c:22:10: fatal error: config.h: No such file or directory
   22 | #include "config.h"
      |          ^~~~~~~~~~
compilation terminated.
```
