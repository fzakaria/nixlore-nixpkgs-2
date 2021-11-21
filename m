From: "mirrexagon" <mirrexagon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] use unmodified (blob-free) U-Boot for the Rock64 board
Date: Sun, 21 Nov 2021 01:27:32 +0000
Message-ID: <145506.c974737592@nixpkgs.nixlore.dev>
In-Reply-To: <145506@nixpkgs.nixlore.dev>
References: <145506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145506#issuecomment-974737592
X-GitHub-Login: mirrexagon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am getting some memtester failures:

```
[nixos@nixos:~]$ sudo memtester 2G
memtester version 4.5.0 (64-bit)
Copyright (C) 2001-2020 Charles Cazabon.
Licensed under the GNU General Public License version 2 (only).

pagesize is 4096
pagesizemask is 0xfffffffffffff000
want 2048MB (2147483648 bytes)
got  2048MB (2147483648 bytes), trying mlock ...locked.
Loop 1:
  Stuck Address       : ok
  Random Value        : ok
  Compare XOR         : ok
  Compare SUB         : ok
  Compare MUL         : ok
  Compare DIV         : ok
  Compare OR          : ok
  Compare AND         : ok
  Sequential Increment: ok
  Solid Bits          : ok
  Block Sequential    : ok
  Checkerboard        : ok
  Bit Spread          : ok
  Bit Flip            : testing 256FAILURE: 0x100000000 != 0x00000000 at offset 0x00564ea8.
FAILURE: 0x00000000 != 0x100000000 at offset 0x02b4c678.
FAILURE: 0x100000000 != 0x00000000 at offset 0x05cd0ea8.
FAILURE: 0x00000000 != 0x100000000 at offset 0x0a3679b8.
FAILURE: 0x100000000 != 0x00000000 at offset 0x1d650728.
FAILURE: 0x00000000 != 0x100000000 at offset 0x2256f678.
FAILURE: 0x100000000 != 0x00000000 at offset 0x225cbfe8.
FAILURE: 0x100000000 != 0x00000000 at offset 0x2262dc68.
FAILURE: 0x00000000 != 0x100000000 at offset 0x239cfdf8.
FAILURE: 0x100000000 != 0x00000000 at offset 0x33c307a8.
FAILURE: 0x00000000 != 0x100000000 at offset 0x39f87778.
FAILURE: 0x00000000 != 0x100000000 at offset 0x3d0647b8.
  Walking Ones        : ok
  Walking Zeroes      : ok
```

I'll let this run for a bit longer, then try with the current master U-Boot to try and rule out my board being bad.
