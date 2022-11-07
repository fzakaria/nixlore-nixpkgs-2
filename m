From: "cpu" <cpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mudlet: 4.15.1 -> 4.16.0
Date: Mon, 07 Nov 2022 17:40:43 +0000
Message-ID: <199944.rc1015719300@nixpkgs.nixlore.dev>
In-Reply-To: <199944.rc1015700263@nixpkgs.nixlore.dev>
References: <199944@nixpkgs.nixlore.dev> <199944.rc1015700263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199944#discussion_r1015719300
X-GitHub-Login: cpu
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

Yup! I filed one this morning: https://github.com/lunarmodules/luasql/issues/147

I updated the comment with a reference to that issue, and reworded slightly to clarify that it's not the upstream 2.6.0-1 release that broke compat. The problem is in the unreleased master branch.

Confusingly the `generated-packages.nix` entry for `luasql-mysqlite3` versions itself 2.6.0-1 but pins a commit that's newer than the release tag, so we require the override in this branch: https://github.com/NixOS/nixpkgs/blob/4d819f7910d2ad8ca7f2e87c0328d3c4541785bf/pkgs/development/lua-modules/generated-packages.nix#L2174-L2185
