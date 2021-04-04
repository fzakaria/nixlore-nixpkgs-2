From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/{networkd,dhcpcd}: remove udev-settle hack
Date: Sun, 04 Apr 2021 16:36:58 +0000
Message-ID: <107382.rc606824936@nixpkgs.nixlore.dev>
In-Reply-To: <107382.patch.8e59a682a5e9@nixpkgs.nixlore.dev>
References: <107382@nixpkgs.nixlore.dev> <107382.patch.8e59a682a5e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107382#discussion_r606824936
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/udev.nix b/nixos/modules/services/hardware/udev.nix
> @@ -202,12 +202,26 @@ in
>          '';
>        };
>  
> -      extraRules = mkOption {
> +      initrdRules = mkOption {

Hmmph not particularily fond of having this option defined here.  This module is for configuring systemd-udevd in **stage 2**; not **stage 1** 

 how about instead of having an `initrdRules` here; we move this option to `stage-1.nix` and name it `boot.initrd.extraUdevRules` ?  It's a bit weird to have the the option for initrd defined here as `udevd` in initrd and `udevd` in stage-2 might be two completely different `udevd` implementations at this moment.

I'm working on an alternative initrd implementation using systemd. But it's hard to introduce this change as now the `udev` module in stage-2 has a hard dependency on the `stage-1.nix` module.  Because now  the `stage-2` udev module calls out to `stage-1.nix`  I can not disable `stage-1.nix` in `disabledModules`
