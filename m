From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia: Preliminary nVidia/AMD PRIME and dynamic power management support
Date: Thu, 15 Oct 2020 01:00:41 +0000
Message-ID: <100519.rc505104270@nixpkgs.nixlore.dev>
In-Reply-To: <100519.rc504977418@nixpkgs.nixlore.dev>
References: <100519@nixpkgs.nixlore.dev> <100519.rc504977418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100519#discussion_r505104270
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -183,18 +219,22 @@ in
> [...]
>  
> -    services.xserver.drivers = optional primeEnabled {
> -      name = "modesetting";
> +    services.xserver.drivers = let
> +    in optional primeEnabled {
> +      name = igpuDriver;
>        display = offloadCfg.enable;
> +      modules = optional (igpuDriver == "amdgpu") [ pkgs.xorg.xf86videoamdgpu ];

Oh, alright I guess, but that doesn't seem to stop anyone from adding "amdgpu" into `videoDrivers` which would end up breaking it still based off what I've understood, which is probably the way most people would start to avoid to get the display working first.

If I've understood correctly, an assert to make sure `amdgpu` isn't in `videoDrivers` should be added if someone uses `PRIME`.

It's not that Intel users can't choose the intel xf86video driver, but the docs explicitly state that it's for modesetting, so it probably wouldn't work anyway if they chose to use the old driver. Though the Arch wiki states AMD GPU's are supported based off the docs, the link doesn't seem to show any proof of that (unless amdgpu implements modesetting but as it's own driver in which case it would be implied).
