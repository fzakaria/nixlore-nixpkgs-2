From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gcc: add common/dependencies.nix
Date: Tue, 07 Feb 2023 18:16:03 +0000
Message-ID: <215156.rc1099033998@nixpkgs.nixlore.dev>
In-Reply-To: <215156.patch.951c2fb2ddc7@nixpkgs.nixlore.dev>
References: <215156@nixpkgs.nixlore.dev> <215156.patch.951c2fb2ddc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215156#discussion_r1099033998
X-GitHub-Login: SuperSandro2000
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

Naive question: can we also arredicate this inherit list?
