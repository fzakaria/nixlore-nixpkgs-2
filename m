From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.catboost: 1.0.5 -> 1.2.2; build with cmake
Date: Mon, 26 Jun 2023 20:29:13 +0000
Message-ID: <235226.rc1242730018@nixpkgs.nixlore.dev>
In-Reply-To: <235226.patch.0b93e5623768@nixpkgs.nixlore.dev>
References: <235226@nixpkgs.nixlore.dev> <235226.patch.0b93e5623768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235226#discussion_r1242730018
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/catboost/default.nix b/pkgs/development/libraries/catboost/default.nix
> @@ -0,0 +1,111 @@
> [...]
> +, ninja
> +, openssl
> +, python3
> +, ragel
> +, yasm
> +, zlib
> +, cudaSupport ? config.cudaSupport or false
> +, cudatoolkit

This way of consuming cuda is obsolete: `cudatoolkit` is an alias to `cudaPackages.cudatoolkit`. Attributes outside `cudaPackages` consume the entire `cudaPackages` scope and then access its individual elements, such as `cuda_nvcc` or `cudatoolkit`: https://nixos.org/manual/nixpkgs/unstable/#cuda
