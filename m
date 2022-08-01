From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/console: detect unicode properly
Date: Mon, 01 Aug 2022 22:57:57 +0000
Message-ID: <183904.rc934979159@nixpkgs.nixlore.dev>
In-Reply-To: <183904.rc933853268@nixpkgs.nixlore.dev>
References: <183904@nixpkgs.nixlore.dev> <183904.rc933853268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183904#discussion_r934979159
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

This snippet is used in optimizedKeymap which uses runCommand which already has a nativeBuildInputs and preLVMCommands which has environment.systemPackages
