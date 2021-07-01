From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] petsc: refactor using mpi and p4est
Date: Thu, 01 Jul 2021 11:12:21 +0000
Message-ID: <128856.rc662197705@nixpkgs.nixlore.dev>
In-Reply-To: <128856.patch.cf4b4bdbeafd@nixpkgs.nixlore.dev>
References: <128856@nixpkgs.nixlore.dev> <128856.patch.cf4b4bdbeafd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128856#discussion_r662197705
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/petsc/default.nix b/pkgs/development/libraries/science/math/petsc/default.nix
> @@ -30,23 +53,35 @@ stdenv.mkDerivation rec {
> [...]
>      configureFlagsArray=(
>        $configureFlagsArray
> -      "--CC=$CC"
> -      "--with-cxx=$CXX"
> -      "--with-fc=$FC"
> -      "--with-mpi=0"
> +      ${if !mpiSupport then ''
> +        "--CC=$CC"

Is it necessary to set `CC` etc. in the non-mpi case?
