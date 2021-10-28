From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gromacs: 2020.4 -> 2021.3, cuda, mpi cleanups, performance tunings
Date: Thu, 28 Oct 2021 12:28:06 +0000
Message-ID: <143361.rc738338404@nixpkgs.nixlore.dev>
In-Reply-To: <143361.rc738326052@nixpkgs.nixlore.dev>
References: <143361@nixpkgs.nixlore.dev> <143361.rc738326052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143361#discussion_r738338404
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -31197,30 +31197,37 @@ with pkgs;
> [...]
> -    mpiEnabled = true;
> +    mpi = mpi;
>      fftw = fftw;
> -    cmake = cmakeCurses;
> +    cudatoolkit = null;
> +  });
> +
> +  gromacsCudaMpi = lowPrio (gromacs.override {

Is this really a problem? I mean is the Hydra forced to build and cache it? Will defining it force the build? If not it is just a conventient alias to have and I would keep it.
MKL and the Cudatoolkit themselves are also part of allpackages and are simply not distributed by the cache?
