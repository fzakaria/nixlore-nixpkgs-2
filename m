From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/console: detect unicode properly
Date: Sat, 30 Jul 2022 16:09:42 +0000
Message-ID: <183904.rc933853268@nixpkgs.nixlore.dev>
In-Reply-To: <183904.patch.4d6a9a0ba12c@nixpkgs.nixlore.dev>
References: <183904@nixpkgs.nixlore.dev> <183904.patch.4d6a9a0ba12c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183904#discussion_r933853268
X-GitHub-Login: SuperSandro2000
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
> +    ${pkgs.locale}/bin/locale -k identification-codeset | grep -i UTF-8 \

add locale to nativeBuildInputs
