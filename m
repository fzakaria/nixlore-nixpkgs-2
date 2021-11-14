From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tree broken by recent update
Date: Sun, 14 Nov 2021 13:11:52 +0000
Message-ID: <145932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145932
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`tree` is broken:

~~~
$ nix-build --no-out-link -A tree
these derivations will be built:
  /nix/store/z08rzjmg5jz3s91qhsdj5blq0p07v3bb-tree-1.8.0.drv
building '/nix/store/z08rzjmg5jz3s91qhsdj5blq0p07v3bb-tree-1.8.0.drv'...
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
builder for '/nix/store/z08rzjmg5jz3s91qhsdj5blq0p07v3bb-tree-1.8.0.drv' failed with exit code 2
error: build of '/nix/store/z08rzjmg5jz3s91qhsdj5blq0p07v3bb-tree-1.8.0.drv' failed
~~~

According to git-bisect, this is the commit that broke it:

> commit 378659148dbc0a376fa1d59b388fd156c4620f59
> Author: Sandro Jäckel <sandro.jaeckel@gmail.com>
> Date:   Fri Nov 12 17:30:38 2021 +0100
>
>    tree: cleanup, take maintainership
>
>  pkgs/tools/system/tree/default.nix | 54 ++++++++++++++++++--------------------
>  1 file changed, 26 insertions(+), 28 deletions(-)

Ping @SuperSandro2000.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/145932
