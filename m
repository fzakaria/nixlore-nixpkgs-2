From: "CobaltCause" <CobaltCause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xonotic: init
Date: Tue, 19 Sep 2023 03:56:45 +0000
Message-ID: <255602.rc1329548283@nixpkgs.nixlore.dev>
In-Reply-To: <255602.rc1328274672@nixpkgs.nixlore.dev>
References: <255602@nixpkgs.nixlore.dev> <255602.rc1328274672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255602#discussion_r1329548283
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

I went the `toString` route since it seems more to-the-point than the other two ways. Feel free to unresolve if you'd prefer not to use `toString` for this.
