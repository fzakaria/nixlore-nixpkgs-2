From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gromacs: 2020.4 -> 2021.3, cuda, mpi cleanups, performance tunings
Date: Thu, 28 Oct 2021 12:37:10 +0000
Message-ID: <143361.rc738345717@nixpkgs.nixlore.dev>
In-Reply-To: <143361.rc738326948@nixpkgs.nixlore.dev>
References: <143361@nixpkgs.nixlore.dev> <143361.rc738326948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143361#discussion_r738345717
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -31197,30 +31197,37 @@ with pkgs;
> [...]
>  
>    gromacsDouble = lowPrio (gromacs.override {
>      singlePrec = false;
> -    mpiEnabled = false;
> +    mpi = null;
>      fftw = fftw;
> -    cmake = cmakeCurses;
> +    cudatoolkit = null;

Ah OK, yes that may be also the reason why the preferred pattern is to use `enableCuda` (or `enableMpi`), instead of working with `null` packages.
