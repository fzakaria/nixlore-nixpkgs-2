From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: make usage of luaPackages less confusing
Date: Thu, 13 Oct 2022 11:51:21 +0000
Message-ID: <195732.rc994544024@nixpkgs.nixlore.dev>
In-Reply-To: <195732.rc994002527@nixpkgs.nixlore.dev>
References: <195732@nixpkgs.nixlore.dev> <195732.rc994002527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195732#discussion_r994544024
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -32247,7 +32247,7 @@ with pkgs;
>    };
>  
>    neovimUtils = callPackage ../applications/editors/neovim/utils.nix {
> -    inherit (lua51Packages) buildLuarocksPackage;
> +    lua = lua5_1;

I think it should actually be neovim-unwrapped.lua but it just changes which version of luarocks you are going to use to install the packages so I would rather not change it for now to avoid breakage. What matters  is the version of lua run by neovim, which is actually luajit so perfs are still  the best
