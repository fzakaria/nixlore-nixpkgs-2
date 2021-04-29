From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages: Clean up outputs
Date: Thu, 29 Apr 2021 14:15:29 +0000
Message-ID: <111487.rc623095005@nixpkgs.nixlore.dev>
In-Reply-To: <111487.patch.7869d1654517@nixpkgs.nixlore.dev>
References: <111487@nixpkgs.nixlore.dev> <111487.patch.7869d1654517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111487#discussion_r623095005
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencl-clang/default.nix b/pkgs/development/libraries/opencl-clang/default.nix
> @@ -80,7 +80,7 @@ let
>  
>        cmakeFlags = [
>          "-DPREFERRED_LLVM_VERSION=${getVersion llvm}"
> -        "-DOPENCL_HEADERS_DIR=${clang-unwrapped}/lib/clang/${getVersion clang-unwrapped}/include/"
> +        "-DOPENCL_HEADERS_DIR=${clang-unwrapped.lib}/lib/clang/${getVersion clang-unwrapped}/include/"

`libclang` seems better.
