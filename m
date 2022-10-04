From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/profiles/base.nix: omit zfs if unavailable
Date: Tue, 04 Oct 2022 09:19:31 +0000
Message-ID: <194150.rc986633343@nixpkgs.nixlore.dev>
In-Reply-To: <194150.rc986534832@nixpkgs.nixlore.dev>
References: <194150@nixpkgs.nixlore.dev> <194150.rc986534832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194150#discussion_r986633343
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/base.nix b/nixos/modules/profiles/base.nix
> @@ -51,7 +51,9 @@
>    ];
>  
>    # Include support for various filesystems.
> -  boot.supportedFilesystems = [ "btrfs" "reiserfs" "vfat" "f2fs" "xfs" "zfs" "ntfs" "cifs" ];
> +  boot.supportedFilesystems = [ "btrfs" "reiserfs" "vfat" "f2fs" "xfs" ] ++
> +    lib.optionals (lib.meta.availableOn pkgs.stdenv.hostPlatform pkgs.zfs) [ "zfs" ] ++
> +    [ "ntfs" "cifs" ];

No problem.  I wasn't sure if the order of the filesystems in that list was significant.  529e6689510ff9aa803b5cb2592715b664cc7632
