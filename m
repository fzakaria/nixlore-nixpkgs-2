From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nccl-tests: init at 2.13.6
Date: Fri, 28 Jul 2023 04:05:05 +0000
Message-ID: <240015.rc1277067866@nixpkgs.nixlore.dev>
In-Reply-To: <240015.patch.c19e4174fbda@nixpkgs.nixlore.dev>
References: <240015@nixpkgs.nixlore.dev> <240015.patch.c19e4174fbda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240015#discussion_r1277067866
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/nccl/tests.nix b/pkgs/development/libraries/science/math/nccl/tests.nix
> @@ -0,0 +1,54 @@
> [...]
> +, mpi
> +}:
> +
> +assert mpiSupport -> mpi != null;
> +
> +with cudaPackages;
> +
> +cudaPackages.backendStdenv.mkDerivation rec {

```suggestion
cudaPackages.backendStdenv.mkDerivation (finalAttrs: {
```

Avoid using `rec`; instead, take advantage of the feature introduced in https://github.com/NixOS/nixpkgs/pull/119942 which allows us to give `mkDerivation` a function which can reference itself.
