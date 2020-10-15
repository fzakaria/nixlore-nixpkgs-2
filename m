From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia: Preliminary nVidia/AMD PRIME and dynamic power management support
Date: Thu, 15 Oct 2020 01:07:26 +0000
Message-ID: <100519.rc505106012@nixpkgs.nixlore.dev>
In-Reply-To: <100519.rc504978356@nixpkgs.nixlore.dev>
References: <100519@nixpkgs.nixlore.dev> <100519.rc504978356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100519#discussion_r505106012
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

The arch wiki uses `radeon` instead of `amdgpu` in it's example, though I'm not sure what it is for AMD. This should just be a projection from different sinks from `xrandr --listproviders`, i.e., Provider 0 -> 1

```
Provider 0: id: 0x46 cap: 0xf, Source Output, Sink Output, Source Offload, Sink Offload crtcs: 3 outputs: 4 associated providers: 0 name:modesetting
Provider 1: id: 0x258 cap: 0x0 crtcs: 0 outputs: 0 associated providers: 0 name:NVIDIA-G0
```

I'm not sure about naming, if they both use `modesetting` internally then I would leave it as `modesetting` otherwise it's fine to leave it.
