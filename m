From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia: Preliminary nVidia/AMD PRIME and dynamic power management support
Date: Wed, 14 Oct 2020 21:17:38 +0000
Message-ID: <100519.rc504977418@nixpkgs.nixlore.dev>
In-Reply-To: <100519.patch.44a7573032c8@nixpkgs.nixlore.dev>
References: <100519@nixpkgs.nixlore.dev> <100519.patch.44a7573032c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100519#discussion_r504977418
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

Why is this needed? If you have a AMD GPU this should be prerequisite. I'm not familiar with this but isn't there an open source and closed source driver. Is it compatible with both and/or conflicts are settled if both are included.
