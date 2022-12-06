From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/7]_rocm-related:_5.3.3_=E2=86=92_5.4.0?=
Date: Tue, 06 Dec 2022 01:31:34 +0000
Message-ID: <204378.rc1040325401@nixpkgs.nixlore.dev>
In-Reply-To: <204378.rc1040115477@nixpkgs.nixlore.dev>
References: <204378@nixpkgs.nixlore.dev> <204378.rc1040115477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204378#discussion_r1040325401
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hipcub/default.nix b/pkgs/development/libraries/hipcub/default.nix
> @@ -16,9 +16,12 @@
>  }:
>  
>  # CUB can also be used as a backend instead of rocPRIM.
> -stdenv.mkDerivation (finalAttrs: {
> +let
> +  srcOwner = "ROCmSoftwarePlatform";
> +  srcRepo = "hipCUB";

This is the exact error, sans variations for ``repo`` and without using ``finalAttrs``:
```console
error: attribute 'owner' missing

       at /home/mado/Documents/Development/nixpkgs/pkgs/development/libraries/clang-ocl/default.nix:39:13:

           38|     name = finalAttrs.pname;
           39|     owner = finalAttrs.src.owner;
             |             ^
           40|     repo = finalAttrs.src.repo;
(use '--show-trace' to show detailed location information)
```
