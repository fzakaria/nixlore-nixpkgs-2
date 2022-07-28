From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update libjxl dependencies, fix static compilation
Date: Thu, 28 Jul 2022 11:39:46 +0000
Message-ID: <179102.rc932110528@nixpkgs.nixlore.dev>
In-Reply-To: <179102.patch.7c86ef16ed76@nixpkgs.nixlore.dev>
References: <179102@nixpkgs.nixlore.dev> <179102.patch.7c86ef16ed76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179102#discussion_r932110528
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libhwy/default.nix b/pkgs/development/libraries/libhwy/default.nix
> @@ -1,5 +1,13 @@
>  { lib, stdenv, cmake, ninja, gtest, fetchpatch, fetchFromGitHub }:
>  
> +let
> +  libExt =
> +    if stdenv.hostPlatform.isStatic then
> +      ".a"
> +    else
> +      stdenv.hostPlatform.extensions.sharedLibrary;

We should move this next to sharedLibrary in lib.
