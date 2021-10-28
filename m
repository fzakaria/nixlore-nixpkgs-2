From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gromacs: 2020.4 -> 2021.3, cuda, mpi cleanups, performance tunings
Date: Thu, 28 Oct 2021 14:45:37 +0000
Message-ID: <143361.rc738469050@nixpkgs.nixlore.dev>
In-Reply-To: <143361.patch.e4d824f4e323@nixpkgs.nixlore.dev>
References: <143361@nixpkgs.nixlore.dev> <143361.patch.e4d824f4e323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143361#discussion_r738469050
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -31197,30 +31197,31 @@ with pkgs;
> [...]
> +  });
> +
> +  gromacsCudaMpi = lowPrio (gromacs.override {
> +    singlePrec = true;
> +    enableMpi = true;
> +    enableCuda = true;
> +    fftw = fftwSinglePrec;
>    });

Are all those aliases used within nixpkgs or are they just added for convenience? Would it hurt to remove one or two?
