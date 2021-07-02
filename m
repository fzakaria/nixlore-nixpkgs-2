From: "cburstedde" <cburstedde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] petsc: refactor using mpi and p4est
Date: Fri, 02 Jul 2021 09:55:53 +0000
Message-ID: <128856.rc662892642@nixpkgs.nixlore.dev>
In-Reply-To: <128856.rc662197705@nixpkgs.nixlore.dev>
References: <128856@nixpkgs.nixlore.dev> <128856.rc662197705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128856#discussion_r662892642
X-GitHub-Login: cburstedde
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

Seems to be working! The --with-mpi=0 is required though.
