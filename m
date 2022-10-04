From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/profiles/base.nix: omit zfs if unavailable
Date: Tue, 04 Oct 2022 07:44:45 +0000
Message-ID: <194150.rc986534832@nixpkgs.nixlore.dev>
In-Reply-To: <194150.patch.82d3c063a373@nixpkgs.nixlore.dev>
References: <194150@nixpkgs.nixlore.dev> <194150.patch.82d3c063a373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194150#discussion_r986534832
X-GitHub-Login: alyssais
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

Let's reorder this so we don't have the last two unnecessarily in a different list.  It shouldn't cause many rebuilds.

You could also use `lib.optional` if you wanted.
