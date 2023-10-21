From: "elohmeier" <elohmeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ollama: 0.0.17 -> 0.1.7
Date: Sat, 21 Oct 2023 13:05:45 +0000
Message-ID: <257760.rc1367726054@nixpkgs.nixlore.dev>
In-Reply-To: <257760.rc1367529200@nixpkgs.nixlore.dev>
References: <257760@nixpkgs.nixlore.dev> <257760.rc1367529200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257760#discussion_r1367726054
X-GitHub-Login: elohmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
> @@ -0,0 +1,113 @@
> [...]
> +        "-DCMAKE_CXX_COMPILER=hipcc"
> +        "-DCMAKE_POSITION_INDEPENDENT_CODE=ON"
> +      ] else
> +        (if openclSupport then [
> +          "-DLLAMA_CLBLAST=ON"
> +        ] else [
> +          "-DLLAMA_BLAS=ON"
> +          "-DLLAMA_BLAS_VENDOR=OpenBLAS"

I've reviewed the cmake config and changed that to be non-mutually-exclusive. Also fixed the OpenBLAS variant.
