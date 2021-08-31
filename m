From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Ipfs auto migrations
Date: Tue, 31 Aug 2021 10:06:01 +0000
Message-ID: <136261.rc699176515@nixpkgs.nixlore.dev>
In-Reply-To: <136261.patch.8bce3034fda3@nixpkgs.nixlore.dev>
References: <136261@nixpkgs.nixlore.dev> <136261.patch.8bce3034fda3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136261#discussion_r699176515
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/ipfs.nix b/nixos/modules/services/network-filesystems/ipfs.nix
> @@ -234,25 +246,28 @@ in {
>          ipfs --offline config Mounts.FuseAllowOther --json true
>          ipfs --offline config Mounts.IPFS ${cfg.ipfsMountDir}
>          ipfs --offline config Mounts.IPNS ${cfg.ipnsMountDir}
> +      '' + optionalString cfg.autoMigrate ''
> +        IPFS_PATH=${cfg.dataDir} ${pkgs.ipfs-migrator}/bin/fs-repo-migrations

Is setting the path necessary? It is already set for the whole unit.
