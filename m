From: "GoogleBot42" <GoogleBot42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nvidia: Fix AMD APU for Prime Sync
Date: Sat, 01 Jan 2022 18:23:54 +0000
Message-ID: <153091.rc777128150@nixpkgs.nixlore.dev>
In-Reply-To: <153091.patch.125a347ae193@nixpkgs.nixlore.dev>
References: <153091@nixpkgs.nixlore.dev> <153091.patch.125a347ae193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153091#discussion_r777128150
X-GitHub-Login: GoogleBot42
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

Unfortunately AMD's provider naming is really poor.  On my system it is `Unknown AMD Radeon GPU @ pci:0000:04:00.0` I have read that this name has changed format several times and there isn't a way to set the name afaik.  I am fairly confident that it will have "amd" somewhere in it even if amd changes the naming scheme though.

Also, Is my use of `pkgs.gnugrep` and `pkgs.gnused` the correct way to use those in a script like this?
