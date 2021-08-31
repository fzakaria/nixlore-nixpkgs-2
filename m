From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Ipfs auto migrations
Date: Tue, 31 Aug 2021 11:24:47 +0000
Message-ID: <136261.rc699229109@nixpkgs.nixlore.dev>
In-Reply-To: <136261.rc699176515@nixpkgs.nixlore.dev>
References: <136261@nixpkgs.nixlore.dev> <136261.rc699176515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136261#discussion_r699229109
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

I think the exact path reference is fine but since all of these commands work on `IPFS_PATH` I would much prefer to remove that. It makes me wonder why we have a *different* path for this command, but then I realize that it is actually overriding the variable to the same thing.
