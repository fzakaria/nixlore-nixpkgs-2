From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cp2k: enable SIRIUS planewave code and optimisations
Date: Thu, 05 Oct 2023 08:36:32 +0000
Message-ID: <258863.rc1347023036@nixpkgs.nixlore.dev>
In-Reply-To: <258863.rc1346415497@nixpkgs.nixlore.dev>
References: <258863@nixpkgs.nixlore.dev> <258863.rc1346415497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258863#discussion_r1347023036
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/chemistry/cp2k/default.nix b/pkgs/applications/science/chemistry/cp2k/default.nix
> @@ -1,15 +1,59 @@
> [...]
> +, spfft
>  , enableElpa ? false
>  , elpa
> -} :
> +, gpuBackend ? "none"
> +, cudaPackages
> +, gpuVersion ? "Mi100"
> +, gpuArch ? "gfx908"

It is, yes. `gpuVersion` applies to both Cuda and ROCM, `gpuArch` only to ROCM. The reason for this specific combination is merely the CP2K documentation, where this is the example and it is stated that this is the combination on which the ROCM things were developed and tested. Others are possible and specific to what ROCM supports.

For CUDA, at least the gpuVersion would need to be changed to, e.g. `P100`. The CP2K docs have an incomplete list.
