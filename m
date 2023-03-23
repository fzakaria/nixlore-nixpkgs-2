From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.lightgbm: add GPU support
Date: Thu, 23 Mar 2023 09:55:29 +0000
Message-ID: <221775.rc1145940128@nixpkgs.nixlore.dev>
In-Reply-To: <221775.rc1142805733@nixpkgs.nixlore.dev>
References: <221775@nixpkgs.nixlore.dev> <221775.rc1142805733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221775#discussion_r1145940128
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

Feedback of the form "X is an anti pattern" is an anti pattern. Please mention any specific concerns you have. I understand that multiple overlapping `with` statements can cause confusion, but the way it is done in this and many other packages is very clear.

I did miss the `meta = with lib;` below. I can drop that and update the PR. I can instead drop the top level `with lib;` if you insist, but I would like to know why.
