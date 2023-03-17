From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/iso-image: add an option to disable BIOS boot
Date: Fri, 17 Mar 2023 05:37:02 +0000
Message-ID: <219351.rc1139773448@nixpkgs.nixlore.dev>
In-Reply-To: <219351.patch.905be9f8c5d0@nixpkgs.nixlore.dev>
References: <219351@nixpkgs.nixlore.dev> <219351.patch.905be9f8c5d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219351#discussion_r1139773448
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
> @@ -535,10 +535,17 @@ in
>        '';
>      };
>  
> +    isoImage.makeBiosBootable = mkOption {
> +      default = false;

Why is the default `false`?

The motivation for this PR says "The implementation uses syslinux package that currently cannot be cross-compiled from non-x86 platforms, e.g. aarch64-linux system.", so shouldn't the default be to disable this feature only if it is not possible to enable it -- i.e. approximately `stdenv.buildPlatform.isx86`?
