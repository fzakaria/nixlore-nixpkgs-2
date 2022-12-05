From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/7]_rocm-related:_5.3.3_=E2=86=92_5.4.0?=
Date: Mon, 05 Dec 2022 21:30:17 +0000
Message-ID: <204378.rc1040115477@nixpkgs.nixlore.dev>
In-Reply-To: <204378.patch.9b98f8433af2@nixpkgs.nixlore.dev>
References: <204378@nixpkgs.nixlore.dev> <204378.patch.9b98f8433af2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204378#discussion_r1040115477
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

We don't need to do this. You should be able to access owner and repo like ``src.repo`` and ``src.owner``.
