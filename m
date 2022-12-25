From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] luaPlugins.lua-resty-lrucache: init at 0.13; luaPlugins.lua-resty-core: init at 0.1.24
Date: Sun, 25 Dec 2022 23:26:50 +0000
Message-ID: <206813.rc1057008516@nixpkgs.nixlore.dev>
In-Reply-To: <206813.rc1052313962@nixpkgs.nixlore.dev>
References: <206813@nixpkgs.nixlore.dev> <206813.rc1052313962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206813#discussion_r1057008516
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix
> @@ -59,6 +59,46 @@ in
>    # a fork of luarocks used to generate nix lua derivations from rockspecs
>    luarocks-nix = callPackage ../development/tools/misc/luarocks/luarocks-nix.nix { };
>  
> + lua-resty-core = callPackage ({ fetchFromGitHub }: buildLuaPackage rec {

you can use rockspecs from the repo too. The issue is that the repo doesn't contain any rockspec. One can pass an alternative rockspec but it would be easier for everyone if https://github.com/openresty/lua-resty-lrucache/pull/42 could be merged. Maybe nudge the maintainers and ask for an update on luarocks.org while at it ?
