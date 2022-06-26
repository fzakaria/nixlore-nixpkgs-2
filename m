From: "barryfm" <barryfm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: epson-escpr2 fails to build on nixos-unstable 0d68d7c857f
Date: Sun, 26 Jun 2022 10:26:56 +0000
Message-ID: <178452.c1166485362@nixpkgs.nixlore.dev>
In-Reply-To: <178452@nixpkgs.nixlore.dev>
References: <178452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178452#issuecomment-1166485362
X-GitHub-Login: barryfm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made my own change (locally) and followed:
https://aur.archlinux.org/packages/epson-inkjet-printer-escpr2

Using `nativeBuildInputs` ``rpm` and `cpio`  rather `busybox` to fix any issue with the drivers internal copy of `ltmain.sh` invocation of `mktemp`.

It also updated to [version 1.1.48](https://download3.ebz.epson.net/dsc/f/03/00/13/52/26/977f2b2c13cc185981479fbd225b802c35c92beb/epson-inkjet-printer-escpr2-1.1.48-1lsb3.2.src.rpm) and included another patch [bug_x86_64.patch](https://aur.archlinux.org/cgit/aur.git/tree/bug_x86_64.patch?h=epson-inkjet-printer-escpr2).
