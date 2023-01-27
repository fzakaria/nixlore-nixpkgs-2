From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] llvmPackages_15: init at `15.0.7`
Date: Fri, 27 Jan 2023 21:19:21 +0000
Message-ID: <194634.rc1089441687@nixpkgs.nixlore.dev>
In-Reply-To: <194634.rc1089389188@nixpkgs.nixlore.dev>
References: <194634@nixpkgs.nixlore.dev> <194634.rc1089389188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194634#discussion_r1089441687
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/15/libcxx/default.nix b/pkgs/development/compilers/llvm/15/libcxx/default.nix
> @@ -63,8 +66,8 @@ stdenv.mkDerivation rec {
>  
>    cmakeFlags = [
>      "-DLLVM_ENABLE_RUNTIMES=libcxx"
> -    "-DLIBCXX_CXX_ABI=${if headersOnly then "none" else "system-libcxxabi"}"
> -  ] ++ lib.optional (!headersOnly) "-DLIBCXX_CXX_ABI_INCLUDE_PATHS=${libcxxabi.dev}/include/c++/v1"
> +    "-DLIBCXX_CXX_ABI=${if headersOnly then "none" else "system-${cxxabi.pname}"}"

https://github.com/NixOS/nixpkgs/pull/194634/commits/10c7bdf295e98fd746834aa9df24a49d85e8c056

@wegank does ^ look okay to you?
