From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4: Can't mount SD card during boot [new model]
Date: Mon, 27 Sep 2021 21:18:11 +0000
Message-ID: <135828.c928289584@nixpkgs.nixlore.dev>
In-Reply-To: <135828@nixpkgs.nixlore.dev>
References: <135828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135828#issuecomment-928289584
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like U-Boot may know already about the DMA range changes... (duh... U-Boot works...)

https://lore.kernel.org/u-boot/20210112125531.26547-1-nsaenzjulienne@suse.de/

It seems you might be able to "just" always set the dma range properties to the values as currently used by U-Boot for `&emmc2` in `ft_board_setup`?
