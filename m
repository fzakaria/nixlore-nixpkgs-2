From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Add mingwW64-llvm cross-system.
Date: Sat, 07 May 2022 19:40:03 +0000
Message-ID: <171418.rc867387775@nixpkgs.nixlore.dev>
In-Reply-To: <171418.rc864798813@nixpkgs.nixlore.dev>
References: <171418@nixpkgs.nixlore.dev> <171418.rc864798813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171418#discussion_r867387775
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/13/libcxx/default.nix b/pkgs/development/compilers/llvm/13/libcxx/default.nix
> @@ -41,7 +41,13 @@ stdenv.mkDerivation rec {
> [...]
> -    ] ++ lib.optional (!enableShared) "-DLIBCXX_ENABLE_SHARED=OFF";
> +    ]
> +    ++ lib.optional (!enableShared) "-DLIBCXX_ENABLE_SHARED=OFF"
> +    ++ lib.optionals (!headersOnly && libcxxabi.semi-static) [
> +      "-DLIBCXX_ENABLE_STATIC_ABI_LIBRARY=TRUE"
> +      "-DLIBCXX_CXX_ABI_LIBRARY_PATH=${libcxxabi}/lib"
> +    ] ++ lib.optional (!headersOnly && libcxxabi.useLLVMUnwinder)
> +      "-DLIBCXXABI_USE_LLVM_UNWINDER=ON";

I was looking at LLVM 9, but the comment is still there on `main`: https://github.com/llvm/llvm-project/blob/7e3ef7dcd2b8201dce671237857f04a1d527d580/libcxx/CMakeLists.txt#L297-L298
