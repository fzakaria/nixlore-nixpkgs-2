From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/profiles: optimize base and minimal profiles
Date: Sat, 04 Mar 2023 12:08:35 +0000
Message-ID: <219354.rc1125454068@nixpkgs.nixlore.dev>
In-Reply-To: <219354@nixpkgs.nixlore.dev>
References: <219354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219354#discussion_r1125454068
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
> @@ -808,11 +808,6 @@ in
>          touch /etc/NIXOS
>          ${config.nix.package.out}/bin/nix-env -p /nix/var/nix/profiles/system --set /run/current-system
>        '';
> -
> -    # Add vfat support to the initrd to enable people to copy the
> -    # contents of the CD to a bootable USB stick.
> -    boot.initrd.supportedFilesystems = [ "vfat" ];

We should keep this. While all the images produced by nixpkgs get vfat via `profile/base.nix`, external consumers can (and do) still pull in `iso-image.nix` without `base.nix` and it would be good to continue supporting the USB use case for such images.
