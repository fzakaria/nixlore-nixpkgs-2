From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/profiles: optimize base and minimal profiles
Date: Sat, 04 Mar 2023 13:18:50 +0000
Message-ID: <219354.rc1125463612@nixpkgs.nixlore.dev>
In-Reply-To: <219354.rc1125454578@nixpkgs.nixlore.dev>
References: <219354@nixpkgs.nixlore.dev> <219354.rc1125454578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219354#discussion_r1125463612
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/vfat.nix b/nixos/modules/tasks/filesystems/vfat.nix
> @@ -11,7 +11,7 @@ in
>  {
>    config = mkIf (any (fs: fs == "vfat") config.boot.supportedFilesystems) {
>  
> -    system.fsPackages = [ pkgs.dosfstools ];
> +    system.fsPackages = [ pkgs.dosfstools pkgs.mtools ];

The `mtools` utility is used when working with the FAT file system.
See - https://github.com/NixOS/nixpkgs/pull/146288
