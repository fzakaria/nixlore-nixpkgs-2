From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gromacs: 2020.4 -> 2021.3, cuda, mpi cleanups, performance tunings
Date: Thu, 28 Oct 2021 14:44:57 +0000
Message-ID: <143361.rc738468369@nixpkgs.nixlore.dev>
In-Reply-To: <143361.patch.e4d824f4e323@nixpkgs.nixlore.dev>
References: <143361@nixpkgs.nixlore.dev> <143361.patch.e4d824f4e323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143361#discussion_r738468369
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/molecular-dynamics/gromacs/default.nix b/pkgs/applications/science/molecular-dynamics/gromacs/default.nix
> @@ -24,20 +19,32 @@ let
> [...]
> +  buildInputs = [
> +    fftw
> +    perl
> +    hwloc
> +    blas
> +    lapack
> +  ] ++ lib.lists.optional enableMpi mpi
> +    ++ lib.lists.optional enableCuda cudatoolkit

Please use lib.optional everywhere.

Fixed in #143396.
