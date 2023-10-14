From: "zopieux" <zopieux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ollama: 0.0.17 -> 0.1.7
Date: Sat, 14 Oct 2023 15:49:08 +0000
Message-ID: <257760.rc1359459409@nixpkgs.nixlore.dev>
In-Reply-To: <257760.patch.ff77d3c40992@nixpkgs.nixlore.dev>
References: <257760@nixpkgs.nixlore.dev> <257760.patch.ff77d3c40992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257760#discussion_r1359459409
X-GitHub-Login: zopieux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
> @@ -0,0 +1,115 @@
> [...]
> +, config
> +, cudaSupport ? config.cudaSupport
> +, cudaPackages ? { }
> +
> +, rocmSupport ? false
> +, hip
> +, hipblas
> +, rocblas

    hip = throw "'hip' has been removed in favor of 'rocmPackages.clr'"; # Added 2023-10-08
    hipblas = throw "'hipblas' has been replaced with 'rocmPackages.hipblas'"; # Added 2023-10-08
    rocblas = throw "'rocblas' has been replaced with 'rocmPackages.rocblas'"; # Added 2023-10-08

and indeed ofborg-eval [fails](https://gist.github.com/GrahamcOfBorg/49b107dc38ef04a4f0f8a91767cc21a5). Please instead use `rocmPackages` :-)
