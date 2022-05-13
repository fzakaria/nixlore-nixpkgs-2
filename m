From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: failure: nixos.tests.boot.biosUsb: keeps booting after USB transfer failure
Date: Fri, 13 May 2022 20:59:35 +0000
Message-ID: <172922.c1126506216@nixpkgs.nixlore.dev>
In-Reply-To: <172922@nixpkgs.nixlore.dev>
References: <172922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172922#issuecomment-1126506216
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, this is a result of the earlier error:

```
machine # Loading /boot/initrd...cpage out of range (5)
machine # processing error - resetting ehci HC
machine # CHS: Error 0c00 reading sector 86723 (43/0/36)
machine # EDD: Error 0c00 reading sector 86723
machine # CHS: Error 0c00 reading sector 96330 (47/25/4)
machine # EDD: Error 0c00 reading sector 96330
machine # ok
```

which suggests this is a duplicate of #170803 . Indeed this build was on e680b5 which does not qet have the fix from 218a48c8491968735af9bb2cd87475206a6310e1, so that checks out.

I'm surprised it tries to boot even though the USB transfer failed, though - is that impossible to detect?
