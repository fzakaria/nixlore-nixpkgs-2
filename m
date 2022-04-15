From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.pytorch: migrate to cudaPackages
Date: Fri, 15 Apr 2022 03:36:30 +0000
Message-ID: <168745.rc851034791@nixpkgs.nixlore.dev>
In-Reply-To: <168745.rc851033778@nixpkgs.nixlore.dev>
References: <168745@nixpkgs.nixlore.dev> <168745.rc851033778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168745#discussion_r851034791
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

EDIT: just saw the code comment above. Yeah, this is a little awkward and keeps us tied to cudatoolkit if we need to always be pulling out `cudaPackages.cudatoolkit.cc`, but I agree that issue is out of scope for this particular PR.
