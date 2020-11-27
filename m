From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Gromacs: fix SIMD flags, and OpenMP
Date: Fri, 27 Nov 2020 10:52:51 +0000
Message-ID: <105133.rc531528045@nixpkgs.nixlore.dev>
In-Reply-To: <105133.rc531525421@nixpkgs.nixlore.dev>
References: <105133@nixpkgs.nixlore.dev> <105133.rc531525421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105133#discussion_r531528045
X-GitHub-Login: markuskowa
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

It let's you choose the level SIMD acceleration. According to the cmake file the following values are possible:
```
AUTO None SSE2 SSE4.1 AVX_128_FMA AVX_256 AVX2_256 AVX2_128 AVX_512 AVX_512_KNL MIC ARM_NEON ARM_NEON_ASIMD IBM_VMX IBM_VSX Sparc64_HPC_ACE Reference
```
