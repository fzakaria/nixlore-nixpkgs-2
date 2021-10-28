From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gromacs: 2020.4 -> 2021.3, cuda, mpi cleanups, performance tunings
Date: Thu, 28 Oct 2021 12:11:48 +0000
Message-ID: <143361.rc738326052@nixpkgs.nixlore.dev>
In-Reply-To: <143361.patch.e4d824f4e323@nixpkgs.nixlore.dev>
References: <143361@nixpkgs.nixlore.dev> <143361.patch.e4d824f4e323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143361#discussion_r738326052
X-GitHub-Login: markuskowa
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

I am not sure if we can build Cuda in upstream nixpkgs due to license restrictions (or has that been resolved?).
