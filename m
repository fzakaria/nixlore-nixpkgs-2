From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia: Preliminary nVidia/AMD PRIME and dynamic power management support
Date: Wed, 14 Oct 2020 23:10:39 +0000
Message-ID: <100519.rc505053214@nixpkgs.nixlore.dev>
In-Reply-To: <100519.rc504977418@nixpkgs.nixlore.dev>
References: <100519@nixpkgs.nixlore.dev> <100519.rc504977418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100519#discussion_r505053214
X-GitHub-Login: Baughn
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

The proprietary driver is amdgpu-pro. It doesn't work basically at all, for anyone -- perhaps a slight exaggeration, but I'd be astonished to see it in use.

The modesetting driver is bundled with xorg; amdgpu isn't. The usual user interface for fixing that is adding it to videoDrivers, but as I've explained, doing so will break PRIME. It has to be added to modules, or the AMD gpu won't work at all.

Adding driver modules this way does nothing by itself, so a user who explicitly wants to install amdgpu-pro should be able to do so. Though I don't think that would work in a PRIME configuration, and this explicitly selects the amdgpu driver elsewhere. Note that the module doesn't let Intel users choose the intel driver instead of the modesetting one.
