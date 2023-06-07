From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lammps: stable_29Oct2020 -> 23Jun2022_update4
Date: Wed, 07 Jun 2023 11:25:57 +0000
Message-ID: <235853.rc1221417108@nixpkgs.nixlore.dev>
In-Reply-To: <235853.rc1220161454@nixpkgs.nixlore.dev>
References: <235853@nixpkgs.nixlore.dev> <235853.rc1220161454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235853#discussion_r1221417108
X-GitHub-Login: doronbehar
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

You are correct, I also experienced this when I added 64 bit support to octave.. Now it should be good.
