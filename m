From: "sucrecacao" <sucrecacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Makefile can't find library Imlib2
Date: Sun, 09 Aug 2020 03:12:03 +0000
Message-ID: <94984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94984
X-GitHub-Login: sucrecacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
After installing `imlib2` though nix-env, the `c` program using imlib doesn't compile because the librairy is missing

**To Reproduce**
Steps to reproduce the behavior:
1. Use a c file using the imlib2 librairy, in my case suckless' `slock` with the  "blur pixel screen" patch
2. install imlib2:
`nix-env -i imlib2`
3. compile and get:
```
slock.c:21:10: fatal error: Imlib2.h: No such file or directory
 #include <Imlib2.h>
```
**Expected behavior**
the program compile

**Additional context**
run `locate Imlib2`:
```
/nix/store/b8sf50n71dp15h7mymd309414mw63ins-imlib2-1.6.1/lib/libImlib2.la
/nix/store/b8sf50n71dp15h7mymd309414mw63ins-imlib2-1.6.1/lib/libImlib2.so
/nix/store/b8sf50n71dp15h7mymd309414mw63ins-imlib2-1.6.1/lib/libImlib2.so.1
/nix/store/b8sf50n71dp15h7mymd309414mw63ins-imlib2-1.6.1/lib/libImlib2.so.1.6.1
/nix/store/kp4niwja5159js9c0hgmk308j8qfjscw-imlib2-1.6.1-dev/include/Imlib2.h
/usr/lib/x86_64-linux-gnu/libImlib2.so.1
/usr/lib/x86_64-linux-gnu/libImlib2.so.1.5.1
```
runing `cat config.mk`:
```# slock version
VERSION = 1.4

# Customize below to fit your system

# paths
PREFIX = /usr/local
MANPREFIX = ${PREFIX}/share/man

X11INC = /usr/X11R6/include
X11LIB = /usr/X11R6/lib

# includes and libs
INCS = -I. -I/usr/include -I${X11INC} -I/usr/lib/x86_64-linux-gnu
LIBS = -L/usr/lib -lc -lcrypt -L${X11LIB} -lX11 -lXext -lXrandr -lImlib2

# flags
CPPFLAGS = -DVERSION=\"${VERSION}\" -D_DEFAULT_SOURCE -DHAVE_SHADOW_H
CFLAGS = -std=c99 -pedantic -Wall -Ofast ${INCS} ${CPPFLAGS}
LDFLAGS = -s ${LIBS}
COMPATSRC = explicit_bzero.c

# On OpenBSD and Darwin remove -lcrypt from LIBS
#LIBS = -L/usr/lib -lc -L${X11LIB} -lX11 -lXext -lXrandr
# On *BSD remove -DHAVE_SHADOW_H from CPPFLAGS
# On NetBSD add -D_NETBSD_SOURCE to CPPFLAGS
#CPPFLAGS = -DVERSION=\"${VERSION}\" -D_BSD_SOURCE -D_NETBSD_SOURCE
# On OpenBSD set COMPATSRC to empty
#COMPATSRC =

# compiler and linker
CC = cc
```
**Notify maintainers**
Spencer Whitt <sw@swhitt.me>
@spwhitt

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
-> take too long to funish

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/94984
