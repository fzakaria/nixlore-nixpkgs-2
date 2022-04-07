From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/jellyfin: Add dataDir and cacheDir to module
Date: Thu, 07 Apr 2022 16:17:23 +0000
Message-ID: <166014.rc845337292@nixpkgs.nixlore.dev>
In-Reply-To: <166014.rc839758862@nixpkgs.nixlore.dev>
References: <166014@nixpkgs.nixlore.dev> <166014.rc839758862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166014#discussion_r845337292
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

easiest way would be to hardcode both to `jellyfin` and have users who want to use different directories bind mount those by adding their own `BindPaths`. most users *probably*(?) won't want to change those anyway. that would make this PR somewhat redundant of course, but if it's a very common operation the binding should be done in the module.
