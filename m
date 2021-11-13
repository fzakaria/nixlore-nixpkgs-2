From: "jordilin" <jordilin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree: cleanup, take maintainership
Date: Sat, 13 Nov 2021 17:34:21 +0000
Message-ID: <145647.c968105417@nixpkgs.nixlore.dev>
In-Reply-To: <145647@nixpkgs.nixlore.dev>
References: <145647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145647#issuecomment-968105417
X-GitHub-Login: jordilin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Potentially related to this pull request - I did a clean reinstall of nix on macos BigSur this morning and `tree` fails to build with error `omit-frame-pointer: No such file or directory`.  Log output:
```
build flags: SHELL=/nix/store/vm564n0g8k6pkiwqb31x1dw1y02h2mak-bash-5.1-p8/bin/bash prefix=/nix/store/c4ihz7ym3w1xwv9dcmwx3pzfilybv9rr-tree-1.8.0 MANDIR=/nix/store/c4ihz7ym3w1xwv9dcmwx3pzfilybv9rr-tree-1.8.0/share/man/man1 CC=\$CC CFLAGS=\"-O2 -Wall -fomit-frame-pointer\" LDFLAGS= EXTRA_OBJS=strverscmp.o
make: omit-frame-pointer": No such file or directory
make: *** No rule to make target 'omit-frame-pointer"'.  Stop.
error: builder for '/nix/store/f015n28wp4c170n3k0a8v5m93rd57n98-tree-1.8.0.drv' failed with exit code 2;
       last 10 log lines:
       > unpacking source archive /nix/store/yksivrsn7ya9ccfq80zxvl7dy76y7liq-tree-1.8.0.tgz
       > source root is tree-1.8.0
       > setting SOURCE_DATE_EPOCH to timestamp 1542381138 of file tree-1.8.0/CHANGES
       > patching sources
       > configuring
       > no configure script, doing nothing
       > building
       > build flags: SHELL=/nix/store/vm564n0g8k6pkiwqb31x1dw1y02h2mak-bash-5.1-p8/bin/bash prefix=/nix/store/c4ihz7ym3w1xwv9dcmwx3pzfilybv9rr-tree-1.8.0 MANDIR=/nix/store/c4ihz7ym3w1xwv9dcmwx3pzfilybv9rr-tree-1.8.0/share/man/man1 CC=\$CC CFLAGS=\"-O2 -Wall -fomit-frame-pointer\" LDFLAGS= EXTRA_OBJS=strverscmp.o
```
Hydra seems to be failing too with this same log at URL https://hydra.nixos.org/build/158103447/nixlog/1
