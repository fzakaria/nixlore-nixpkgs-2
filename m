From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/console: detect unicode properly
Date: Tue, 02 Aug 2022 12:10:41 +0000
Message-ID: <183904.rc935501848@nixpkgs.nixlore.dev>
In-Reply-To: <183904.patch.4d6a9a0ba12c@nixpkgs.nixlore.dev>
References: <183904@nixpkgs.nixlore.dev> <183904.patch.4d6a9a0ba12c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183904#discussion_r935501848
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/console.nix b/nixos/modules/config/console.nix
> @@ -8,14 +8,22 @@ let
> [...]
> +    LOCALE_ARCHIVE=${config.i18n.glibcLocales}/lib/locale/locale-archive \
> +    LANG=${config.i18n.defaultLocale} \
> +    locale -k identification-codeset | grep -i UTF-8 \
> +  '';
>  
>    optimizedKeymap = pkgs.runCommand "keymap" {
> -    nativeBuildInputs = [ pkgs.buildPackages.kbd ];
> +    nativeBuildInputs = [ pkgs.buildPackages.kbd pkgs.buildPackages.locale ];

```suggestion
    nativeBuildInputs = with pkgs.buildPackages; [ kbd locale ];
```
