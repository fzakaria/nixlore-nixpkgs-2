From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia: Preliminary nVidia/AMD PRIME and dynamic power management support
Date: Wed, 14 Oct 2020 21:19:37 +0000
Message-ID: <100519.rc504978356@nixpkgs.nixlore.dev>
In-Reply-To: <100519.patch.44a7573032c8@nixpkgs.nixlore.dev>
References: <100519@nixpkgs.nixlore.dev> <100519.patch.44a7573032c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100519#discussion_r504978356
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -214,14 +255,14 @@ in
> [...]
>      '' + optionalString offloadCfg.enable ''
>        Option "AllowNVIDIAGPUScreens"
>      '';
>  
>      services.xserver.displayManager.setupCommands = optionalString syncCfg.enable ''
>        # Added by nvidia configuration module for Optimus/PRIME.
> -      ${pkgs.xorg.xrandr}/bin/xrandr --setprovideroutputsource modesetting NVIDIA-0
> +      ${pkgs.xorg.xrandr}/bin/xrandr --setprovideroutputsource ${igpuDriver} NVIDIA-0

The configuration looks to be basically the same for Intel and AMD, so not sure why you're adding logic?
