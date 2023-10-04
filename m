From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cp2k: enable SIRIUS planewave code and optimisations
Date: Wed, 04 Oct 2023 20:28:40 +0000
Message-ID: <258863.rc1346422932@nixpkgs.nixlore.dev>
In-Reply-To: <258863.r1658419087@nixpkgs.nixlore.dev>
References: <258863@nixpkgs.nixlore.dev> <258863.r1658419087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258863#discussion_r1346422932
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/chemistry/sirius/default.nix b/pkgs/development/libraries/science/chemistry/sirius/default.nix
> @@ -0,0 +1,116 @@
> [...]
> +
> +  doCheck = true;
> +
> +  # Can not run parallel checks generally as it requires exactly multiples of 4 MPI ranks
> +  checkPhase = ''
> +    runHook preCheck
> +
> +    export OMP_NUM_THREADS=2

This is set the `mpiCheckPhaseHook`
```suggestion
```
