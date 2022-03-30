From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Start decoupling X and graphics support with `videoDrivers`
Date: Wed, 30 Mar 2022 07:07:11 +0000
Message-ID: <153808.rc838189214@nixpkgs.nixlore.dev>
In-Reply-To: <153808.patch.60820edab26a@nixpkgs.nixlore.dev>
References: <153808@nixpkgs.nixlore.dev> <153808.patch.60820edab26a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153808#discussion_r838189214
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -341,7 +341,7 @@ in
>  
>      # nvidia-uvm is required by CUDA applications.
>      boot.kernelModules = [ "nvidia-uvm" ] ++
> -      optionals config.services.xserver.enable [ "nvidia" "nvidia_modeset" "nvidia_drm" ];
> +      optionals config.hardware.graphics.enable [ "nvidia" "nvidia_modeset" "nvidia_drm" ];

Just ran into this myself, I think. This is what I was looking for. :+1:
