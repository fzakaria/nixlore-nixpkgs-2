From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sd-image-aarch64 should respect boot.loader.raspberrypi.* options
Date: Wed, 24 Nov 2021 05:16:06 +0000
Message-ID: <146199.c977540709@nixpkgs.nixlore.dev>
In-Reply-To: <146199@nixpkgs.nixlore.dev>
References: <146199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146199#issuecomment-977540709
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I understand where you're coming from with this issue, but this is a tough problem.

First, strictly technically speaking, the disk image is not "a NixOS configured system". This is why you're seeing this. Note that even the current `extlinux.conf` options are mostly ineffective without special casing:

 * https://github.com/NixOS/nixpkgs/blob/5201be2d3a10da36d7196c13464ee65d84e02582/nixos/modules/installer/sd-card/sd-image-aarch64.nix#L65

This could be *largely* fixed if there were better semantics for image building in NixOS, rather than a few ad-hoc scripts that do the minimum for a specific use case. The actual "bootloader install" mechanisms are not used at all any of the built images (AFAIK).

Second, and this is where it gets a bit harder for me to answer, is that this is not the direction NixOS is going into. The SD images are meant to produce only one *generic mainline Linux* image. The "FIRMWARE" partition is only an inconvenient truth forced on the image by the way the Raspberry Pi startup sequence works; if it was not extremely inconvenient *with the current design*, there would be no firmware partition at all, leaving it as "bring your own firmware". [I wrote recently about planning for a better NixOS on ARM](https://discourse.nixos.org/t/planning-for-a-better-nixos-on-arm/15346).

Adding device-specific management for *any kind of devices* is not desired. It is also planned to move away from the pre-built SD images as they are.

Finally, something I've been tempted to "just do" has been to remove those `boot.loader.raspberrypi.*` options. They are more trouble than they're worth, and break the generations lifecycle. To my knowledge nothing that can be done without U-Boot can't be done with U-Boot.

Maybe we can figure what it is that is lacking and you need, and work towards fixing that?

Side-note, at some point I want to "just" delete the `sd-image` derivations as they are, and provide *better* image building semantics. I think there is some values for pre-built images under some circumstances, and it would be better to provide the required tooling than to continuously hack on the barely adequate ones. These `sd-image` and similar ad-hoc image builders were not really meant to be external interfaces, and it shows.

* * *

See also:

 - https://github.com/NixOS/nixpkgs/pull/67902
 - https://github.com/NixOS/nixpkgs/pull/112677
