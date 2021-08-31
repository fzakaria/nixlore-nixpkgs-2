From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Ipfs auto migrations
Date: Tue, 31 Aug 2021 10:42:23 +0000
Message-ID: <136261.rc699201910@nixpkgs.nixlore.dev>
In-Reply-To: <136261.rc699176515@nixpkgs.nixlore.dev>
References: <136261@nixpkgs.nixlore.dev> <136261.rc699176515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136261#discussion_r699201910
X-GitHub-Login: happysalada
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

it's not you're right, I could also not necessarily define the full path for `fs-repo-migrations`.
I wanted to make this command explicit and independent from the rest of the settings. That way you know exactly what this command needs and changing something outside of it won't influence it.
I'd prefer to keep it that way, but I'm open to change if you feel strongly about it.
