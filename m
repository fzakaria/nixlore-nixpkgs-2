From: "twesterhout" <twesterhout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] halide: 15.0.1 -> 16.0.0
Date: Mon, 06 Nov 2023 17:06:00 +0000
Message-ID: <250545.rc1383676411@nixpkgs.nixlore.dev>
In-Reply-To: <250545.rc1382135774@nixpkgs.nixlore.dev>
References: <250545@nixpkgs.nixlore.dev> <250545.rc1382135774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250545#discussion_r1383676411
X-GitHub-Login: twesterhout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/halide/default.nix b/pkgs/development/compilers/halide/default.nix
> @@ -18,25 +18,62 @@ assert blas.implementation == "openblas" && lapack.implementation == "openblas";
> [...]
> +  # parallelism for remote builders
> +  ctestArgs = "--output-on-failure -E 'mullapudi2016_fibonacci'";
> +  checkPhase = ''
> +    runHook preCheck
> +    ctest ${ctestArgs}
> +    runHook postCheck
> +  '';
> +

Thanks for the suggestion @OPNA2608. `checkFlags` didn't quite work, but I got it to work using `checkFlagsArray`. Slightly less elegant, but `checkPhase` is not overwritten anymore!
