From: "rapenne-s" <rapenne-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/filesystems: add automatic nilfs2 detection
Date: Thu, 06 Oct 2022 16:17:43 +0000
Message-ID: <193773.rc989247691@nixpkgs.nixlore.dev>
In-Reply-To: <193773.rc988494186@nixpkgs.nixlore.dev>
References: <193773@nixpkgs.nixlore.dev> <193773.rc988494186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193773#discussion_r989247691
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/base.nix b/nixos/modules/profiles/base.nix
> @@ -51,7 +51,7 @@
>    ];
>  
>    # Include support for various filesystems.
> -  boot.supportedFilesystems = [ "btrfs" "reiserfs" "vfat" "f2fs" "xfs" "zfs" "ntfs" "cifs" ];
> +  boot.supportedFilesystems = [ "btrfs" "reiserfs" "vfat" "f2fs" "nilfs2" "xfs" "zfs" "ntfs" "cifs" ];

I removed it from the list, it's not useful to boot on a nilfs root filesystem. It seems to be used to provide tools in the installer ISO and I don't think we need to have nilfs-utils by default.
