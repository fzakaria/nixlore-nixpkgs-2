From: "chessai" <chessai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] arrayfire: 3.7.3 -> 3.9.0
Date: Thu, 31 Aug 2023 20:53:13 +0000
Message-ID: <250753.rc1312216862@nixpkgs.nixlore.dev>
In-Reply-To: <250753.patch.12eb3a5731af@nixpkgs.nixlore.dev>
References: <250753@nixpkgs.nixlore.dev> <250753.patch.12eb3a5731af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250753#discussion_r1312216862
X-GitHub-Login: chessai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arrayfire/default.nix b/pkgs/development/libraries/arrayfire/default.nix
> @@ -1,91 +1,203 @@
> [...]
> +  # OpenCL needs mesa which is broken on Darwin
> +, openclSupport ? !stdenv.isDarwin
> +  # This argument lets one run CUDA & OpenCL tests on non-NixOS systems by
> +  # telling Nix where to find the drivers.
> +, nvidiaComputeDrivers ? null
>  }:
>  
> +assert blas.isILP64 == false;

can you add a comment here? why is this needed?
