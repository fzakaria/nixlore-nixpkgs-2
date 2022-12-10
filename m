From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/7]_rocm-related:_5.3.3_=E2=86=92_5.4.0?=
Date: Sat, 10 Dec 2022 00:48:24 +0000
Message-ID: <204378.rc1044933167@nixpkgs.nixlore.dev>
In-Reply-To: <204378.rc1040115477@nixpkgs.nixlore.dev>
References: <204378@nixpkgs.nixlore.dev> <204378.rc1040115477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204378#discussion_r1044933167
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

Turns out we actually needed to add ``owner`` and ``repo`` to here:
https://github.com/NixOS/nixpkgs/blob/32df8276ec827f7a3e980f190eb82051eb0ca68f/pkgs/build-support/fetchgithub/default.nix#L59

I ended up rewriting the entire ``rocm-llvm`` derivation so it'll be a little bit before I push the changes including that fix.
