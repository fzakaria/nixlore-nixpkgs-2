From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gcc: add common/dependencies.nix
Date: Tue, 07 Feb 2023 18:20:11 +0000
Message-ID: <215156.rc1099038260@nixpkgs.nixlore.dev>
In-Reply-To: <215156.rc1099033998@nixpkgs.nixlore.dev>
References: <215156@nixpkgs.nixlore.dev> <215156.rc1099033998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215156#discussion_r1099038260
X-GitHub-Login: Artturin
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

i tried passing `@args` but https://nixos.org/manual/nix/stable/language/constructs.html?highlight=%40args#functions

![image](https://user-images.githubusercontent.com/56650223/217331760-78a8ab24-3e65-493b-b2df-f42d7051ebd0.png)


EDIT
some nix issues i found https://github.com/NixOS/nix/issues/1185 https://github.com/NixOS/nix/issues/745
