From: "luc65r" <luc65r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] Bump gcc to gcc10 and binutils to 2.34
Date: Sat, 26 Dec 2020 10:12:59 +0000
Message-ID: <89793.c751341314@nixpkgs.nixlore.dev>
In-Reply-To: <89793@nixpkgs.nixlore.dev>
References: <89793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89793#issuecomment-751341314
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason systemd services cannot start is `libgcrypt.so.20: cannot enable executable stack as shared object requires: Operation not permitted`
I made a fix (by executing `execstack`), but the commit has disappeared somehow (I don't know how I did that...).
Investigating a bit further, I found out that libgcrypt isn't compiled with `--noexecstack` because the configure script has decided gcc10 doesn't support `--noexecstack`:
```
configure:17628: checking whether assembler supports --noexecstack option
configure:17638: gcc -g -O2 -fvisibility=hidden -fno-delete-null-pointer-checks -Wall
                     -S -o conftest.s conftest.c >/dev/null
configure:17641: $? = 0
configure:17646: gcc -g -O2  -Wa,--noexecstack
                       -c -o conftest.o conftest.s >/dev/null
conftest.s: Assembler messages:
conftest.s: Fatal error: duplicate .debug_line sections
configure:17649: $? = 1
configure:17658: result: no
```
What should I do? Patch the configure script? Use `execstack`?
