From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmm: ensure libcuda can be found at runtime, disable cuda tests in sandbox
Date: Fri, 16 Dec 2022 13:27:58 +0000
Message-ID: <206397.rc1050760385@nixpkgs.nixlore.dev>
In-Reply-To: <206397.rc1050755680@nixpkgs.nixlore.dev>
References: <206397@nixpkgs.nixlore.dev> <206397.rc1050755680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206397#discussion_r1050760385
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/chemistry/openmm/default.nix b/pkgs/development/libraries/science/chemistry/openmm/default.nix
> @@ -6,10 +6,16 @@
>  , fftwSinglePrec
>  , doxygen
>  , swig
> -, python3Packages, enablePython ? false
> -, opencl-headers, ocl-icd, enableOpencl ? false
> -, clang, enableClang ? true

Hm I would assume so. We already had some discussion in the init of OpenMM regarding CLang: https://github.com/NixOS/nixpkgs/pull/188970#discussion_r959356443

I think it will be completely fine to use an override of the stdenv if Clang is required. I will just remove the clang stuff.
