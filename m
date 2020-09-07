From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blis: init at 0.7.0
Date: Mon, 07 Sep 2020 17:54:46 +0000
Message-ID: <97137.rc484535173@nixpkgs.nixlore.dev>
In-Reply-To: <97137.rc484527752@nixpkgs.nixlore.dev>
References: <97137@nixpkgs.nixlore.dev> <97137.rc484527752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97137#discussion_r484535173
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/blis/default.nix b/pkgs/development/libraries/science/math/blis/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    ln -s $out/lib/libblis.so.3 $out/lib/libblas.so.3
> +    ln -s $out/lib/libblis.so.3 $out/lib/libcblas.so.3
> +    ln -s $out/lib/libblas.so.3 $out/lib/libblas.so
> +    ln -s $out/lib/libcblas.so.3 $out/lib/libcblas.so
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "BLAS-compatible linear algebra library";

Added a commit that adds AMD BLIS to that section.

We should probably also add a warning to the MKL item (in a separate PR) that it currently does not make much sense to use it on non-Intel CPUs without further precautions. Except for `dgemm`, MKL will currently use slow SSE kernels on e.g. AMD Zen and the old `MKL_DEBUG_CPU_TYPE` workaround was removed in 2020.1. It's still possible to circumvent the Intel check, but it's a bit more involved now. This is all a big shame, because you can easily get a 50% performance improvement by using PyTorch with MKL, because it will use batched GEMM. With other BLAS libraries, PyTorch will just use normal GEMM and there will be no batch-level parallelization except for very small matrices (probably because batched GEMM is more involved in order to not trash the caches).
