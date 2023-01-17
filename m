From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia_18-bin: add darwin support
Date: Tue, 17 Jan 2023 00:03:26 +0000
Message-ID: <205584.rc1071638507@nixpkgs.nixlore.dev>
In-Reply-To: <205584.rc1071636542@nixpkgs.nixlore.dev>
References: <205584@nixpkgs.nixlore.dev> <205584.rc1071636542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205584#discussion_r1071638507
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/1.8-bin.nix b/pkgs/development/compilers/julia/1.8-bin.nix
> @@ -13,8 +28,21 @@ stdenv.mkDerivation rec {
> [...]
> +      sha256 = "sha256-6oXgSJw2MkxNpiFjqhuC/PL1L3LRc+590hOjqSmSyrc=";
> +    };
>    }.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
>  
> +  patches = [
> +    # https://github.com/JuliaLang/julia/commit/f5eeba35d9bf20de251bb9160cc935c71e8b19ba
> +    ./patches/1.8-bin/0001-allow-skipping-internet-required-tests.patch
> +  ];

That commit is for Julia 1.10, and does not apply to 1.8.x...
