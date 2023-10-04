From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cp2k: enable SIRIUS planewave code and optimisations
Date: Wed, 04 Oct 2023 20:23:19 +0000
Message-ID: <258863.rc1346417634@nixpkgs.nixlore.dev>
In-Reply-To: <258863.patch.dcd7efd1f993@nixpkgs.nixlore.dev>
References: <258863@nixpkgs.nixlore.dev> <258863.patch.dcd7efd1f993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258863#discussion_r1346417634
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/chemistry/cp2k/default.nix b/pkgs/applications/science/chemistry/cp2k/default.nix
> @@ -64,28 +117,58 @@ in stdenv.mkDerivation rec {
> [...]
> +                 ${lib.strings.optionalString (gpuBackend == "rocm") "-D__OFFLOAD_HIP -D__DBCSR_ACC -D__NO_OFFLOAD_PW"}
> +    CFLAGS    = -fopenmp -I${hdf5-fortran}/include -I${gsl}/include
>      FCFLAGS    = \$(DFLAGS) -O2 -ffree-form -ffree-line-length-none \
>                   -ftree-vectorize -funroll-loops -msse2 \
>                   -std=f2008 \
>                   -fopenmp -ftree-vectorize -funroll-loops \
> +                 -I${libint}/include ${lib.optionalString enableElpa "$(pkg-config --variable=fcflags elpa)"} \
> +                 -I${sirius}/include/sirius \

```suggestion
                 -I${lib.getDev sirius}/include/sirius \
```
