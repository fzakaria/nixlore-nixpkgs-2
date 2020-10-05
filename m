From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nextcloud20: init
Date: Mon, 05 Oct 2020 07:02:04 +0000
Message-ID: <99596.rc499380164@nixpkgs.nixlore.dev>
In-Reply-To: <99596.patch.9cbe30e129c8@nixpkgs.nixlore.dev>
References: <99596@nixpkgs.nixlore.dev> <99596.patch.9cbe30e129c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99596#discussion_r499380164
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -330,37 +330,27 @@ in {
> [...]
> -
> -          You're currently deploying an older version of Nextcloud. This may be needed
> -          since Nextcloud doesn't allow major version upgrades that skip multiple
> -          versions (i.e. an upgrade from 16 is possible to 17, but not 16 to 18).
> -
> -          It is assumed that Nextcloud will be upgraded from version 16 to 17.
> +      warnings = let
> +        upgradeWarning = major: latest: nixos:

Does `latest` need to be a parameter here? It doesn't seem to be used with anything other than `20`?
