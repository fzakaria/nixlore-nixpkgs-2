From: "GoogleBot42" <GoogleBot42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nvidia: Fix AMD APU for Prime Sync
Date: Fri, 04 Feb 2022 21:59:06 +0000
Message-ID: <153091.rc799840816@nixpkgs.nixlore.dev>
In-Reply-To: <153091.rc777128351@nixpkgs.nixlore.dev>
References: <153091@nixpkgs.nixlore.dev> <153091.rc777128351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153091#discussion_r799840816
X-GitHub-Login: GoogleBot42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -288,10 +294,8 @@ in
> [...]
>        "/run/opengl-driver/share/egl/egl_external_platform.d/";
>  
> -    hardware.opengl.package = mkIf (!offloadCfg.enable) nvidia_x11.out;
> -    hardware.opengl.package32 = mkIf (!offloadCfg.enable) nvidia_x11.lib32;
> -    hardware.opengl.extraPackages = optional offloadCfg.enable nvidia_x11.out;
> -    hardware.opengl.extraPackages32 = optional offloadCfg.enable nvidia_x11.lib32;
> +    hardware.opengl.extraPackages = [ nvidia_x11.out ];
> +    hardware.opengl.extraPackages32 = [ nvidia_x11.lib32 ];

Maybe libglvnd would be helpful but I couldn't anything to support it as necessary so I don't think it should be included for now.
