From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wordpress: allow updating builtin themes and plugins
Date: Thu, 19 May 2022 20:14:21 +0000
Message-ID: <135966.rc877502115@nixpkgs.nixlore.dev>
In-Reply-To: <135966.patch.78cdbf1ec89a@nixpkgs.nixlore.dev>
References: <135966@nixpkgs.nixlore.dev> <135966.patch.78cdbf1ec89a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135966#discussion_r877502115
X-GitHub-Login: onny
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

language json files are missing in this PR. should we include the empty json files or is this safe when the file is missing?
