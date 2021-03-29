From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxkbcommon: build with wayland support tools
Date: Mon, 29 Mar 2021 10:43:59 +0000
Message-ID: <117656.rc603190979@nixpkgs.nixlore.dev>
In-Reply-To: <117656.rc602177949@nixpkgs.nixlore.dev>
References: <117656@nixpkgs.nixlore.dev> <117656.rc602177949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117656#discussion_r603190979
X-GitHub-Login: primeos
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

> Everything builds fine here without nativeBuildInputs

That's an unfortunate issue for backward compatibility / legacy reasons (`buildInputs` will be added to `PATH` but that shouldn't be the case). See also https://nixos.org/manual/nixpkgs/unstable/#variables-specifying-dependencies, etc.

> How would you reproduce the problem?

E.g. by building `pkgsCross.aarch64-multiplatform.libxkbcommon`.

> Reason for asking - I"ll add in a comment here to explain the situation and avoid the next person removing it if it is truly needed.

It shouldn't require a comment, this is the case for most(?) packages that depend on Wayland (plus a lot of other packages).
