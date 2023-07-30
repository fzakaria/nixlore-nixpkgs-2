From: "jammus" <jammus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jellyfin: add data dir options
Date: Sun, 30 Jul 2023 09:13:48 +0000
Message-ID: <233617.rc1278536483@nixpkgs.nixlore.dev>
In-Reply-To: <233617.rc1262186644@nixpkgs.nixlore.dev>
References: <233617@nixpkgs.nixlore.dev> <233617.rc1262186644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233617#discussion_r1278536483
X-GitHub-Login: jammus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/jellyfin.nix b/nixos/modules/services/misc/jellyfin.nix
> @@ -31,6 +31,22 @@ in
> [...]
> +        '';
> +      };
> +
> +      cacheDir = mkOption {
> +        type = types.path;
> +        default = "/var/cache/jellyfin";
> +        description = lib.mdDoc ''
> +          Jellyfin cache data directory.

I think it's ok to keep these explicitly set here with the hardcoded 'jellyfin' in the name. We don't want the defaults to accidentally change as that will break existing setups. Most other services I see (eg postgresql) use the repeated names rather than abstracting it out to another variable
