From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia: Preliminary nVidia/AMD PRIME and dynamic power management support
Date: Thu, 15 Oct 2020 08:16:18 +0000
Message-ID: <100519.rc505321828@nixpkgs.nixlore.dev>
In-Reply-To: <100519.rc504977418@nixpkgs.nixlore.dev>
References: <100519@nixpkgs.nixlore.dev> <100519.rc504977418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100519#discussion_r505321828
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

amdgpu implements modesetting, yes.
