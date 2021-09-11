From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Various lua changes/cleanup
Date: Sat, 11 Sep 2021 22:49:21 +0000
Message-ID: <136615.rc706700564@nixpkgs.nixlore.dev>
In-Reply-To: <136615.patch.88842910b52c@nixpkgs.nixlore.dev>
References: <136615@nixpkgs.nixlore.dev> <136615.patch.88842910b52c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136615#discussion_r706700564
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/luajit/default.nix b/pkgs/development/interpreters/luajit/default.nix
> @@ -62,6 +62,15 @@ stdenv.mkDerivation rec {
> [...]
> +    {
> +      echo -e '
> +        #undef  LUA_PATH_DEFAULT
> +        #define LUA_PATH_DEFAULT "./share/lua/${luaversion}/?.lua;./?.lua;./?/init.lua"
> +        #undef  LUA_CPATH_DEFAULT
> +        #define LUA_CPATH_DEFAULT "./lib/lua/${luaversion}/?.so;./?.so;./lib/lua/${luaversion}/loadall.so"
> +      '
> +    } >> src/luaconf.h

```suggestion
    echo -e '
      #undef  LUA_PATH_DEFAULT
      #define LUA_PATH_DEFAULT "./share/lua/${luaversion}/?.lua;./?.lua;./?/init.lua"
      #undef  LUA_CPATH_DEFAULT
      #define LUA_CPATH_DEFAULT "./lib/lua/${luaversion}/?.so;./?.so;./lib/lua/${luaversion}/loadall.so"
    ' >> src/luaconf.h
```
