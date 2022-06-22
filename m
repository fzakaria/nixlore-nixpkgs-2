From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Compressed firmware
Date: Wed, 22 Jun 2022 13:45:06 +0000
Message-ID: <172820.rc903764308@nixpkgs.nixlore.dev>
In-Reply-To: <172820.patch.8aa8e0ce7f13@nixpkgs.nixlore.dev>
References: <172820@nixpkgs.nixlore.dev> <172820.patch.8aa8e0ce7f13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172820#discussion_r903764308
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

It probably would been better to check the actual kernel options required for this, instead of just the kernel version. E.g. for downstream users with custom kernel configs.

Also maybe this should have been made an option.

Which isn't to say that I don't think this is a cool change and I like it, just that it lead to me having to spend some time trying to figure out why the wifi on my raspberry pis (with a custom kernel (config)) doesn't work anymore.
