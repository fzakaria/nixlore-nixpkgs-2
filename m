From: "e1mo" <e1mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wordpress: add settings option
Date: Sun, 15 Jan 2023 19:27:00 +0000
Message-ID: <210701.rc1070671539@nixpkgs.nixlore.dev>
In-Reply-To: <210701.patch.c51dd423118c@nixpkgs.nixlore.dev>
References: <210701@nixpkgs.nixlore.dev> <210701.patch.c51dd423118c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210701#discussion_r1070671539
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/wordpress.nix b/nixos/modules/services/web-apps/wordpress.nix
> @@ -38,29 +38,56 @@ let
> [...]
> +    AUTOMATIC_UPDATER_DISABLED = true;
> +    DB_NAME = cfg.database.name;
> +    DB_HOST = "${cfg.database.host}:${if cfg.database.socket != null then cfg.database.socket else toString cfg.database.port}";
> +    DB_USER = cfg.database.user;
> +    DB_CHARSET = "utf8";
> +    # Always set DB_PASSWORD even when passwordFile is not set. This is the
> +    # default Wordpress behaviour.
> +    DB_PASSWORD = "${optionalString (cfg.database.passwordFile != null) "define('DB_PASSWORD', file_get_contents('${cfg.database.passwordFile}')"}";

```suggestion
    DB_PASSWORD = if (cfg.database.passwordFile != null) then { _file = cfg.database.passwordFile; } else "";
```
