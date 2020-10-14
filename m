From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia: Preliminary nVidia/AMD PRIME and dynamic power management support
Date: Wed, 14 Oct 2020 23:08:14 +0000
Message-ID: <100519.rc505051473@nixpkgs.nixlore.dev>
In-Reply-To: <100519.rc504978356@nixpkgs.nixlore.dev>
References: <100519@nixpkgs.nixlore.dev> <100519.rc504978356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100519#discussion_r505051473
X-GitHub-Login: Baughn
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

The AMD config doesn't use the modesetting driver, and calling it that would be misleading.

Granted, Sync doesn't work on my hardware at all. I have no way of testing this, so if you believe it should e unconditionally be "modesetting" I'll remove the change.
