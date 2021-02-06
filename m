From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.hfs: remove from Libsystem and mark broken
Date: Sat, 06 Feb 2021 01:22:19 +0000
Message-ID: <111468.r584803195@nixpkgs.nixlore.dev>
In-Reply-To: <111468@nixpkgs.nixlore.dev>
References: <111468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111468#pullrequestreview-584803195
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This breaks stdenv:
```
localauth_k5login.c:41:10: fatal error: 'hfs/hfs_mount.h' file not found
#include <hfs/hfs_mount.h>
         ^~~~~~~~~~~~~~~~~
1 error generated.
make[2]: *** [Makefile:918: localauth_k5login.so] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: Leaving directory '/private/tmp/nix-build-libkrb5-1.18.drv-0/krb5-1.18/src/lib/krb5/os'
make[1]: *** [Makefile:1154: all-recurse] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-libkrb5-1.18.drv-0/krb5-1.18/src/lib/krb5'
make: *** [Makefile:1004: all-recurse] Error 1
builder for '/nix/store/qqhkxy6c8n3a67cfqbivmx89p5pgh0hg-libkrb5-1.18.drv' failed with exit code 2
```
