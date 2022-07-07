From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] various cross and gobject-introspection fixes
Date: Thu, 07 Jul 2022 19:41:08 +0000
Message-ID: <177538.rc916223148@nixpkgs.nixlore.dev>
In-Reply-To: <177538.patch.20642e2ab0c2@nixpkgs.nixlore.dev>
References: <177538@nixpkgs.nixlore.dev> <177538.patch.20642e2ab0c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177538#discussion_r916223148
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gdk-pixbuf/default.nix b/pkgs/development/libraries/gdk-pixbuf/default.nix
> @@ -108,9 +105,9 @@ stdenv.mkDerivation rec {
>            install_name_tool -change @rpath/libgdk_pixbuf-2.0.0.dylib $out/lib/libgdk_pixbuf-2.0.0.dylib $f
>            mv $f ''${f%.dylib}.so
>        done
> -    '' + lib.optionalString (stdenv.hostPlatform == stdenv.buildPlatform) ''
> +    '' + ''
>        # We need to install 'loaders.cache' in lib/gdk-pixbuf-2.0/2.10.0/
> -      $dev/bin/gdk-pixbuf-query-loaders --update-cache
> +      ${stdenv.hostPlatform.emulator buildPackages} $dev/bin/gdk-pixbuf-query-loaders --update-cache

Meh, too bad we have to do this :(
