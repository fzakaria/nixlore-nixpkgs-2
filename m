From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: Add option to pre-compress assets
Date: Sat, 13 Sep 2025 19:00:18 +0000
Message-ID: <239198.rc2346898996@nixpkgs.nixlore.dev>
In-Reply-To: <239198.rc1254600674@nixpkgs.nixlore.dev>
References: <239198@nixpkgs.nixlore.dev> <239198.rc1254600674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239198#discussion_r2346898996
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -744,8 +750,16 @@ in {
> [...]
> +          mkDefault (
> +            if cfg.enableCompressedAssets then
> +              symlinkJoin {
> +                inherit (pkg) name version;
> +                paths = [ pkg.out pkg.compressed ];
> +              }
> +            else pkg
> +          );

Outdated.
