From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `tree` fails to build on unstable
Date: Mon, 15 Nov 2021 15:46:34 +0000
Message-ID: <146158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146158
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
unpacking channels...
building the system configuration...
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
error: 1 dependencies of derivation '/nix/store/8j9bfgsi95irl6li23mcfsnkyy4l5mhh-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/hkhz6984gwnni578bv8b6p6nw6wr0p1b-nixos-system-pavel-nix-21.11.20211113.2fa8626.drv' failed to build
```
```
❯ nix log /nix/store/c27fyvh22d9midb5mnhfm6nmb3crlci6-tree-1.8.0.drv
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/yksivrsn7ya9ccfq80zxvl7dy76y7liq-tree-1.8.0.tgz
source root is tree-1.8.0
setting SOURCE_DATE_EPOCH to timestamp 1542381138 of file tree-1.8.0/CHANGES
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
build flags: SHELL=/nix/store/phqa311klldrcbwid1i22dwnpfc9dnma-bash-5.1-p8/bin/bash prefix=/nix/store/lcbszzq9a20i74xddzdblz8rawnnlmz1-tree-1.8.0 MANDIR=/nix/store/lcbszzq9a20i74xddzdblz8rawnnlmz1-tree-1.8.0/share/man/man1 CC=\$CC
C -ggdb -pedantic -Wall -DLINUX -D_LARGEFILE64_SOURCE -D_FILE_OFFSET_BITS=64 -c -o tree.o tree.c
/nix/store/phqa311klldrcbwid1i22dwnpfc9dnma-bash-5.1-p8/bin/bash: line 1: C: command not found
make: *** [Makefile:104: tree.o] Error 127
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/146158
