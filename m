From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tbb: Split into tbb_2020_3 and tbb_2021_8
Date: Wed, 22 Feb 2023 07:41:49 +0000
Message-ID: <217585.rc1113940474@nixpkgs.nixlore.dev>
In-Reply-To: <217585.r1308661773@nixpkgs.nixlore.dev>
References: <217585@nixpkgs.nixlore.dev> <217585.r1308661773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217585#discussion_r1113940474
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tbb/2021_8.nix b/pkgs/development/libraries/tbb/2021_8.nix
> @@ -0,0 +1,58 @@
> [...]
> +    # Fix musl build; vendored from https://github.com/oneapi-src/oneTBB/pull/899
> +    ./musl.patch
> +
> +    # Fix/suppress warnings on gcc12.1 from https://github.com/oneapi-src/oneTBB/pull/866
> +    (fetchurl {
> +      url = "https://patch-diff.githubusercontent.com/raw/oneapi-src/oneTBB/pull/866.patch";
> +      sha256 = "sha256-zT+tRPnPVGUqKvob0RWjASRm4bPYYLtaaqTzA4EdU/8=";
> +    })

`fetchpatch` should be used when pulling generated patches as `github` might change comment or patch context from time to time. While at it use newer `hash = "sha256-zT+tRPnPVGUqKvob0RWjASRm4bPYYLtaaqTzA4EdU/8=";` instead of older `sha256 = ...`.
