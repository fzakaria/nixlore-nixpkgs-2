From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] librsvg: fix cross
Date: Sun, 19 Sep 2021 23:11:17 +0000
Message-ID: <136231.rc711818232@nixpkgs.nixlore.dev>
In-Reply-To: <136231.patch.a8fa5769facd@nixpkgs.nixlore.dev>
References: <136231@nixpkgs.nixlore.dev> <136231.patch.a8fa5769facd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136231#discussion_r711818232
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/librsvg/default.nix b/pkgs/development/libraries/librsvg/default.nix
> @@ -95,11 +108,11 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  # Merge gdkpixbuf and librsvg loaders
> -  postInstall = ''
> -    mv $GDK_PIXBUF/loaders.cache $GDK_PIXBUF/loaders.cache.tmp
> -    cat ${gdk-pixbuf.out}/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache $GDK_PIXBUF/loaders.cache.tmp > $GDK_PIXBUF/loaders.cache
> -    rm $GDK_PIXBUF/loaders.cache.tmp
> +  # Not generated when cross compiling.
> +  postInstall = lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) ''

This seems the wrong way around, instead of only running this when cross-compiling, this should only be run when not cross-compiling (hostPlatform == buildPlatform).
