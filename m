From: "lblasc" <lblasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] LuaJIT: bump, fix issue with `pcall` on `aarch64-darwin`
Date: Mon, 20 Sep 2021 06:57:54 +0000
Message-ID: <135672.rc711915258@nixpkgs.nixlore.dev>
In-Reply-To: <135672.rc696488718@nixpkgs.nixlore.dev>
References: <135672@nixpkgs.nixlore.dev> <135672.rc696488718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135672#discussion_r711915258
X-GitHub-Login: lblasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/luajit/default.nix b/pkgs/development/interpreters/luajit/default.nix
> @@ -26,28 +27,34 @@ assert enableJITDebugModule -> enableJIT;
> [...]
> +    inherit sha256 rev;
>    };
>  
>    luaversion = "5.1";
>  
> +  # Fix for pcall on aarch64-darwin.
> +  # Upstream issue: https://github.com/LuaJIT/LuaJIT/issues/698
> +  patches = lib.optionals (stdenv.hostPlatform.system == "aarch64-darwin") [ ./aarch64-darwin-disable-unwind-external.patch ];

I agree, for now I think this is the most elegant way I can think of to only patch 2.1 version without braking 2.0.
In next update I will remove this patch, upstream included it https://github.com/LuaJIT/LuaJIT/commit/27ee3bcd79b12a0c71f00427ee1a2e486c684486
