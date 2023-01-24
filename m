From: "inclyc" <inclyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] llvmPackages_15: init at `15.0.7`
Date: Tue, 24 Jan 2023 12:13:15 +0000
Message-ID: <194634.rc1085220705@nixpkgs.nixlore.dev>
In-Reply-To: <194634.patch.f8cbbdd05b16@nixpkgs.nixlore.dev>
References: <194634@nixpkgs.nixlore.dev> <194634.patch.f8cbbdd05b16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194634#discussion_r1085220705
X-GitHub-Login: inclyc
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

question about this flag: why should we add this parameter to force the c++ standard version? Could we use `-DCMAKE_CXX_STANDARD` instead?

Also questioning about whether this is correct. Because clang set its own standard version in `CMakeLists.txt` and the current trunk is **17**.

https://github.com/llvm/llvm-project/search?q=set%28CMAKE_CXX_STANDARD&type=commits
