From: "dwagenk" <dwagenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sd-image-aarch64 should respect boot.loader.raspberrypi.* options
Date: Wed, 24 Nov 2021 12:25:37 +0000
Message-ID: <146199.c977829311@nixpkgs.nixlore.dev>
In-Reply-To: <146199@nixpkgs.nixlore.dev>
References: <146199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146199#issuecomment-977829311
X-GitHub-Login: dwagenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @samueldr,

In general I agree with the "FIRMWARE is external" approach, your reasoning - here and in the linked issues - seems absolutely valid.

I started working on some patches populating the FIRMWARE partition as configured through the `boot.loader.raspberrypi.*` options. Similar to what you noted for extlinux.conf. I will not pursue finishing them then.
 > To my knowledge nothing that can be done without U-Boot can't be done with U-Boot.
> Maybe we can figure what it is that is lacking and you need, and work towards fixing that?

I wanted to use the raspberry + raspberry kernel + raspberry prebuilt device-tree-overlays and focus on configuring the rootfs part of the system. Diving into that layer while still not really mastering nix seems a little to ambitious right now. The support and presumably easier getting started was also the reason to choose the raspberry and not one of the more exotic boards.

I guess this is mostly a problem of lacking documentation. Both
> remove those boot.loader.raspberrypi.* options.

> at some point I want to "just" delete the sd-image derivations

seem reasonable if the documentation and/or the tooling (maybe separate from nixpkgs, e.g. the nixos-hardware repo) for building complete system images improves.
