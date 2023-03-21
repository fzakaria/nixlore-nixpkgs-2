From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.lightgbm: add GPU support
Date: Tue, 21 Mar 2023 05:21:14 +0000
Message-ID: <221775.rc1142905960@nixpkgs.nixlore.dev>
In-Reply-To: <221775.rc1142805970@nixpkgs.nixlore.dev>
References: <221775@nixpkgs.nixlore.dev> <221775.rc1142805970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221775#discussion_r1142905960
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lightgbm/default.nix b/pkgs/development/python-modules/lightgbm/default.nix
> @@ -8,8 +8,14 @@
>  , scikit-learn
>  , llvmPackages ? null
>  , pythonOlder
> +, python
> +, ocl-icd
> +, opencl-headers
> +, boost
> +, gpuSupport ? true

Avoiding variants will not be possible in this case.
https://github.com/microsoft/LightGBM/tree/master/python-package#build-gpu-version

The package upstream has many "versions", each of which needs to be built with a different flag. Some of these flags work together, and some don't. For example, if we add cuda support to this package,
1. it will need to be disabled by default because of the unfree license
2. enabling it will conflict with the --gpu flag

As this package gets extended to support more of the available features, users will need a way to select which combination of flags their copy is built with depending on the environment they want to run in. We can always just have one canonical version that would cover most use-cases as the default in nixpkgs as long as it doesn't make the closure size too big, but we will need the flags to allow building specific variants.
