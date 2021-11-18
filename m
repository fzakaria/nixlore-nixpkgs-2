From: "rgnns" <rgnns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tree: fails to build on darwin due to omit-frame-pointer missing
Date: Thu, 18 Nov 2021 17:32:09 +0000
Message-ID: <146511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146511
X-GitHub-Login: rgnns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I tried adding `pass` to my user packages and it fails while building `tree` which is one of its dependencies. The error is
```
error: builder for '/nix/store/4xzvhjgxiqiwkmkchm5back8311yvab6-tree-1.8.0.drv' failed with exit code 2;
       last 10 log lines:
       > unpacking source archive /nix/store/yksivrsn7ya9ccfq80zxvl7dy76y7liq-tree-1.8.0.tgz
       > source root is tree-1.8.0
       > setting SOURCE_DATE_EPOCH to timestamp 1542381138 of file tree-1.8.0/CHANGES
       > patching sources
       > configuring
       > no configure script, doing nothing
       > building
       > build flags: SHELL=/nix/store/vm564n0g8k6pkiwqb31x1dw1y02h2mak-bash-5.1-p8/bin/bash prefix=/nix/store/jpriz1qqbbjqxpm13d8g7n7ncnkvazms-tree-1.8.0 MANDIR=/nix/store/jpriz1qqbbjqxpm13d8g7n7ncnkvazms-tree-1.8.0/share/man/man1 CFLAGS=\"-O2 -Wall -fomit-frame-pointer\" LDFLAGS= EXTRA_OBJS=strverscmp.o CC=clang
       > make: omit-frame-pointer": No such file or directory
       > make: *** No rule to make target 'omit-frame-pointer"'.  Stop.
```


### Steps to reproduce
`nix-env -i pass`, `nix-shell -p pass`, or anything using pass. Issue will also show replacing `pass` with `tree`.


## Technical details

```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 21.1.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.4`
 - channels(gl): `""`
 - channels(root): `"nixpkgs-21.11pre330734.5cb226a06c4"`
 - nixpkgs: `/nix/store/r85b90gdvvpfl04rnn2aisr6jggi2pp0-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/146511
