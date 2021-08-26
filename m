From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4: Can't mount SD card during boot [new model]
Date: Thu, 26 Aug 2021 18:24:46 +0000
Message-ID: <135828.c906639981@nixpkgs.nixlore.dev>
In-Reply-To: <135828@nixpkgs.nixlore.dev>
References: <135828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135828#issuecomment-906639981
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`-5` is `EIO 5 Input/output error`.

There's not really much "to be done" here, other than investigating whether this is a general mainline regression, or a hardware-specific issue.

One big difference between RaspiOS and our generic AArch64 Linux image is that the generic AArch64 Linux image uses the *mainline* kernel, from kernel.org, while RaspiOS uses the vendor kernel, from the Raspberry Pi foundation. So if there was a regression, or even if your hardware somehow presents marginal differences, it wouldn't be unexpected to see such failures only on mainline-based builds.

If you can try on a different brand/model SD card it could be helpful, but I don't expect it to matter. Though if you have access to another Raspberry Pi 4B, hopefully from the earlier board revisions with less RAM, it would also be helpful to try.
