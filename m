From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/jellyfin: Add dataDir and cacheDir to module
Date: Thu, 31 Mar 2022 16:50:49 +0000
Message-ID: <166014.rc839826800@nixpkgs.nixlore.dev>
In-Reply-To: <166014.rc839758862@nixpkgs.nixlore.dev>
References: <166014@nixpkgs.nixlore.dev> <166014.rc839758862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166014#discussion_r839826800
X-GitHub-Login: pennae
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

don't know enough about jellyfin to make an informed decision, but it feels like we should bind mount them instead if possible. systemd will create these directories if they don't exist, that's a good bit of convenience for the default setup and something we'd have to emulate in a preStart script if they went away.
