From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.numba: 0.56.2 -> 0.56.4, fix tests and CUDA
Date: Thu, 10 Nov 2022 15:55:20 +0000
Message-ID: <199910.rc1019322751@nixpkgs.nixlore.dev>
In-Reply-To: <199910.rc1019239075@nixpkgs.nixlore.dev>
References: <199910@nixpkgs.nixlore.dev> <199910.rc1019239075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199910#discussion_r1019322751
X-GitHub-Login: SomeoneSerge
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

> platforms

`platforms = if cudaSupport then platforms.linux else platforms.unix`
Is that what we want?
