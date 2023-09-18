From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xonotic: init
Date: Mon, 18 Sep 2023 06:04:37 +0000
Message-ID: <255602.rc1328275346@nixpkgs.nixlore.dev>
In-Reply-To: <255602.patch.406199771b98@nixpkgs.nixlore.dev>
References: <255602@nixpkgs.nixlore.dev> <255602.patch.406199771b98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255602#discussion_r1328275346
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/xonotic.nix b/nixos/modules/services/games/xonotic.nix
> @@ -0,0 +1,197 @@
> [...]
> +              toValue option
> +            );
> +          in
> +          "${key} ${value}"
> +        ) cfg.settings
> +      )
> +      + "\n"
> +      + (if cfg.appendConfig != null then cfg.appendConfig else "")

lib.optionalString (cfg.appendConfig != null) cfg.appendConfig
