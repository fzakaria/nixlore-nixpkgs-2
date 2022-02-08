From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Mudlet: Update package and revert breaking change
Date: Tue, 08 Feb 2022 20:07:26 +0000
Message-ID: <152258.c1033014429@nixpkgs.nixlore.dev>
In-Reply-To: <152258@nixpkgs.nixlore.dev>
References: <152258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152258#issuecomment-1033014429
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to avoid the hardcoding of path like "{luaEnv}/lib/lua/${lua.luaversion}/" in 
```
      --set LUA_CPATH "${luaEnv}/lib/lua/${lua.luaversion}/?.so" \
      --prefix LUA_PATH : "$NIX_LUA_PATH" \
````
with wrapLuaProgram but it may be broken + until we have declarative wrappers , the successive usage of two wrapper is ugly and so this is fine for me. Also sorry to have broken the package.
