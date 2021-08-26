From: "lblasc" <lblasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] LuaJIT: bump, fix issue with `pcall` on `aarch64-darwin`
Date: Thu, 26 Aug 2021 10:15:37 +0000
Message-ID: <135672.rc696492661@nixpkgs.nixlore.dev>
In-Reply-To: <135672.rc696488718@nixpkgs.nixlore.dev>
References: <135672@nixpkgs.nixlore.dev> <135672.rc696488718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135672#discussion_r696492661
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

`default.nix` is evaled by luajit_2_0 (`2.0.nix`) where this patch won't apply, v2.0 doesn't support arm64 anyway so this condition cowers it nicely.
