From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-rpi: 4.19.118 -> 5.4.61
Date: Mon, 14 Sep 2020 01:55:32 +0000
Message-ID: <97732.c691768022@nixpkgs.nixlore.dev>
In-Reply-To: <97732@nixpkgs.nixlore.dev>
References: <97732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97732#issuecomment-691768022
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So it looks like that with U-Boot, the issue is that the running 5.4 kernel can't talk to the mailbox.

 * https://logs.nix.samueldr.com/nixos-aarch64/2020-09-13#1600041147-1600041589;
 * https://logs.nix.samueldr.com/nixos-aarch64/2020-09-14#1600041607-1600042148;

Which, in turn, is needed for the SD card to be enabled, since it needs to be [powered-on through a GPIO expander](https://logs.nix.samueldr.com/nixos-aarch64/2020-09-13#3978038;).

So for the current time being, it looks like we're between a rock and a hard place.

 * Merge u-boot support with 4.19, but can't support 5.4 (the new vendor branch)
 * Merge 5.4 and we can't support u-boot for the time being

* * *

Update 1: it has been tracked to `cma=` parameter, making the kernel reserve over the 1GiB limit
```
[22:37:29] <clever> the VPU can only ever read the lower 1gig of ram
[22:37:40] <clever> so any DMA between arm and vpu, must use the lower 1gig of ram

[    0.000000] Reserved memory: bypass linux,cma node, using cmdline CMA params instead
[    0.000000] OF: reserved mem: node linux,cma compatible matching fail
[    0.000000] cma: Reserved 32 MiB at 0x000000007e000000
```
The `cma=` parameter comes from the universal image, not 100% positive what should be done about that. Another way to work around the issue (but not a solution) is to set `total_mem=1024`.

* * *

Update 2:

We have the solution:

 * https://github.com/torvalds/linux/blob/856deb866d16e29bd65952e0289066f6078af773/kernel/dma/contiguous.c#L35-L44
 * https://github.com/raspberrypi/linux/blob/fe2c7bf4cad4641dfb6f12712755515ab15815ca/kernel/dma/contiguous.c#L35-L44

We're not users, so we should not put cma= on the CLI. The distro maintainers (us!!) should instead configure the kernel accordingly.
