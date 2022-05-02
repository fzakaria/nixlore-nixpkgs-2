From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos.tests.boot.biosUsb.x86_64-linux fails on hydra: "cpage out of range (5)"
Date: Mon, 02 May 2022 21:18:52 +0000
Message-ID: <170803.c1115379747@nixpkgs.nixlore.dev>
In-Reply-To: <170803@nixpkgs.nixlore.dev>
References: <170803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170803#issuecomment-1115379747
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for looking into this! I found this bug report https://mail.coreboot.org/hyperkitty/list/seabios@seabios.org/thread/OUTHT5ISSQJGXPNTUPY3O5E5EPZJCHM3

Great find! Indeed with that ISO it seems easier to reproduce (while loading the kernel - if you pass '-nographics' you can hit 'enter' and select '2' to load from the console) - perhaps it's just bigger? I also found it sometimes just hangs instead of hitting the cpage error, which might be what causes #15690.

Adding some additional [diagnostics](https://lore.kernel.org/all/20220430082556.271627-1-arnout@bzzt.net) shows:

```
reading 20480 bytes from offset 1652 at page 0
```

Indeed that's an invalid USB packet: you can fit 20480 bytes in there, but only if you start at offset 0, since there's only 4 pages and each page is 4096 bytes.

Adding a bunch of logging to qemu, seeing the following pattern:

```
 44%requested 31 at offset 785
requested 20480 at offset 0
requested 20480 at offset 0
requested 20480 at offset 0
requested 3584 at offset 0
requested 13 at offset 772
requested 31 at offset 785
requested 512 at offset 0
requested 13 at offset 772
 44%requested 31 at offset 785
requested 20480 at offset 0
requested 20480 at offset 0
requested 20480 at offset 0
requested 3584 at offset 0
requested 13 at offset 772
requested 31 at offset 785
requested 512 at offset 0
requested 13 at offset 772
 44%requested 31 at offset 785
requested 20480 at offset 816
```

It seems that qemu(?) 'writes back' the new offset (785+31=816), and somehow that value can 'leak' into the qTD structure for the next request for transferring 20480 bytes (which should start at offset 0, not 816).

I can confirm I can reproduce the problem with seabios b3fa8577 and so far not with 1.13.0, though tbh nothing jumps out of me looking at the commits in there...
