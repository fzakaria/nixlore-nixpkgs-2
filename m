From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4: Can't mount SD card during boot [new model]
Date: Mon, 13 Sep 2021 20:48:20 +0000
Message-ID: <135828.c918563767@nixpkgs.nixlore.dev>
In-Reply-To: <135828@nixpkgs.nixlore.dev>
References: <135828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135828#issuecomment-918563767
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > It might be more viable to forward the entire DT, and then apply overlays as real overlays at boot time
> 
> _If only it was this simple_. We need to support _one boot flow_, or get much much more resources if we need to start supporting more boot flows.
> 
> The boot flow that was decided upon by predecessor decision makers, and is the preferred boot flow by mainline U-Boot is the [Generic Distro Configuration Concept](https://source.denx.de/u-boot/u-boot/-/blob/v2021.07/doc/README.distro). This is what boots _all mainline-supported boards_ through our universal images. Whether it is the SD card, or transitively the UEFI iso.
> 
> Now, this was actually tangential to the problem, but it sets the scene for what comes here: we need to load the _kernel provided_ device tree binaries. While mainline states that it's not necessary, the reality is that it is necessary to load the device tree binaries from the same revision the kernel was built from. Mainline fixes _too many things_ in their opinion about the device trees.

Yeah, I can see how this can be a problem. The other option is an uboot level hack that only applies to Pi4 models, I guess... And even then the hack will have to stay in sync with mainline if the aliases ever change... Jesus fuck, Broadcom.
