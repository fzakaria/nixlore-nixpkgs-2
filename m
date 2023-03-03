From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cudaPackages: point nvcc at a compatible -ccbin
Date: Fri, 03 Mar 2023 02:46:38 +0000
Message-ID: <218265.rc1123974782@nixpkgs.nixlore.dev>
In-Reply-To: <218265.patch.dd2b27692e8a@nixpkgs.nixlore.dev>
References: <218265@nixpkgs.nixlore.dev> <218265.patch.dd2b27692e8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218265#discussion_r1123974782
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/magma/generic.nix b/pkgs/development/libraries/science/math/magma/generic.nix
> @@ -8,10 +8,11 @@
>  { blas
>  , cmake
>  , cudaPackages
> -, cudaSupport ? true
> +, cudaSupport ? true # Note: this way ofborg won't evaluate magma -> won't fail

why does this prevent ofborg from evaluating magma? shouldn't it evaluate successfully for both `cudaSupport = true` and `cudaSupport = false`?
