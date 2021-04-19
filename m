From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lua: support non-Darwin non-Linux OSes; clean up
Date: Mon, 19 Apr 2021 15:57:40 +0000
Message-ID: <119860.rc615974223@nixpkgs.nixlore.dev>
In-Reply-To: <119860.patch.25d4f0d334ef@nixpkgs.nixlore.dev>
References: <119860@nixpkgs.nixlore.dev> <119860.patch.25d4f0d334ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119860#discussion_r615974223
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/lua-5/interpreter.nix b/pkgs/development/interpreters/lua-5/interpreter.nix
> @@ -29,28 +38,30 @@ self = stdenv.mkDerivation rec {
>  
>    inherit patches;
>  
> +  postPatch = lib.optionalString (!stdenv.isDarwin) ''
> +    sed -e '1s/^/LUA_SO = liblua.so/' \
> +        -e 's/ALL_T *= */&$(LUA_SO) /' \
> +        -i src/Makefile
> +    cat ${./lua-dso.make} >> src/Makefile

A comment here wouldn't hurt.
