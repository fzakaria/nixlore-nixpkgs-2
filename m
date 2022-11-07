From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mudlet: 4.15.1 -> 4.16.0
Date: Mon, 07 Nov 2022 17:21:14 +0000
Message-ID: <199944.rc1015700263@nixpkgs.nixlore.dev>
In-Reply-To: <199944.patch.ae5ed8ce226d@nixpkgs.nixlore.dev>
References: <199944@nixpkgs.nixlore.dev> <199944.patch.ae5ed8ce226d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199944#discussion_r1015700263
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/mudlet/default.nix b/pkgs/games/mudlet/default.nix
> @@ -18,24 +18,48 @@
> [...]
>  
>  let
> -  luaEnv = lua.withPackages(ps: with ps; [
> -    luazip luafilesystem lrexlib-pcre luasql-sqlite3 lua-yajl luautf8
> +  overrideLua =
> +    let
> +      packageOverrides = self: super: {
> +        # luasql-sqlite3 2.6.0-1 broke compatibility with lua 5.1.

Is there an upstream issue which we could reference here?
