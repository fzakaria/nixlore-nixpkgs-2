From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] LuaJIT: bump, fix issue with `pcall` on `aarch64-darwin`
Date: Mon, 20 Sep 2021 06:47:30 +0000
Message-ID: <135672.rc711910668@nixpkgs.nixlore.dev>
In-Reply-To: <135672.rc711810904@nixpkgs.nixlore.dev>
References: <135672@nixpkgs.nixlore.dev> <135672.rc711810904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135672#discussion_r711910668
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/luajit/default.nix b/pkgs/development/interpreters/luajit/default.nix
> @@ -94,16 +103,16 @@ stdenv.mkDerivation rec {
> [...]
>    meta = with lib; {
>      description = "High-performance JIT compiler for Lua 5.1";
> -    homepage    = "http://luajit.org";
> -    license     = licenses.mit;
> -    platforms   = platforms.linux ++ platforms.darwin;
> +    homepage = "http://luajit.org";
> +    license = licenses.mit;
> +    platforms = platforms.linux ++ platforms.darwin;

Even `all` I suppose... at least the support upstream is very wide: https://luajit.org/luajit.html
But for Hydra this won't do any change, as we only have linux and darwin there (currently).
