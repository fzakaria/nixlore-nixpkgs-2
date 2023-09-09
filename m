From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.catboost: 1.0.5 -> 1.2.2; build with cmake
Date: Sat, 09 Sep 2023 00:51:25 +0000
Message-ID: <235226.rc1320444846@nixpkgs.nixlore.dev>
In-Reply-To: <235226.rc1259902119@nixpkgs.nixlore.dev>
References: <235226@nixpkgs.nixlore.dev> <235226.rc1259902119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235226#discussion_r1320444846
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/catboost/default.nix b/pkgs/development/libraries/catboost/default.nix
> @@ -0,0 +1,114 @@
> [...]
> +    cuda_cccl
> +    cuda_cudart
> +    cuda_nvcc
> +  ]);
> +
> +  env = {
> +    CUDAHOSTCXX = "${stdenv.cc}/bin/cc";
> +    NIX_CFLAGS_LINK = lib.optionalString stdenv.isLinux "-fuse-ld=lld";

It should not be a problem.
I often see this in other derivations.
