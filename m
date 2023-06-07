From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lammps: stable_29Oct2020 -> 23Jun2022_update4
Date: Wed, 07 Jun 2023 13:41:47 +0000
Message-ID: <235853.rc1221625385@nixpkgs.nixlore.dev>
In-Reply-To: <235853.patch.9c992236665b@nixpkgs.nixlore.dev>
References: <235853@nixpkgs.nixlore.dev> <235853.patch.9c992236665b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235853#discussion_r1221625385
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/molecular-dynamics/lammps/default.nix b/pkgs/applications/science/molecular-dynamics/lammps/default.nix
> @@ -62,6 +89,10 @@ stdenv.mkDerivation rec {
>      homepage = "https://lammps.sandia.gov";
>      license = licenses.gpl2Plus;
>      platforms = platforms.linux;
> -    maintainers = [ maintainers.costrouc ];
> +    # compiling lammps with 64 bit support blas and lapack might cause runtime
> +    # segfaults. In anycase both blas and lapack should have the same #bits
> +    # support.
> +    broken = (!blas.isILP64 && !lapack.isILP64);

```suggestion
    broken = (blas.isILP64 && lapack.isILP64);
```
