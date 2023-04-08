From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goffice: fix cross
Date: Sat, 08 Apr 2023 20:38:34 +0000
Message-ID: <225332.rc1161155544@nixpkgs.nixlore.dev>
In-Reply-To: <225332.patch.e9bba1da96d6@nixpkgs.nixlore.dev>
References: <225332@nixpkgs.nixlore.dev> <225332.patch.e9bba1da96d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225332#discussion_r1161155544
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/goffice/default.nix b/pkgs/development/libraries/goffice/default.nix
> @@ -12,7 +15,10 @@ stdenv.mkDerivation rec {
>      sha256 = "FqIhGRhVpqbA0Gse+OSBzz9SBBplTsltNYFwRboama8=";
>    };
>  
> -  nativeBuildInputs = [ pkg-config intltool ];
> +  nativeBuildInputs = [
> +    pkg-config intltool autoreconfHook gtk-doc
> +    (lib.getDev glib)  # for glib-genmarshal

dev is chosen by default
