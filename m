From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sdcard: make firmware partition offset configurable
Date: Fri, 25 Jun 2021 18:23:52 +0000
Message-ID: <128082.c868752242@nixpkgs.nixlore.dev>
In-Reply-To: <128082@nixpkgs.nixlore.dev>
References: <128082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128082#issuecomment-868752242
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The designed way to handle this is to delete the `FIRMWARE` partition, if you're installing the firmware (U-Boot) imperatively after the fact.

It's only needed for the Raspberry Pi. If the filesystem label allowed it, it would have been named "Firmware for the Raspberry Pi family of hardware only"

Though really the plan is to stop relying on smushing the firmware hapazardly into a block device. Work is underway for that. Given that it is done in my off time, it's not progressing much, but that is what [Tow-Boot](http://tow-boot.org/) really is about.

* * *

With that said, we could add *yet another* feature to the bespoke image builder. It might benefit those who build images with U-Boot already installed into the image...

Though really, a better solution for those users would be to also not add the useless `FIRMWARE` partition.
