From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tree build fails on macOS
Date: Sun, 14 Nov 2021 17:46:20 +0000
Message-ID: <145976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145976
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that the `CFLAGS` are wrong in the `tree` derivation for macOS. This works:
```
let
  # These settings are found in the Makefile, but there seems to be no
  # way to select one ore the other setting other than editing the file
  # manually, so we have to duplicate the know how here.
  systemFlags = lib.optionalString stdenv.isDarwin ''
    CFLAGS=-O2
    LDFLAGS=
    EXTRA_OBJS=strverscmp.o
  '' + lib.optionalString stdenv.isCygwin ''
    CFLAGS="-O2 -Wall -fomit-frame-pointer -DCYGWIN"
    LDFLAGS=-s
    TREE_DEST=tree.exe
    EXTRA_OBJS=strverscmp.o
  '' + lib.optionalString (stdenv.isFreeBSD || stdenv.isOpenBSD) ''
    CFLAGS="-O2 -Wall -fomit-frame-pointer"
    LDFLAGS=-s
    EXTRA_OBJS=strverscmp.o
  ''; # use linux flags by default
in
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/145976
