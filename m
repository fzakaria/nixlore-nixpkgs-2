From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4: Can't mount SD card during boot [new model]
Date: Mon, 13 Sep 2021 20:45:38 +0000
Message-ID: <135828.c918561993@nixpkgs.nixlore.dev>
In-Reply-To: <135828@nixpkgs.nixlore.dev>
References: <135828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135828#issuecomment-918561993
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It might be more viable to forward the entire DT, and then apply overlays as real overlays at boot time

*If only it was this simple*. We need to support *one boot flow*, or get much much more resources if we need to start supporting more boot flows.

The boot flow that was decided upon by predecessor decision makers, and is the preferred boot flow by mainline U-Boot is the [Generic Distro Configuration Concept](https://source.denx.de/u-boot/u-boot/-/blob/v2021.07/doc/README.distro). This is what boots *all mainline-supported boards* through our universal images. Whether it is the SD card, or transitively the UEFI iso.

Now, this was actually tangential to the problem, but it sets the scene for what comes here: we need to load the *kernel provided* device tree binaries. While mainline states that it's not necessary, the reality is that it is necessary to load the device tree binaries from the same revision the kernel was built from. Mainline fixes *too many things* in their opinion about the device trees.
