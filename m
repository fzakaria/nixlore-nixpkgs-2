From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openblas: apply patch to prevent SIGILL on aarch64
Date: Sat, 20 Mar 2021 03:37:52 +0000
Message-ID: <117004.rc598056087@nixpkgs.nixlore.dev>
In-Reply-To: <117004.patch.022622046b30@nixpkgs.nixlore.dev>
References: <117004@nixpkgs.nixlore.dev> <117004.patch.022622046b30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117004#discussion_r598056087
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/openblas/default.nix b/pkgs/development/libraries/science/math/openblas/default.nix
> @@ -116,6 +116,15 @@ stdenv.mkDerivation rec {
>      sha256 = "14jxh0v3jfbw4mfjx4mcz4dd51lyq7pqvh9k8dg94539ypzjr2lj";
>    };
>  
> +  # remove this when updating from 0.3.13
> +  patches = [
> +    (fetchpatch {
> +      name = "label-get_cpu_ftr-as-volatile.patch";
> +      url = "https://github.com/xianyi/OpenBLAS/pull/3060.patch";

```suggestion
      url = "https://github.com/xianyi/OpenBLAS/commit/6fe0f1fab9d6a7f46d71d37ebb210fbf56924fbc.diff";
```
