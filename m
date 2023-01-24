From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] llvmPackages_15: init at `15.0.7`
Date: Tue, 24 Jan 2023 13:00:36 +0000
Message-ID: <194634.rc1085286376@nixpkgs.nixlore.dev>
In-Reply-To: <194634.rc1085220705@nixpkgs.nixlore.dev>
References: <194634@nixpkgs.nixlore.dev> <194634.rc1085220705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194634#discussion_r1085286376
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/15/clang/default.nix b/pkgs/development/compilers/llvm/15/clang/default.nix
> @@ -0,0 +1,130 @@
> [...]
> +      ++ lib.optional enableManpages python3.pkgs.sphinx
> +      ++ lib.optional stdenv.hostPlatform.isDarwin fixDarwinDylibNames;
> +
> +    buildInputs = [ libxml2 libllvm ];
> +
> +    cmakeFlags = [
> +      "-DCLANG_INSTALL_PACKAGE_DIR=${placeholder "dev"}/lib/cmake/clang"
> +      "-DCMAKE_CXX_FLAGS=-std=c++14"

Good catch!

As you noted, [clang](https://github.com/llvm/llvm-project/commit/b1356504e63ae821cccf1e051a0d2526bdfef2b0) has transitioned to allowing C++17 code (though this change was made _after_ 15.x branched).

Digging through the `llvmPackages_*` history a bit, it looks like this flag was introduced [way back in the package set for LLVM 3.3](https://github.com/NixOS/nixpkgs/commit/fea2266290d64b11a3bf02bda8764eb6e3d8b7a1#diff-d2c9b97a942fa215c7412a4b809fd9cfebf6c77dc89f6c3132b3516cbaadee91R26) and has been copied over ever since (initially it was added across the package set but today it only remains in `clang`; in [`llvmPackages_9` it was bumped to C++14](https://github.com/NixOS/nixpkgs/blob/20dcc6920f596846aac9787c46a31868f6ecab46/pkgs/development/compilers/llvm/9/clang/default.nix#L30)).

Regardless, it doesn't seem like we need it [anymore](https://github.com/llvm/llvm-project/commit/2724d9e12960cc1d93eeabbfc9aa1bffffa041cc); I'll try removing it from `llvmPackages_15.clang`.
