From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.pytorch: migrate to cudaPackages
Date: Fri, 15 Apr 2022 03:31:46 +0000
Message-ID: <168745.rc851033778@nixpkgs.nixlore.dev>
In-Reply-To: <168745.patch.befe56a1ee1d@nixpkgs.nixlore.dev>
References: <168745@nixpkgs.nixlore.dev> <168745.patch.befe56a1ee1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168745#discussion_r851033778
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytorch/default.nix b/pkgs/development/python-modules/pytorch/default.nix
> @@ -156,7 +175,7 @@ in buildPythonPackage rec {
>  
>    preConfigure = lib.optionalString cudaSupport ''
>      export TORCH_CUDA_ARCH_LIST="${lib.strings.concatStringsSep ";" final_cudaArchList}"
> -    export CC=${cudatoolkit.cc}/bin/gcc CXX=${cudatoolkit.cc}/bin/g++
> +    export CC=${cc}/bin/gcc CXX=${cc}/bin/g++

What is the motivation for this change? IIUC it's important to use a version of GCC consistent with the CUDA version. How do we handle this in the redist world? Do we have a mechanism? If not, we should look into adding one.
