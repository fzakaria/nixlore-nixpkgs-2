From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Various cross improvements
Date: Fri, 22 Oct 2021 05:53:18 +0000
Message-ID: <142415.rc734252666@nixpkgs.nixlore.dev>
In-Reply-To: <142415.rc734248625@nixpkgs.nixlore.dev>
References: <142415@nixpkgs.nixlore.dev> <142415.rc734248625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142415#discussion_r734252666
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/librsvg/default.nix b/pkgs/development/libraries/librsvg/default.nix
> @@ -106,6 +106,9 @@ stdenv.mkDerivation rec {
>      # Fix thumbnailer path
>      sed -e "s#@bindir@\(/gdk-pixbuf-thumbnailer\)#${gdk-pixbuf}/bin\1#g" \
>          -i gdk-pixbuf-loader/librsvg.thumbnailer.in
> +
> +    # 'error: linker `cc` not found' when cross-compiling
> +    export RUSTFLAGS="-Clinker=$CC"

Tracker is the package it errors on 

They have a disable introspection meson option but the python still wants gi 

https://gitlab.gnome.org/GNOME/tracker/-/blob/master/meson_options.txt
