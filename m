From: "CobaltCause" <CobaltCause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xonotic: init
Date: Mon, 18 Sep 2023 06:24:34 +0000
Message-ID: <255602.rc1328286069@nixpkgs.nixlore.dev>
In-Reply-To: <255602.rc1328274672@nixpkgs.nixlore.dev>
References: <255602@nixpkgs.nixlore.dev> <255602.rc1328274672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255602#discussion_r1328286069
X-GitHub-Login: CobaltCause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/xonotic.nix b/nixos/modules/services/games/xonotic.nix
> @@ -0,0 +1,197 @@
> [...]
> +, ...
> +}:
> +
> +let
> +  cfg = config.services.xonotic;
> +
> +  serverCfg = pkgs.writeText "xonotic-server.cfg" (
> +    (if cfg.prependConfig != null then cfg.prependConfig else "")

Good point but actually it looks like `toString null` is `""` so I think I can just do `toString cfg.prependConfig`; not sure which is more gooder though
