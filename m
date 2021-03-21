From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] GNOME 40 fixups
Date: Sun, 21 Mar 2021 13:03:24 +0000
Message-ID: <117115.rc598276589@nixpkgs.nixlore.dev>
In-Reply-To: <117115.rc598276236@nixpkgs.nixlore.dev>
References: <117115@nixpkgs.nixlore.dev> <117115.rc598276236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117115#discussion_r598276589
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgudev/default.nix b/pkgs/development/libraries/libgudev/default.nix
> @@ -18,11 +21,11 @@ stdenv.mkDerivation rec {
>      sha256 = "094mgjmwgsgqrr1i0vd20ynvlkihvs3vgbmpbrhswjsrdp86j0z5";
>    };
>  
> -  nativeBuildInputs = [ pkg-config gobject-introspection ];
> -  buildInputs = [ udev glib ];
> +  nativeBuildInputs = [ pkg-config gobject-introspection meson ninja ];
> +  buildInputs = [ udev glib vala ];

meson was complaining about needing the a runtime dep (`vapigen`, rather than vala as a whole) so I wasn't sure. I'll fix it up.
