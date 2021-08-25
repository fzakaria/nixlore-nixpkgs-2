From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] LuaJIT: bump, fix issue with `pcall` on `aarch64-darwin`
Date: Wed, 25 Aug 2021 17:15:04 +0000
Message-ID: <135672.rc695952778@nixpkgs.nixlore.dev>
In-Reply-To: <135672.patch.9634784777d4@nixpkgs.nixlore.dev>
References: <135672@nixpkgs.nixlore.dev> <135672.patch.9634784777d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135672#discussion_r695952778
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/luajit/default.nix b/pkgs/development/interpreters/luajit/default.nix
> @@ -51,6 +51,10 @@ stdenv.mkDerivation rec {
>  
>    luaversion = "5.1";
>  
> +  # Fix for pcall on aarch64-darwin.
> +  # Upstream issue: https://github.com/LuaJIT/LuaJIT/issues/698
> +  patches = lib.optional (stdenv.hostPlatform.system == "aarch64-darwin") [ ./aarch64-darwin-disable-unwind-external.patch ];
> +

Nit: either use `optionals` or not a list.
