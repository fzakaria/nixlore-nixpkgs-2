From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.lightgbm: add GPU support
Date: Sat, 01 Apr 2023 22:51:30 +0000
Message-ID: <221775.rc1155193121@nixpkgs.nixlore.dev>
In-Reply-To: <221775.rc1142805733@nixpkgs.nixlore.dev>
References: <221775@nixpkgs.nixlore.dev> <221775.rc1142805733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221775#discussion_r1155193121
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

Removed `meta = with lib;`. Marking as resolved. Please reopen if you have anything more to add.
