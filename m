From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] julia: cleanup/reorganisation
Date: Wed, 14 Apr 2021 03:13:55 +0000
Message-ID: <117881.rc612907464@nixpkgs.nixlore.dev>
In-Reply-To: <117881.r635056941@nixpkgs.nixlore.dev>
References: <117881@nixpkgs.nixlore.dev> <117881.r635056941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117881#discussion_r612907464
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/1.6.nix b/pkgs/development/compilers/julia/1.6.nix
> @@ -0,0 +1,199 @@
> [...]
> +
> +in stdenv.mkDerivation rec {
> +  pname = "julia";
> +  version = "1.6.0";
> +  src = fetchzip {
> +    url = "https://github.com/JuliaLang/${pname}/releases/download/v${version}/${pname}-${version}-full.tar.gz";
> +    sha256 = "14qhd0vp2y9c6126niz37vkz3n7skd6h565fai3khhd0li63vka6";
> +  };

```suggestion
let
  # Needed to explicitly link OpenBLAS_jll to the shared library.
  openblas = pkgs.openblas.override { blas64 = blas.isILP64; };
  
  src_sha256 = "14qhd0vp2y9c6126niz37vkz3n7skd6h565fai3khhd0li63vka6";

in stdenv.mkDerivation rec {
  pname = "julia";
  version = "1.6.0";
  src = fetchzip {
    url = "https://github.com/JuliaLang/${pname}/releases/download/v${version}/${pname}-${version}-full.tar.gz";
    sha256 = src_sha256;
  };
```
so that update scripts work nicely
