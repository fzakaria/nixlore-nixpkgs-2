From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wordpress: allow updating builtin themes and plugins
Date: Fri, 20 May 2022 09:15:04 +0000
Message-ID: <135966.rc877924559@nixpkgs.nixlore.dev>
In-Reply-To: <135966.rc877502115@nixpkgs.nixlore.dev>
References: <135966@nixpkgs.nixlore.dev> <135966.rc877502115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135966#discussion_r877924559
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

I think I'll leave it. As nix is a lazy language it doesn't matter and it creates some visibility that this feature is still missing. Don't have any hard opinion on this though.
