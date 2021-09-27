From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4: Can't mount SD card during boot [new model]
Date: Mon, 27 Sep 2021 19:28:39 +0000
Message-ID: <135828.c928203813@nixpkgs.nixlore.dev>
In-Reply-To: <135828@nixpkgs.nixlore.dev>
References: <135828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135828#issuecomment-928203813
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@K900 I really don't want to imply you're doing something you don't need to. But I'm curious as to why you're comparing the DTs that way.

Given your workaround works, I'm 99.9% sure you found the actual problem. I guess the only other relevant thing here is that there could be other FDT nodes that the firmware modifies when handling the dtb file?

Anything else I'm missing?

I want to stress out that **I want to hear your thoughts about that**.

As for myself, I think the solution will be to make U-Boot aware that on the bcm2711 Raspberry Pi family of boards it needs to transmit the innate `dma-range` property for the `&emmc2bus` node to any new FDT. And sadly **any softwarey/firmwarey bit that loads a new FDT will need to somehow know about that vendor-specific quirk**.

Alternatively, the kernels could be made aware of that deficiency with a kind of quirk, but that won't help with non-Linux OS.

The *actual* solution would be to never load a full replacement for the innate FDT, but that's not how mainline Linux is designed.
