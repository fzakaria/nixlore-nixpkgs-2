From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Compressed firmware
Date: Tue, 05 Jul 2022 13:06:59 +0000
Message-ID: <172820.rc913776476@nixpkgs.nixlore.dev>
In-Reply-To: <172820.rc903764308@nixpkgs.nixlore.dev>
References: <172820@nixpkgs.nixlore.dev> <172820.rc903764308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172820#discussion_r913776476
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/udev.nix b/nixos/modules/services/hardware/udev.nix
> @@ -171,6 +171,11 @@ let
>        mv etc/udev/hwdb.bin $out
>      '';
>  
> +  compressFirmware = if config.boot.kernelPackages.kernelAtLeast "5.3" then

There is support to check that, yes. Although I couldn't even get it to work even after setting all the options that I thought need setting, so I just ended up overlaying `compressFirmwareXz` to `lib.id` for these systems.
