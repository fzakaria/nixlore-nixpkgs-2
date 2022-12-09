From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnome.zenity: relax meta.platforms
Date: Fri, 09 Dec 2022 19:17:23 +0000
Message-ID: <205247.rc1044761037@nixpkgs.nixlore.dev>
In-Reply-To: <205247.patch.2aedc956a6b5@nixpkgs.nixlore.dev>
References: <205247@nixpkgs.nixlore.dev> <205247.patch.2aedc956a6b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205247#discussion_r1044761037
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/nfd/default.nix b/pkgs/development/lua-modules/nfd/default.nix
> @@ -25,6 +25,9 @@ buildLuarocksPackage {
>    extraVariables.LUA_LIBDIR = "${lua}/lib";
>    nativeBuildInputs = [ pkg-config ];
>  
> +  buildInputs = [ ]
> +    ++ lib.optionals stdenv.isDarwin [ AppKit ];
> +

Nit: This pattern is a bit odd.
