From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] various cross and gobject-introspection fixes
Date: Mon, 13 Jun 2022 18:56:50 +0000
Message-ID: <177538.rc896038024@nixpkgs.nixlore.dev>
In-Reply-To: <177538.patch.20642e2ab0c2@nixpkgs.nixlore.dev>
References: <177538@nixpkgs.nixlore.dev> <177538.patch.20642e2ab0c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177538#discussion_r896038024
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/json-glib/default.nix b/pkgs/development/libraries/json-glib/default.nix
> @@ -37,22 +36,26 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  mesonFlags = lib.optionals (!withIntrospection) [
> -    "-Dintrospection=disabled"
> -    # gi-docgen relies on introspection data
> -    "-Dgtk_doc=disabled"
> -  ];
> +  postPatch = ''
> +    substituteInPlace doc/meson.build \

Add TODO comment here as well
