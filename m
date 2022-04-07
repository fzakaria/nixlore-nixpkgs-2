From: "peperunas" <peperunas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/jellyfin: Add dataDir and cacheDir to module
Date: Thu, 07 Apr 2022 11:28:23 +0000
Message-ID: <166014.rc845023168@nixpkgs.nixlore.dev>
In-Reply-To: <166014.rc839758862@nixpkgs.nixlore.dev>
References: <166014@nixpkgs.nixlore.dev> <166014.rc839758862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166014#discussion_r845023168
X-GitHub-Login: peperunas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/jellyfin.nix b/nixos/modules/services/misc/jellyfin.nix
> @@ -52,9 +64,9 @@ in
>        serviceConfig = rec {
>          User = cfg.user;
>          Group = cfg.group;
> -        StateDirectory = "jellyfin";
> -        CacheDirectory = "jellyfin";
> -        ExecStart = "${cfg.package}/bin/jellyfin --datadir '/var/lib/${StateDirectory}' --cachedir '/var/cache/${CacheDirectory}'";
> +        StateDirectory = cfg.dataDir;
> +        CacheDirectory = cfg.cacheDir;

How do you suggest I proceed in this case then @pennae?
