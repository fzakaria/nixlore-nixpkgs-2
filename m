From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.lightgbm: add GPU support
Date: Tue, 21 Mar 2023 21:29:41 +0000
Message-ID: <221775.rc1144008494@nixpkgs.nixlore.dev>
In-Reply-To: <221775.rc1142805733@nixpkgs.nixlore.dev>
References: <221775@nixpkgs.nixlore.dev> <221775.rc1142805733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221775#discussion_r1144008494
X-GitHub-Login: SuperSandro2000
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

with lib should not be used over the entire file, as this is an anti pattern. Also using it locally here does not generate much cleaner code.
