From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nvidia-open: init at 515.43.04
Date: Fri, 13 May 2022 01:34:31 +0000
Message-ID: <172660.rc871931572@nixpkgs.nixlore.dev>
In-Reply-To: <172660.rc871006102@nixpkgs.nixlore.dev>
References: <172660@nixpkgs.nixlore.dev> <172660.rc871006102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172660#discussion_r871931572
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -348,15 +356,17 @@ in
>        ++ optional (nvidia_x11.persistenced != null && config.virtualisation.docker.enableNvidia)
>          "L+ /run/nvidia-docker/extras/bin/nvidia-persistenced - - - - ${nvidia_x11.persistenced}/origBin/nvidia-persistenced";
>  
> -    boot.extraModulePackages = [ nvidia_x11.bin ];
> +    boot.extraModulePackages = if cfg.open then [ nvidia_x11.open ] else [ nvidia_x11.bin ];

Are any of the tools like nvidia-smi open sourced yet? or are those not included?
