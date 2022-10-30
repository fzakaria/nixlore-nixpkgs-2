From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: add proxyCache options
Date: Sun, 30 Oct 2022 22:21:22 +0000
Message-ID: <198314.rc1008935901@nixpkgs.nixlore.dev>
In-Reply-To: <198314.patch.c09fd120cc05@nixpkgs.nixlore.dev>
References: <198314@nixpkgs.nixlore.dev> <198314.patch.c09fd120cc05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198314#discussion_r1008935901
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -689,6 +693,71 @@ in
> [...]
> +                the inactive parameter is removed from the cache, regardless of
> +                its freshness.
> +              '';
> +            };
> +
> +            maxSize = mkOption {
> +              type = types.nullOr types.str;
> +              default = null;

I think we want some sane default here like 1GB
