From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocblas: init at 2.45.0-5.3.1
Date: Thu, 03 Nov 2022 14:01:46 +0000
Message-ID: <199303.rc1012942702@nixpkgs.nixlore.dev>
In-Reply-To: <199303.patch.9716c67b00ae@nixpkgs.nixlore.dev>
References: <199303@nixpkgs.nixlore.dev> <199303.patch.9716c67b00ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199303#discussion_r1012942702
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rocblas/default.nix b/pkgs/development/libraries/rocblas/default.nix
> @@ -0,0 +1,136 @@
> [...]
> +, buildBenchmarks ? false
> +, tensileLogic ? "asm_full"
> +, tensileCOVersion ? "V3"
> +, tensileSepArch ? true
> +, tensileLazyLib ? true
> +, tensileLibFormat ? "msgpack"
> +, gpuTargets ? [ "all" ]
> +, rocmVersion ? "5.3.1" # rocBLAS depends on specific ROCm versions per-release

Same as on the other PRs, use `hip.version` directly.
