From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/hedgedoc: update features note with hedgedoc
Date: Wed, 28 Dec 2022 20:48:33 +0000
Message-ID: <199053.rc1058580735@nixpkgs.nixlore.dev>
In-Reply-To: <199053.patch.ffdb45874535@nixpkgs.nixlore.dev>
References: <199053@nixpkgs.nixlore.dev> <199053.patch.ffdb45874535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199053#discussion_r1058580735
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/hedgedoc.nix b/nixos/modules/services/web-apps/hedgedoc.nix
> @@ -291,58 +291,62 @@ in
> [...]
>          '';
>        };
>        prettyPath = mkOption {
>          type = types.nullOr types.str;
> -        default = null;
> -        defaultText = literalExpression "./public/views/pretty.ejs";
> +        default = "${cfg.package}/public/views/pretty.ejs";
> +        defaultText = literalExpression "\"\$''{cfg.package}/public/views/pretty.ejs\"";

```suggestion
        defaultText = literalExpression "\"\${cfg.package}/public/views/pretty.ejs\"";
```
