From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gromacs: 2020.4 -> 2021.3, cuda, mpi cleanups, performance tunings
Date: Thu, 28 Oct 2021 12:32:53 +0000
Message-ID: <143361.rc738342420@nixpkgs.nixlore.dev>
In-Reply-To: <143361.rc738326948@nixpkgs.nixlore.dev>
References: <143361@nixpkgs.nixlore.dev> <143361.rc738326948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143361#discussion_r738342420
X-GitHub-Login: sheepforce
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

If I remove this line, it attempts to build with the cudatoolkit and CUDA support. I think this is required due to the mechanism of `callPackage` which will pass in cudatoolkit as not `null`. `cudatoolkit ? null` in gromac's `default.nix` is therefore already overridden.
