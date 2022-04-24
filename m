From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libstdcxx5, gcc throws a segmentation fault on compilation.
Date: Sun, 24 Apr 2022 16:58:39 +0000
Message-ID: <170055.c1107878624@nixpkgs.nixlore.dev>
In-Reply-To: <170055@nixpkgs.nixlore.dev>
References: <170055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170055#issuecomment-1107878624
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That looks like a `gcc-11.2.0` bug in preprocessor (possibly related to `-Wtraditional` handling):
```
$ echo '#include <strings.h>' | LANG=C gcc -E -Wtraditional -fsyntax-only - >/dev/null

In file included from /nix/store/l1cds4dpaad47f1n6jwzva2sn1dzdn6a-glibc-2.34-115-dev/include/features.h:488,
                 from /nix/store/l1cds4dpaad47f1n6jwzva2sn1dzdn6a-glibc-2.34-115-dev/include/strings.h:21,
                 from <stdin>:1:
/nix/store/l1cds4dpaad47f1n6jwzva2sn1dzdn6a-glibc-2.34-115-dev/include/sys/cdefs.h:1: internal compiler error: Segmentation fault
    1 | /* Copyright (C) 1992-2021 Free Software Foundation, Inc.
      |
```
I'll try to extract something self-contained and check if newer `gcc` versions are affected.
