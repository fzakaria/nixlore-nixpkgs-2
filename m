From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] various cross and gobject-introspection fixes
Date: Thu, 14 Jul 2022 11:16:06 +0000
Message-ID: <177538.rc921040871@nixpkgs.nixlore.dev>
In-Reply-To: <177538.rc896039444@nixpkgs.nixlore.dev>
References: <177538@nixpkgs.nixlore.dev> <177538.rc896039444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177538#discussion_r921040871
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/atk/default.nix b/pkgs/development/libraries/atk/default.nix
> @@ -39,15 +39,13 @@ stdenv.mkDerivation rec {
>      fixDarwinDylibNames
>    ];
>  
> +  buildInputs = [ gobject-introspection ];

Investigating [some more](https://matrix.to/#/!ayCRiZriCVtuCUpeLp:nixos.org/$Xc4okxjWgJlji4YTDAka1Hsxqb9gzKKtA9wgRhiJ2_4?via=matrix.org&via=matrix.ciphernetics.nl), it appears to be Meson’s fault again:

As far as I can tell the `--extra-library=girepository-1.0` comes from [this line](https://github.com/mesonbuild/meson/blob/5851c133a0d336c2f7cef2f7d155e30f9fcc5d9a/mesonbuild/modules/gnome.py#L1130) and that only appears to be needed for [using gobject-introspection as meson subproject](https://github.com/mesonbuild/meson/commit/707d3a2e20611466fcb6a8af7a977e5c3c989c25). Though I do not see why even subproject would need introducing that dependency to gir itself (maybe it is just to track rebuilds? but then it should not contaminate the `g-ir-scanner` flags!)
