From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_7.libcxxabi: fix build with gcc
Date: Mon, 08 Nov 2021 18:55:28 +0000
Message-ID: <144935.rc745006488@nixpkgs.nixlore.dev>
In-Reply-To: <144935.rc744709262@nixpkgs.nixlore.dev>
References: <144935@nixpkgs.nixlore.dev> <144935.rc744709262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144935#discussion_r745006488
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/7/libcxxabi/default.nix b/pkgs/development/compilers/llvm/7/libcxxabi/default.nix
> @@ -21,6 +22,13 @@ stdenv.mkDerivation {
> [...]
>      patch -p1 -d $(ls -d libcxx-*) -i ${../../libcxx-0001-musl-hacks.patch}
> +  '' + lib.optionalString (!stdenv.cc.isClang) ''
> +    pushd libcxx-*
> +    patch -p2 < ${fetchpatch {
> +      url = "https://github.com/llvm/llvm-project/commit/76ccec07b4fa0cc68dfd07d557e7fb661804a468.patch";
> +      sha256 = "1lgzkfkp7qinfc6gd8x5di1iq1gqdv81249c6f02chn9q122sbq1";
> +    }}
> +    popd

It seemed more reliable this way, because the extraPrefix would depend on libcxx.version and the FOD hash would silently become invalid if libcxx.version changed.
