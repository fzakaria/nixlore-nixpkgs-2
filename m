From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkl: 2020.3.304 -> 2021.1.1.52
Date: Tue, 23 Mar 2021 18:05:59 +0000
Message-ID: <117354.rc599814808@nixpkgs.nixlore.dev>
In-Reply-To: <117354.rc599697516@nixpkgs.nixlore.dev>
References: <117354@nixpkgs.nixlore.dev> <117354.rc599697516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117354#discussion_r599814808
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/mkl/default.nix b/pkgs/development/libraries/science/math/mkl/default.nix
> @@ -17,40 +17,57 @@
> [...]
> +    url = "https://yum.repos.intel.com/oneapi/intel-oneapi-openmp-${mklVersion}-${mklVersion}-${openmpRel}.x86_64.rpm";
> +    hash = "sha256-yP2c4aQAFNRffjLoIZgWXLcNXbiez8smsgu2wXitefU=";
> +  };
> +
> +  oneapi-tbb = fetchurl {
> +    url = "https://yum.repos.intel.com/oneapi/intel-oneapi-tbb-${mklVersion}-${mklVersion}-${tbbRel}.x86_64.rpm";
> +    hash = "sha256-K1BvhGoGVU2Zwy5vg2ZvJWBrSdh5uQwo0znt5039X0A=";
> +  };

That's a good question. We should verify if it is ABI compatible with the version that MKL is compiled with. The other issue is that we'd have to set `RUNPATH` to actually resolve that dependency in the library, which requires modification (patchelf).
