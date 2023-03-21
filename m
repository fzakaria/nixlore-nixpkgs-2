From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.lightgbm: add GPU support
Date: Tue, 21 Mar 2023 05:06:07 +0000
Message-ID: <221775.rc1142899498@nixpkgs.nixlore.dev>
In-Reply-To: <221775.rc1142805733@nixpkgs.nixlore.dev>
References: <221775@nixpkgs.nixlore.dev> <221775.rc1142805733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221775#discussion_r1142899498
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lightgbm/default.nix b/pkgs/development/python-modules/lightgbm/default.nix
> @@ -28,16 +34,25 @@ buildPythonPackage rec {
> [...]
> +  buildInputs = (optionals stdenv.cc.isClang [
>      llvmPackages.openmp
> -  ];
> +  ]) ++ (optionals gpuSupport [
> +    boost
> +    ocl-icd
> +    opencl-headers
> +  ]);

Is there any reason for adding `lib.` in multiple places rather than using `with lib;`?
