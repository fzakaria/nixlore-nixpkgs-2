From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webp-pixbuf-loader: 0.0.6 -> 0.0.7
Date: Tue, 08 Nov 2022 15:33:34 +0000
Message-ID: <200121.rc1016791155@nixpkgs.nixlore.dev>
In-Reply-To: <200121.patch.aaf29c019872@nixpkgs.nixlore.dev>
References: <200121@nixpkgs.nixlore.dev> <200121.patch.aaf29c019872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200121#discussion_r1016791155
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/webp-pixbuf-loader/default.nix b/pkgs/development/libraries/webp-pixbuf-loader/default.nix
> @@ -51,13 +50,11 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  preInstall = ''
> -    # environment variables controlling loaders.cache generation by gdk-pixbuf-query-loaders
> +  postInstall = ''
>      export GDK_PIXBUF_MODULE_FILE="$out/${loadersPath}"
>      export GDK_PIXBUF_MODULEDIR="$out/${moduleDir}"
> -  '';
> +    gdk-pixbuf-query-loaders --update-cache

Now that these variables are not used by the build system, we should probably limit their scope just to the query-loaders call.
