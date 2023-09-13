From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add NVIDIA datacenter drivers compatible with default cudaPackages
Date: Wed, 13 Sep 2023 11:59:42 +0000
Message-ID: <254223.rc1324403314@nixpkgs.nixlore.dev>
In-Reply-To: <254223.patch.c388336b0056@nixpkgs.nixlore.dev>
References: <254223@nixpkgs.nixlore.dev> <254223.patch.c388336b0056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254223#discussion_r1324403314
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -4,8 +4,10 @@
>    pkgs,
>    ...
>  }: let
> +  x11Enabled = config.services.xserver.enable
> +               && (lib.elem "nvidia" config.services.xserver.videoDrivers);
>    nvidia_x11 =
> -    if (lib.elem "nvidia" config.services.xserver.videoDrivers)
> +    if  x11Enabled || cfg.datacenter.enable

This would previously make the nvidia driver available without setting `services.xserver.enable` to `true`. I was using this with sway successfully. With this PR sway fails because there is no nvidia driver. I agree that activating the nvidia driver using `services.xserver.videoDrivers` is weird but this change breaks stuff without giving us an option to activate the driver without also activating X11. :slightly_frowning_face:
