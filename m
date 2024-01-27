From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: Move objectstore options into settings
Date: Sat, 27 Jan 2024 10:53:17 +0000
Message-ID: <245352.rc1468441553@nixpkgs.nixlore.dev>
In-Reply-To: <245352.patch.d4c1fd9c8fa5@nixpkgs.nixlore.dev>
References: <245352@nixpkgs.nixlore.dev> <245352.patch.d4c1fd9c8fa5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245352#discussion_r1468441553
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -618,30 +438,205 @@ in {
> [...]
> +                default = true;
> +                description = lib.mdDoc ''
> +                  Use SSL for objectstore access.
> +                '';
> +              };
> +              region = mkOption {
> +                type = types.nullOr types.str;
> +                default = null;

It's a bummer that this wasn't the case in the past, but now that we're writing this verbatim into Nextcloud's config structure, we should also adhere to their defaults. See https://docs.nextcloud.com/server/latest/admin_manual/configuration_files/primary_storage.html, e.g. region defaults to `eu-west-1`.
