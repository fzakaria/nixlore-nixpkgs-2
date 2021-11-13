From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree: cleanup, take maintainership
Date: Sat, 13 Nov 2021 04:44:56 +0000
Message-ID: <145647.c967780329@nixpkgs.nixlore.dev>
In-Reply-To: <145647@nixpkgs.nixlore.dev>
References: <145647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145647#issuecomment-967780329
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tree has a failure to build locally:

```
this derivation will be built:
  /nix/store/c27fyvh22d9midb5mnhfm6nmb3crlci6-tree-1.8.0.drv
building '/nix/store/c27fyvh22d9midb5mnhfm6nmb3crlci6-tree-1.8.0.drv'...
unpacking sources
unpacking source archive /nix/store/yksivrsn7ya9ccfq80zxvl7dy76y7liq-tree-1.8.0.tgz
source root is tree-1.8.0
setting SOURCE_DATE_EPOCH to timestamp 1542381138 of file tree-1.8.0/CHANGES
patching sources
configuring
no configure script, doing nothing
building
build flags: SHELL=/nix/store/phqa311klldrcbwid1i22dwnpfc9dnma-bash-5.1-p8/bin/bash prefix=/nix/store/lcbszzq9a20i74xddzdblz8rawnnlmz1-tree-1.8.0 MANDIR=/nix/store/lcbszzq9a20i74xddzdblz8rawnnlmz1-tree-1.8.0/share/man/man1 CC=\$CC
C -ggdb -pedantic -Wall -DLINUX -D_LARGEFILE64_SOURCE -D_FILE_OFFSET_BITS=64 -c -o tree.o tree.c
/nix/store/phqa311klldrcbwid1i22dwnpfc9dnma-bash-5.1-p8/bin/bash: line 1: C: command not found
make: *** [Makefile:104: tree.o] Error 127
error: builder for '/nix/store/c27fyvh22d9midb5mnhfm6nmb3crlci6-tree-1.8.0.drv' failed with exit code 2;
       last 10 log lines:
       > source root is tree-1.8.0
       > setting SOURCE_DATE_EPOCH to timestamp 1542381138 of file tree-1.8.0/CHANGES
       > patching sources
       > configuring
       > no configure script, doing nothing
       > building
       > build flags: SHELL=/nix/store/phqa311klldrcbwid1i22dwnpfc9dnma-bash-5.1-p8/bin/bash prefix=/nix/store/lcbszzq9a20i74xddzdblz8rawnnlmz1-tree-1.8.0 MANDIR=/nix/store/lcbszzq9a20i74xddzdblz8rawnnlmz1-tree-1.8.0/share/man/man1 CC=\$CC
       > C -ggdb -pedantic -Wall -DLINUX -D_LARGEFILE64_SOURCE -D_FILE_OFFSET_BITS=64 -c -o tree.o tree.c
       > /nix/store/phqa311klldrcbwid1i22dwnpfc9dnma-bash-5.1-p8/bin/bash: line 1: C: command not found
       > make: *** [Makefile:104: tree.o] Error 127
       For full logs, run 'nix log /nix/store/c27fyvh22d9midb5mnhfm6nmb3crlci6-tree-1.8.0.drv'.
```

Reading the changes, will attempt a fix.
