From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wordpress: allow updating builtin themes and plugins
Date: Fri, 20 May 2022 09:03:25 +0000
Message-ID: <135966.rc877912967@nixpkgs.nixlore.dev>
In-Reply-To: <135966.rc877502115@nixpkgs.nixlore.dev>
References: <135966@nixpkgs.nixlore.dev> <135966.rc877502115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135966#discussion_r877912967
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -34491,6 +34493,14 @@ with pkgs;
> [...]
>    wordpress = callPackage ../servers/web-apps/wordpress { };
>  
> +  wordpressPackages = callPackage ../servers/web-apps/wordpress/themes-and-plugins {
> +    plugins = lib.importJSON ../servers/web-apps/wordpress/themes-and-plugins/plugins.json;
> +    themes = lib.importJSON ../servers/web-apps/wordpress/themes-and-plugins/themes.json;
> +    languages = lib.importJSON ../servers/web-apps/wordpress/themes-and-plugins/languages.json;
> +    pluginLanguages = lib.importJSON ../servers/web-apps/wordpress/themes-and-plugins/pluginLanguages.json;
> +    themeLanguages = lib.importJSON ../servers/web-apps/wordpress/themes-and-plugins/themeLanguages.json;

It works without them. But I could definitely remove these lines here then. Or maybe add the translations, I will see.
