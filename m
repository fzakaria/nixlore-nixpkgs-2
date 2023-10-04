From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cp2k: enable SIRIUS planewave code and optimisations
Date: Wed, 04 Oct 2023 20:21:07 +0000
Message-ID: <258863.rc1346415497@nixpkgs.nixlore.dev>
In-Reply-To: <258863.patch.dcd7efd1f993@nixpkgs.nixlore.dev>
References: <258863@nixpkgs.nixlore.dev> <258863.patch.dcd7efd1f993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258863#discussion_r1346415497
X-GitHub-Login: markuskowa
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

This seem very specific. Is there a reason for this combo? Does it apply to rocm, CUDA, or both?
