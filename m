From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxkbcommon: build with wayland support tools
Date: Mon, 29 Mar 2021 06:13:26 +0000
Message-ID: <117656.rc603034942@nixpkgs.nixlore.dev>
In-Reply-To: <117656.rc602177949@nixpkgs.nixlore.dev>
References: <117656@nixpkgs.nixlore.dev> <117656.rc602177949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117656#discussion_r603034942
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libxkbcommon/default.nix b/pkgs/development/libraries/libxkbcommon/default.nix
> @@ -21,17 +20,15 @@ stdenv.mkDerivation rec {
> [...]
>    outputs = [ "out" "dev" "doc" ];
>  
> -  nativeBuildInputs = [ meson ninja pkg-config yacc doxygen ]
> -    ++ lib.optional withWaylandSupport wayland;
> -  buildInputs = [ xkeyboard_config libxcb libxml2 ]
> -    ++ lib.optionals withWaylandSupport [ wayland wayland-protocols ];
> +  nativeBuildInputs = [ meson ninja pkg-config yacc doxygen ];
> +  buildInputs = [ xkeyboard_config libxcb libxml2 wayland wayland-protocols ];

Reason for asking - I"ll add in a comment here to explain the situation and avoid the next person removing it if it is truly needed.
