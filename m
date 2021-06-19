From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lua: support static only builds
Date: Sat, 19 Jun 2021 21:03:31 +0000
Message-ID: <127425.rc654839993@nixpkgs.nixlore.dev>
In-Reply-To: <127425.patch.8f8b8d5000e3@nixpkgs.nixlore.dev>
References: <127425@nixpkgs.nixlore.dev> <127425.patch.8f8b8d5000e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127425#discussion_r654839993
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/lua-5/interpreter.nix b/pkgs/development/interpreters/lua-5/interpreter.nix
> @@ -66,7 +72,8 @@ self = stdenv.mkDerivation rec {
>      makeFlagsArray+=(${lib.optionalString stdenv.isDarwin "CC=\"$CC\""}${lib.optionalString (stdenv.buildPlatform != stdenv.hostPlatform) " 'AR=${stdenv.cc.targetPrefix}ar rcu'"})
>  
>      installFlagsArray=( TO_BIN="lua luac" INSTALL_DATA='cp -d' \
> -      TO_LIB="${if stdenv.isDarwin then "liblua.${version}.dylib" else "liblua.a liblua.so liblua.so.${luaversion} liblua.so.${version}"}" )
> +      TO_LIB="${if stdenv.isDarwin then "liblua.${version}.dylib"
> +                else ("liblua.a" + (if (!staticOnly) then " liblua.so liblua.so.${luaversion} liblua.so.${version}" else ""))}" )

```suggestion
      TO_LIB="${if stdenv.isDarwin then "liblua.${version}.dylib"
                else ("liblua.a" + lib.optionalString (!staticOnly) " liblua.so liblua.so.${luaversion} liblua.so.${version}")}" )
```
