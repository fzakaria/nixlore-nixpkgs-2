From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.numba: 0.56.2 -> 0.56.4, fix tests and CUDA
Date: Sun, 13 Nov 2022 19:21:33 +0000
Message-ID: <199910.rc1020951305@nixpkgs.nixlore.dev>
In-Reply-To: <199910.patch.ca2679963460@nixpkgs.nixlore.dev>
References: <199910@nixpkgs.nixlore.dev> <199910.patch.ca2679963460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199910#discussion_r1020951305
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numba/default.nix b/pkgs/development/python-modules/numba/default.nix
> @@ -55,7 +57,14 @@ in buildPythonPackage rec {
> [...]
>    ];
>  
> -  patches = lib.optionals cudaSupport [
> +  patches = [
> +    # fix failure in test_cache_invalidate (numba.tests.test_caching.TestCache)
> +    # remove when upgrading past version 0.56
> +    (fetchpatch {
> +      url = "https://github.com/numba/numba/commit/993e8c424055a7677b2755b184fc9e07549713b9.patch";

```suggestion
      name = "fix-test-cache-invalidate-readonly.patch";
      url = "https://github.com/numba/numba/commit/993e8c424055a7677b2755b184fc9e07549713b9.patch";
```
