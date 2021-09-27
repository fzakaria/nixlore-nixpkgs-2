From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4: Can't mount SD card during boot [new model]
Date: Mon, 27 Sep 2021 20:29:54 +0000
Message-ID: <135828.c928248736@nixpkgs.nixlore.dev>
In-Reply-To: <135828@nixpkgs.nixlore.dev>
References: <135828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135828#issuecomment-928248736
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:eyes: https://source.denx.de/u-boot/u-boot/-/blob/v2021.07/include/fdt_support.h#L176-181

From that doc-comment, looks like that's the ticket.

Edit:

 - https://source.denx.de/u-boot/u-boot/-/blob/v2021.07/cmd/fdt.c#L627-639

Yep, the command `fdt boardsetup` does it; but it's not clear whether this would be called intrinsically by the generic distro boot... At first glance it looks negative.
