From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] librsvg: fix cross
Date: Mon, 30 Aug 2021 21:06:53 +0000
Message-ID: <136231.rc698808804@nixpkgs.nixlore.dev>
In-Reply-To: <136231.patch.a8fa5769facd@nixpkgs.nixlore.dev>
References: <136231@nixpkgs.nixlore.dev> <136231.patch.a8fa5769facd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136231#discussion_r698808804
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/librsvg/default.nix b/pkgs/development/libraries/librsvg/default.nix
> @@ -95,11 +106,13 @@ stdenv.mkDerivation rec {
> [...]
>    '';
>  
> -  # Merge gdkpixbuf and librsvg loaders
>    postInstall = ''
> -    mv $GDK_PIXBUF/loaders.cache $GDK_PIXBUF/loaders.cache.tmp
> -    cat ${gdk-pixbuf.out}/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache $GDK_PIXBUF/loaders.cache.tmp > $GDK_PIXBUF/loaders.cache
> -    rm $GDK_PIXBUF/loaders.cache.tmp
> +    # Not generated when cross-compiling.

We rely on this ugly hack for `wrapGAppsHook`, without which SVG icons will not work in GTK (unless the cache is not generated globally by NixOS module, which is shady too IMO). But I guess it does not matter for using librsvg directly as a library/`rsvg-convert`.
