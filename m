From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4: Can't mount SD card during boot [new model]
Date: Mon, 27 Sep 2021 19:37:12 +0000
Message-ID: <135828.c928209103@nixpkgs.nixlore.dev>
In-Reply-To: <135828@nixpkgs.nixlore.dev>
References: <135828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135828#issuecomment-928209103
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess the only other relevant thing here is that there could be other FDT nodes that the firmware modifies when handling the dtb file?

Yep, exactly this. There are a few references to the firmware modifying "a lot" or "a bunch" of things in the DT before boot by the Pi Foundation engineers, so I think we should at least be aware of all of them. 

> As for myself, I think the solution will be to make U-Boot aware that on the bcm2711 Raspberry Pi family of boards it needs to transmit the innate dma-range property for the &emmc2bus node to any new FDT. And sadly any softwarey/firmwarey bit that loads a new FDT will need to somehow know about that vendor-specific quirk.

That is the approach I'm hoping to take as well, but before we do that, I really want to make sure nothing else in the DT is affected in a meaningful way. 

> The actual solution would be to never load a full replacement for the innate FDT, but that's not how mainline Linux is designed.

Notably the FDT isn't actually _innate_ here - it's loaded from the firmware partition, patched by the bootloader, then passed back into the kernel. We could potentially abuse this in horrible ways - e.g. have a custom uboot that writes the right DT to the right place and then reboots the board to let the firmware patch it?
