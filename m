From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] llvmPackages_15: init at `15.0.7`
Date: Fri, 27 Jan 2023 21:20:48 +0000
Message-ID: <194634.rc1089442531@nixpkgs.nixlore.dev>
In-Reply-To: <194634.rc1085220705@nixpkgs.nixlore.dev>
References: <194634@nixpkgs.nixlore.dev> <194634.rc1085220705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194634#discussion_r1089442531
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

https://github.com/NixOS/nixpkgs/pull/194634/commits/fa1ec21011f07a133d0c61313d821c1f103bee18

Still waiting for this to build on all the platforms but I *think* it should be okay.
