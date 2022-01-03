From: "exarkun" <exarkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nvidia: Fix AMD APU for Prime Sync
Date: Mon, 03 Jan 2022 15:00:26 +0000
Message-ID: <153091.rc777526919@nixpkgs.nixlore.dev>
In-Reply-To: <153091.rc777128150@nixpkgs.nixlore.dev>
References: <153091@nixpkgs.nixlore.dev> <153091.rc777128150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153091#discussion_r777526919
X-GitHub-Login: exarkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -274,9 +274,15 @@ in
>        Option "AllowNVIDIAGPUScreens"
>      '';
>  
> -    services.xserver.displayManager.setupCommands = optionalString syncCfg.enable ''
> +    services.xserver.displayManager.setupCommands = let
> +      sinkGpuProviderName = if igpuDriver == "amdgpu" then
> +        # find the name of the provider if amdgpu
> +        "`${pkgs.xorg.xrandr}/bin/xrandr --listproviders | ${pkgs.gnugrep}/bin/grep -i AMD | ${pkgs.gnused}/bin/sed -n 's/^.*name://p'`"

On a ASUSTeK COMPUTER INC. ROG Zephyrus G15 GA503QR_GA503QR the `xrandr --listproviders` output is like:

```
Providers: number : 2
Provider 0: id: 0x45 cap: 0x0 crtcs: 4 outputs: 2 associated providers: 0 name:Unknown AMD Radeon GPU @ pci:0000:06:00.0
Provider 1: id: 0x1eb cap: 0x2, Sink Output crtcs: 4 outputs: 4 associated providers: 0 name:NVIDIA-G0
```

The expression here outputs `Unknown AMD Radeon GPU @ pci:0000:06:00.0` which seems to be the intended match to me.

It might not hurt to include such example output near this expression to make it clear what the text looked like when the expression was written (and so make it clear to future maintainers what text it is *trying* to match against).

For what it's worth (probably not much), `lspci` manages to discover this string:

```
VGA compatible controller: Advanced Micro Devices, Inc. [AMD/ATI] Cezanne (rev c4) (prog-if 00 [VGA controller])
```

and `hwinfo` figures out all of:

```
  Model: "ATI Cezanne"
  Vendor: pci 0x1002 "ATI Technologies Inc"
  Device: pci 0x1638 "Cezanne"
```

"Cezanne" appears to be the codename for this series of APU.

Separately, as far as I can tell, the way grep and sed executables are found by this expression looks good.
