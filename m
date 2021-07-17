From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] totem-pl-parser: support cross-compilation
Date: Sat, 17 Jul 2021 22:35:01 +0000
Message-ID: <130479.rc671751437@nixpkgs.nixlore.dev>
In-Reply-To: <130479.patch.befc0c04c2b6@nixpkgs.nixlore.dev>
References: <130479@nixpkgs.nixlore.dev> <130479.patch.befc0c04c2b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130479#discussion_r671751437
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/totem-pl-parser/default.nix b/pkgs/development/libraries/totem-pl-parser/default.nix
> @@ -16,8 +16,16 @@ stdenv.mkDerivation rec {
>      };
>    };
>  
> -  nativeBuildInputs = [ meson ninja pkg-config gettext gobject-introspection ];
> -  buildInputs = [ libxml2 ];
> +  strictDeps = true;
> +  nativeBuildInputs = [ meson ninja pkg-config gettext glib ];
> +  buildInputs = [ libxml2 glib ]

Can you explain why we suddenly need glib?
