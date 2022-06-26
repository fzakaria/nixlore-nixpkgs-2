From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/i18n: include locales from extraLocaleSettings in supportedLocales
Date: Sun, 26 Jun 2022 20:54:30 +0000
Message-ID: <179194.rc906869680@nixpkgs.nixlore.dev>
In-Reply-To: <179194.patch.d534fa708590@nixpkgs.nixlore.dev>
References: <179194@nixpkgs.nixlore.dev> <179194.patch.d534fa708590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179194#discussion_r906869680
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/i18n.nix b/nixos/modules/config/i18n.nix
> @@ -53,8 +53,18 @@ with lib;
> [...]
>          type = types.listOf types.str;
> -        default = [ (config.i18n.defaultLocale + "/UTF-8") ];
> -        defaultText = literalExpression "[ (config.i18n.defaultLocale + \"/UTF-8\") ]";
> +        default = with config.i18n; lib.unique (
> +          (lib.mapAttrsToList (n: v: v + "/UTF-8")
> +            (lib.filterAttrs (n: v: n != "LANGUAGE") extraLocaleSettings)
> +          ) ++ [ (defaultLocale + "/UTF-8") ]
> +        );

Nit: I think it would be better to build the list of locales first, then append the `/UTF-8` instead of repeating the appending.
