From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: Add option to pre-compress assets
Date: Thu, 06 Jul 2023 15:26:32 +0000
Message-ID: <239198.rc1254600674@nixpkgs.nixlore.dev>
In-Reply-To: <239198.patch.e96522be1cff@nixpkgs.nixlore.dev>
References: <239198@nixpkgs.nixlore.dev> <239198.patch.e96522be1cff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239198#discussion_r1254600674
X-GitHub-Login: Ma27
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

If you specify `package` yourself (and you should!) then this won't work.
