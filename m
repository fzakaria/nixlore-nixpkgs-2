From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lammps: stable_29Oct2020 -> 23Jun2022_update4
Date: Tue, 06 Jun 2023 18:58:21 +0000
Message-ID: <235853.rc1220161454@nixpkgs.nixlore.dev>
In-Reply-To: <235853.patch.9c992236665b@nixpkgs.nixlore.dev>
References: <235853@nixpkgs.nixlore.dev> <235853.patch.9c992236665b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235853#discussion_r1220161454
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/molecular-dynamics/lammps/default.nix b/pkgs/applications/science/molecular-dynamics/lammps/default.nix
> @@ -62,6 +89,7 @@ stdenv.mkDerivation rec {
>      homepage = "https://lammps.sandia.gov";
>      license = licenses.gpl2Plus;
>      platforms = platforms.linux;
> -    maintainers = [ maintainers.costrouc ];
> +    broken = (blas.isILP64 != lapack.isILP64);

This only takes care that both are the same. However, the package most likely does not run if BLAS and LAPACK are provided as `ILP64` (usually segfaults at runtime). Packages that can handle both, need to have some kind of configure option to indicate to the build system which one should be used (see for example https://github.com/NixOS/nixpkgs/blob/d29e6a52554718691c8b5b0f16d68fad20c3110b/pkgs/applications/science/chemistry/nwchem/default.nix#L133).
