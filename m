From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atk: support cross-compilation by disabling introspection
Date: Fri, 21 May 2021 20:54:03 +0000
Message-ID: <123923.rc637227129@nixpkgs.nixlore.dev>
In-Reply-To: <123923.patch.25c0253f00e7@nixpkgs.nixlore.dev>
References: <123923@nixpkgs.nixlore.dev> <123923.patch.25c0253f00e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123923#discussion_r637227129
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/atk/default.nix b/pkgs/development/libraries/atk/default.nix
> @@ -18,7 +19,8 @@ stdenv.mkDerivation rec {
>    outputs = [ "out" "dev" ];
>  
>    nativeBuildInputs = [ meson ninja pkg-config gettext gobject-introspection glib ]
> -    ++ lib.optional stdenv.hostPlatform.isDarwin fixDarwinDylibNames;
> +    ++ lib.optional stdenv.hostPlatform.isDarwin fixDarwinDylibNames
> +    ++ lib.optional withIntrospection gobject-introspection;

Isn't it included unconditionally in the default list above??
