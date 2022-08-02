From: "gravndal" <gravndal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/console: detect unicode properly
Date: Tue, 02 Aug 2022 17:04:41 +0000
Message-ID: <183904.rc935831321@nixpkgs.nixlore.dev>
In-Reply-To: <183904.patch.4d6a9a0ba12c@nixpkgs.nixlore.dev>
References: <183904@nixpkgs.nixlore.dev> <183904.patch.4d6a9a0ba12c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183904#discussion_r935831321
X-GitHub-Login: gravndal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/console.nix b/nixos/modules/config/console.nix
> @@ -8,14 +8,22 @@ let
>  
>    makeColor = i: concatMapStringsSep "," (x: "0x" + substring (2*i) 2 x);
>  
> -  isUnicode = hasSuffix "UTF-8" (toUpper config.i18n.defaultLocale);
> +  isUnicode = '' \
> +    LOCALE_ARCHIVE=${config.i18n.glibcLocales}/lib/locale/locale-archive \
> +    LANG=${config.i18n.defaultLocale} \

Maybe set
```suggestion
    LANG=${config.i18n.defaultLocale} \
    LC_IDENTIFICATION=${config.i18n.defaultLocale} \
```
Depending on https://github.com/NixOS/nixpkgs/pull/183904/files#r935826135

Could also just clear the environment with `env -i`
