From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zpool-auto-expand-partitions: init at 0.1.0, update auto-expand service
Date: Wed, 30 Mar 2022 00:16:20 +0000
Message-ID: <166130.rc838007095@nixpkgs.nixlore.dev>
In-Reply-To: <166130.rc836804301@nixpkgs.nixlore.dev>
References: <166130@nixpkgs.nixlore.dev> <166130.rc836804301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166130#discussion_r838007095
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -642,41 +642,14 @@ in
> [...]
> -          # This UUID has been chosen at random and is to provide a
> -          # collision-proof, predictable token to search for
> -          magicIdentifier = "NIXOS-ZFS-ZPOOL-DEVICE-IDENTIFIER-37108bec-aff6-4b58-9e5e-53c7c9766f05";
> -          zpoolScripts = pkgs.writeShellScriptBin "device-highlighter" ''
> -            echo "${magicIdentifier}"
> -          '';
> -        in ''
> +        path = [ pkgs.gawk cfgZfs.package pkgs.parted pkgs.cloud-utils pkgs.util-linux ];

```suggestion
        path = with pkgs; [ gawk cfgZfs.package parted cloud-utils util-linux ];
```
I always find this easier to parse the packages.
