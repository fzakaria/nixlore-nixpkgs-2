From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nvidia: Fix AMD APU for Prime Sync
Date: Tue, 01 Feb 2022 04:16:00 +0000
Message-ID: <153091.rc796252159@nixpkgs.nixlore.dev>
In-Reply-To: <153091.patch.125a347ae193@nixpkgs.nixlore.dev>
References: <153091@nixpkgs.nixlore.dev> <153091.patch.125a347ae193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153091#discussion_r796252159
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -249,7 +249,7 @@ in
>        modules = optional (igpuDriver == "amdgpu") [ pkgs.xorg.xf86videoamdgpu ];
>        deviceSection = ''
>          BusID "${igpuBusId}"
> -        ${optionalString syncCfg.enable ''Option "AccelMethod" "none"''}
> +        ${optionalString (syncCfg.enable && igpuDriver != "amdgpu") ''Option "AccelMethod" "none"''}

Think this may be unneeded for all setups, the nvidia docs don't recommend it.

https://download.nvidia.com/XFree86/Linux-x86_64/510.39.01/README/randr14.html - current
https://download.nvidia.com/XFree86/Linux-x86_64/361.18/README/randr14.html - very old

@eadwu do you remember why it was included originally?
