From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/profiles: optimize base and minimal profiles
Date: Sat, 04 Mar 2023 12:13:30 +0000
Message-ID: <219354.rc1125454578@nixpkgs.nixlore.dev>
In-Reply-To: <219354.patch.3e3367aa6a18@nixpkgs.nixlore.dev>
References: <219354@nixpkgs.nixlore.dev> <219354.patch.3e3367aa6a18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219354#discussion_r1125454578
X-GitHub-Login: lheckemann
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

mtools seems pretty obscure and unnecessary for supporting access to FAT filesystems. Why is this needed?
