From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.numba: 0.56.2 -> 0.56.4, fix tests and CUDA
Date: Thu, 10 Nov 2022 15:24:22 +0000
Message-ID: <199910.rc1019275160@nixpkgs.nixlore.dev>
In-Reply-To: <199910.rc1019239075@nixpkgs.nixlore.dev>
References: <199910@nixpkgs.nixlore.dev> <199910.rc1019239075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199910#discussion_r1019275160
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

Numba cut out support for CUDA on Darwin completely. I had to remove that logic to get the patch to apply again. (More accurately I rebased the patch on v0.56.4 which does not have that support). I can verify that CUDA definitely won't work, but this would not affect normal usage.
