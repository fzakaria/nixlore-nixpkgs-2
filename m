From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/hedgedoc: update features note with hedgedoc
Date: Fri, 04 Nov 2022 15:21:56 +0000
Message-ID: <199053.rc1014161365@nixpkgs.nixlore.dev>
In-Reply-To: <199053.rc1014158542@nixpkgs.nixlore.dev>
References: <199053@nixpkgs.nixlore.dev> <199053.rc1014158542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199053#discussion_r1014161365
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/hedgedoc.nix b/nixos/modules/services/web-apps/hedgedoc.nix
> @@ -291,58 +291,62 @@ in
>        };
>        defaultNotePath = mkOption {
>          type = types.nullOr types.str;
> -        default = "./public/default.md";
> +        default = "${cfg.package}/public/default.md";
> +        defaultText = "$''{cfg.package}/public/default.md";

Wait no, sorry

```suggestion
        defaultText = literalExpression ''"''${cfg.package}/public/default.md"'';
```

or

```suggestion
        defaultText = literalExpression "\"\${cfg.package}/public/default.md\"";
```
