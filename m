From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hedgedoc: refactor to reduce option count
Date: Mon, 24 Jul 2023 23:19:31 +0000
Message-ID: <244941.rc1272847376@nixpkgs.nixlore.dev>
In-Reply-To: <244941.rc1272684732@nixpkgs.nixlore.dev>
References: <244941@nixpkgs.nixlore.dev> <244941.rc1272684732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244941#discussion_r1272847376
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/hedgedoc.nix b/nixos/modules/services/web-apps/hedgedoc.nix
> @@ -1,1001 +1,254 @@
> [...]
> -              type = types.str;
> -              description = lib.mdDoc ''
> -                Twitter API consumer secret.
> -              '';
> -            };
> +          allowOrigin = mkOption {
> +            type = types.listOf types.str;
> +            default = with cfg.settings; [ host ] ++ (optionals (domain != null) [ domain ]);

I would keep lib.optionals here.
