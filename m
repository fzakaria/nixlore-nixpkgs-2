From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linuxPackages: bump default 5.10 -> 5.15
Date: Thu, 10 Feb 2022 10:12:46 +0000
Message-ID: <158919.rc803508780@nixpkgs.nixlore.dev>
In-Reply-To: <158919.rc803406320@nixpkgs.nixlore.dev>
References: <158919@nixpkgs.nixlore.dev> <158919.rc803406320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158919#discussion_r803508780
X-GitHub-Login: zowoq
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

Done.
