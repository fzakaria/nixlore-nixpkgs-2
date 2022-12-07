From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/7]_rocm-related:_5.3.3_=E2=86=92_5.4.0?=
Date: Wed, 07 Dec 2022 21:36:10 +0000
Message-ID: <204378.rc1042706697@nixpkgs.nixlore.dev>
In-Reply-To: <204378.rc1040115477@nixpkgs.nixlore.dev>
References: <204378@nixpkgs.nixlore.dev> <204378.rc1040115477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204378#discussion_r1042706697
X-GitHub-Login: SuperSandro2000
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

I think we should rather drop owner and repo from this list https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/fetchgithub/default.nix#L25
