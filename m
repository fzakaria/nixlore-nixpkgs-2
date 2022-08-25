From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] lua-packages.nix: use makeScopeWithSplicing
Date: Thu, 25 Aug 2022 10:27:19 +0000
Message-ID: <187934.rc954792561@nixpkgs.nixlore.dev>
In-Reply-To: <187934.patch.39571bd6fa6d@nixpkgs.nixlore.dev>
References: <187934@nixpkgs.nixlore.dev> <187934.patch.39571bd6fa6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187934#discussion_r954792561
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix
> @@ -1,76 +1,64 @@
> [...]
>  {
> +
> +  # Dont take luaPackages from "global" pkgs scope to avoid mixing lua versions
> +  luaPackages = self;
> +
>    # helper functions for dealing with LUA_PATH and LUA_CPATH
> -  lib = luaLib;
> +  inherit luaLib;

Good change. Shadowing lib is not great.
