From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/filesystems: add automatic nilfs2 detection
Date: Thu, 06 Oct 2022 02:22:35 +0000
Message-ID: <193773.rc988494186@nixpkgs.nixlore.dev>
In-Reply-To: <193773@nixpkgs.nixlore.dev>
References: <193773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193773#discussion_r988494186
X-GitHub-Login: aanderse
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

I'm not sure we want to add this by default. I liked your blog post on this software but I think we should probably only add items here that are a bit more popular.

My memory on the filesystem code is a bit hazy... but would it create an infinite recursion here if we conditionally added this value depending on whether the user has added this file system to their system via `config.fileSystems`?
