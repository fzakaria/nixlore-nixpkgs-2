From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libavif: disable gdk-pixbuf thumbnailer when cross-compiling
Date: Wed, 23 Aug 2023 05:13:43 +0000
Message-ID: <250813.rc1302490533@nixpkgs.nixlore.dev>
In-Reply-To: <250813.patch.3c85be5738e0@nixpkgs.nixlore.dev>
References: <250813@nixpkgs.nixlore.dev> <250813.patch.3c85be5738e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250813#discussion_r1302490533
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libavif/default.nix b/pkgs/development/libraries/libavif/default.nix
> @@ -68,6 +68,9 @@ stdenv.mkDerivation rec {
>      GDK_PIXBUF_MODULE_FILE=${gdkPixbufModuleFile} \
>      gdk-pixbuf-query-loaders --update-cache
>  
> +  ''
> +  # Cross-compiled gdk-pixbuf doesn't support thumbnailers
> +  + lib.optionalString (stdenv.hostPlatform == stdenv.buildPlatform) ''

I think this should be `buildPlatform.canExecute hostPlatform`.
