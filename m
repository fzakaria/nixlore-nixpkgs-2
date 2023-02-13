From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gcc: add common/dependencies.nix
Date: Mon, 13 Feb 2023 08:19:07 +0000
Message-ID: <215156.rc1104122909@nixpkgs.nixlore.dev>
In-Reply-To: <215156.rc1099033998@nixpkgs.nixlore.dev>
References: <215156@nixpkgs.nixlore.dev> <215156.rc1099033998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215156#discussion_r1104122909
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/9/default.nix b/pkgs/development/compilers/gcc/9/default.nix
> @@ -158,34 +158,31 @@ stdenv.mkDerivation ({
> [...]
> -  buildInputs = [
> -    gmp mpfr libmpc
> -    targetPackages.stdenv.cc.bintools # For linking code at run-time
> -  ] ++ (optional (isl != null) isl)
> -    ++ (optional (zlib != null) zlib)
> +  inherit (import ../common/dependencies.nix {
> +    inherit
> +      lib

I think the right way to do this is `lib.newScope`.
