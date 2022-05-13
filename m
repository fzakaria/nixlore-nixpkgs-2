From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nvidia-open: init at 515.43.04
Date: Fri, 13 May 2022 08:04:51 +0000
Message-ID: <172660.rc872112021@nixpkgs.nixlore.dev>
In-Reply-To: <172660.rc871006102@nixpkgs.nixlore.dev>
References: <172660@nixpkgs.nixlore.dev> <172660.rc871006102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172660#discussion_r872112021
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

Here's the gist of `.out` vs `.bin`:
![image](https://user-images.githubusercontent.com/9720532/168239103-8e6f7f02-d8c4-42e1-bb03-ccb44b4aace8.png)

And here's `.open`:
![image](https://user-images.githubusercontent.com/9720532/168239063-57bc3ad8-a3ff-4e8b-843f-6128e0bb6c34.png)
