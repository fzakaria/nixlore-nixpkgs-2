From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openblas: Enable riscv64-linux
Date: Wed, 16 Jun 2021 20:31:55 +0000
Message-ID: <126393.rc653028782@nixpkgs.nixlore.dev>
In-Reply-To: <126393.patch.dd39a58f900d@nixpkgs.nixlore.dev>
References: <126393@nixpkgs.nixlore.dev> <126393.patch.dd39a58f900d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126393#discussion_r653028782
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/openblas/default.nix b/pkgs/development/libraries/science/math/openblas/default.nix
> @@ -133,6 +140,15 @@ stdenv.mkDerivation rec {
>      sha256 = "1qjr02cqncv20abdp1yzr55n7smhx6h9chqvb0xbp18byynvj87w";
>    };
>  
> +  # remove this when updating to 0.3.16
> +  patches = [
> +    (fetchpatch {
> +      name = "riscv64-fixes.patch";
> +      url = "https://github.com/xianyi/OpenBLAS/pull/3259.patch";

Can we fetch by referencing the exact commit ids instead? Pull requests are tracking a branch, that could, in theory, still move.
