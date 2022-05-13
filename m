From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmolcas: 21.10 -> 22.02
Date: Fri, 13 May 2022 15:06:58 +0000
Message-ID: <172868.rc872500663@nixpkgs.nixlore.dev>
In-Reply-To: <172868.rc872481686@nixpkgs.nixlore.dev>
References: <172868@nixpkgs.nixlore.dev> <172868.rc872481686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172868#discussion_r872500663
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/chemistry/openmolcas/default.nix b/pkgs/applications/science/chemistry/openmolcas/default.nix
> @@ -36,27 +41,35 @@ in stdenv.mkDerivation {
> [...]
>      "-DTOOLS=ON"
>      "-DHDF5=ON"
>      "-DFDE=ON"
> -    "-DOPENBLASROOT=${openblas.dev}"
> +    "-DEXTERNAL_LIBXC=${libxc}"
> +  ] ++ lib.lists.optionals (blas-ilp64.passthru.implementation == "openblas") [
> +    "-DOPENBLASROOT=${blas-ilp64.passthru.provider.dev}" "-DLINALG=OpenBLAS"
> +  ] ++ lib.lists.optionals (blas-ilp64.passthru.implementation == "mkl") [

Relic of the downstream version ;)
