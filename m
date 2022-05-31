From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "Revert "Add mingwW64-llvm cross-system.""
Date: Tue, 31 May 2022 10:22:25 +0000
Message-ID: <173498.rc885466401@nixpkgs.nixlore.dev>
In-Reply-To: <173498.patch.7ef3056a01be@nixpkgs.nixlore.dev>
References: <173498@nixpkgs.nixlore.dev> <173498.patch.7ef3056a01be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173498#discussion_r885466401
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

Still confused about this one…
