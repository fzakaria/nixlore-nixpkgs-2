From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] librsvg: fix cross
Date: Mon, 06 Sep 2021 08:10:39 +0000
Message-ID: <136231.rc702694518@nixpkgs.nixlore.dev>
In-Reply-To: <136231.rc698808804@nixpkgs.nixlore.dev>
References: <136231@nixpkgs.nixlore.dev> <136231.rc698808804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136231#discussion_r702694518
X-GitHub-Login: Mindavi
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

This is also a good smoke-check to see if the loader cache is actually generated. I think it's better to put this behind `lib.optionalString (stdenv.buildPlatform != stdenv.hostPlatform)` rather than checking if the file exists. Now it would happily work even when the loader cache doesn't exist in the 'normal' situation.
