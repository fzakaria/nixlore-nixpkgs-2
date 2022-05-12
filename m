From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nvidia-open: init at 515.43.04
Date: Thu, 12 May 2022 06:47:53 +0000
Message-ID: <172660.rc871006102@nixpkgs.nixlore.dev>
In-Reply-To: <172660.patch.e84828b97336@nixpkgs.nixlore.dev>
References: <172660@nixpkgs.nixlore.dev> <172660.patch.e84828b97336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172660#discussion_r871006102
X-GitHub-Login: SomeoneSerge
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

So, just to make sure if I understand:
-  `.out` comes from the runfiel and contains userspace drivers and the `.bin` firmware?
- `.bin` output contains the `.ko` modules?
- `.open` passthru contains the same `.ko` modules but built from source?

Is it explained somewhere in the expression?
