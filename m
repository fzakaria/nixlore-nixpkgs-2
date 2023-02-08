From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libptytty: fix cross compilation, musl (dynamic), static
Date: Wed, 08 Feb 2023 00:50:06 +0000
Message-ID: <214929.rc1099491384@nixpkgs.nixlore.dev>
In-Reply-To: <214929.patch.476d2bc651b7@nixpkgs.nixlore.dev>
References: <214929@nixpkgs.nixlore.dev> <214929.patch.476d2bc651b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214929#discussion_r1099491384
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libptytty/default.nix b/pkgs/development/libraries/libptytty/default.nix
> @@ -15,12 +21,24 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ cmake ];
>  
> +  cmakeFlags = lib.optional isStatic [ "-DBUILD_SHARED_LIBS=OFF" ]
> +    ++ lib.optional (isCross || isStatic) "-DTTY_GID_SUPPORT=OFF"
> +    # Musl lacks UTMP/WTMP built-in support
> +    ++ lib.optional isMusl [

These should be `lib.optionals`
```
nix-repl> :p lib.optional true [ "foo" ]
[ [ "foo" ] ]

nix-repl> :p lib.optionals true [ "foo" ]
[ "foo" ]
```
