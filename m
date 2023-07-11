From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.catboost: 1.0.5 -> 1.2.2; build with cmake
Date: Tue, 11 Jul 2023 15:28:47 +0000
Message-ID: <235226.rc1259909837@nixpkgs.nixlore.dev>
In-Reply-To: <235226.patch.08b7a4640267@nixpkgs.nixlore.dev>
References: <235226@nixpkgs.nixlore.dev> <235226.patch.08b7a4640267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235226#discussion_r1259909837
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -28097,6 +28097,10 @@ with pkgs;
>  
>    cascadia-code = callPackage ../data/fonts/cascadia-code { };
>  
> +  catboost = callPackage ../development/libraries/catboost {
> +    stdenv = clang12Stdenv;

clang12Stdenv is an alias, I recommend to turn them off if you are contributing a lot.

```suggestion
    inherit (llvmPackages_12) stdenv;
```
