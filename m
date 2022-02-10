From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linuxPackages: bump default 5.10 -> 5.15
Date: Thu, 10 Feb 2022 08:19:55 +0000
Message-ID: <158919.rc803406320@nixpkgs.nixlore.dev>
In-Reply-To: <158919@nixpkgs.nixlore.dev>
References: <158919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158919#discussion_r803406320
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/kernel.nix b/nixos/modules/system/boot/kernel.nix
> @@ -35,7 +35,7 @@ in
>      };
>  
>      boot.kernelPackages = mkOption {
> -      default = pkgs.linuxPackages;
> +      default = if stdenv.isi686 then pkgs.linuxKernel.packages.linux_5_10 else pkgs.linuxPackages;

Oh, I originally thought that we'd define `linuxPackages` itself with an exception based on `stdenv.hostPlatform`, but I'm not really sure which approach to pick.
