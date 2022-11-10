From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.numba: 0.56.2 -> 0.56.4, fix tests and CUDA
Date: Thu, 10 Nov 2022 16:13:15 +0000
Message-ID: <199910.rc1019343979@nixpkgs.nixlore.dev>
In-Reply-To: <199910.rc1019239075@nixpkgs.nixlore.dev>
References: <199910@nixpkgs.nixlore.dev> <199910.rc1019239075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199910#discussion_r1019343979
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numba/cuda_path.patch b/pkgs/development/python-modules/numba/cuda_path.patch
> @@ -14,15 +14,12 @@ index b9988bc..a642680 100644
> [...]
>  -        return 'nvvm', 'bin'
>  +        return 'bin',
> -     elif IS_OSX:
> --        return 'nvvm', 'lib'
> -+        return 'lib',
>       else:
>  -        return 'nvvm', 'lib64'
>  +        return 'lib64',

I don't think it's necessary.

CUDA on Darwin is technically possible but rather dead in practice AFAICT. All the nixpkgs CUDA infrastructure is clearly marked for x86_64-linux so effort won't be wasted to build the CUDA version on Darwin because the dependencies won't ever try to build. I checked some other CUDA packages and they don't have this condition either.
