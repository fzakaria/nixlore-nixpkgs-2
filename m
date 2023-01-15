From: "e1mo" <e1mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wordpress: add settings option
Date: Sun, 15 Jan 2023 12:24:15 +0000
Message-ID: <210701.rc1070579491@nixpkgs.nixlore.dev>
In-Reply-To: <210701.patch.c51dd423118c@nixpkgs.nixlore.dev>
References: <210701@nixpkgs.nixlore.dev> <210701.patch.c51dd423118c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210701#discussion_r1070579491
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/wordpress.nix b/nixos/modules/services/web-apps/wordpress.nix
> @@ -38,29 +38,57 @@ let
> [...]
> +  mergeConfig = cfg: {
> +    # wordpress is installed onto a read-only file system
> +    DISALLOW_FILE_EDIT = true;
> +    AUTOMATIC_UPDATER_DISABLED = true;
> +  } // cfg.settings;
> +
> +  wpConfig = hostName: cfg: let
> +    conf_gen = c: map (v: "$conf${v}") (mkPhpAttrVals c);

If I am not mistaken my no nesting assumption, this should suffice:

```suggestion
    conf_gen = c: mapAttrstoList (k: v: "define('${k}', ${mkPhpValue v});") cfg;
```
