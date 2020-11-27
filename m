From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Gromacs: fix SIMD flags, and OpenMP
Date: Fri, 27 Nov 2020 10:47:48 +0000
Message-ID: <105133.rc531525421@nixpkgs.nixlore.dev>
In-Reply-To: <105133.patch.58e1666a58af@nixpkgs.nixlore.dev>
References: <105133@nixpkgs.nixlore.dev> <105133.patch.58e1666a58af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105133#discussion_r531525421
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/molecular-dynamics/gromacs/default.nix b/pkgs/applications/science/molecular-dynamics/gromacs/default.nix
> @@ -1,11 +1,13 @@
> [...]
> -, mpiEnabled ? false
> +, hwloc
>  , fftw
>  , openmpi
>  , perl
> +, singlePrec ? true
> +, mpiEnabled ? false
> +, cpuAcceleration ? "SSE4.1"

Do you know which possibilities this string can have? If only one is possible maybe it should be a bool.
