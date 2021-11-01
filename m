From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtk3: restore x11 support on darwin
Date: Mon, 01 Nov 2021 15:39:09 +0000
Message-ID: <132239.rc740311399@nixpkgs.nixlore.dev>
In-Reply-To: <132239.rc740293130@nixpkgs.nixlore.dev>
References: <132239@nixpkgs.nixlore.dev> <132239.rc740293130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132239#discussion_r740311399
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtk/3.x.nix b/pkgs/development/libraries/gtk/3.x.nix
> @@ -159,6 +161,9 @@ stdenv.mkDerivation rec {
>    NIX_CFLAGS_COMPILE = "-DG_ENABLE_DEBUG -DG_DISABLE_CAST_CHECKS";
>  
>    postPatch = ''
> +    # See https://github.com/NixOS/nixpkgs/issues/132259
> +    sed -i "0,/x11_enabled = false/s///" meson.build

alright. substituteInPlace will also remove the flag for windows but that probably wont matter https://gitlab.gnome.org/GNOME/gtk/-/blob/gtk-3-24/meson.build#L164
