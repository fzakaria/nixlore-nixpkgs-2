From: "benneti" <benneti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ollama: 0.0.17 -> 0.1.7
Date: Sat, 14 Oct 2023 07:36:16 +0000
Message-ID: <257760.rc1359230332@nixpkgs.nixlore.dev>
In-Reply-To: <257760.patch.ff77d3c40992@nixpkgs.nixlore.dev>
References: <257760@nixpkgs.nixlore.dev> <257760.patch.ff77d3c40992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257760#discussion_r1359230332
X-GitHub-Login: benneti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
> @@ -0,0 +1,115 @@
> [...]
> +, symlinkJoin
> +
> +, config
> +, cudaSupport ? config.cudaSupport
> +, cudaPackages ? { }
> +
> +, rocmSupport ? false
> +, hip

this leads to 
`error: 'hip' has been removed in favor of 'rocmPackages.clr'`
for me, I also think hipblas and rocblas should now be rocmPackages.hipblas and rocmPackages.rocblas.
