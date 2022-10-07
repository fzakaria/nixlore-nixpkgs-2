From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] llvmPackages_15: init at `15.0.7`
Date: Fri, 07 Oct 2022 19:43:49 +0000
Message-ID: <194634.rc990451386@nixpkgs.nixlore.dev>
In-Reply-To: <194634.rc990265244@nixpkgs.nixlore.dev>
References: <194634@nixpkgs.nixlore.dev> <194634.rc990265244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194634#discussion_r990451386
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/15/libcxx/default.nix b/pkgs/development/compilers/llvm/15/libcxx/default.nix
> @@ -71,7 +71,8 @@ stdenv.mkDerivation rec {
>        "-DLIBCXX_ENABLE_THREADS=OFF"
>        "-DLIBCXX_ENABLE_FILESYSTEM=OFF"
>        "-DLIBCXX_ENABLE_EXCEPTIONS=OFF"
> -    ] ++ lib.optional (!enableShared) "-DLIBCXX_ENABLE_SHARED=OFF";
> +    ] ++ lib.optional (!enableShared) "-DLIBCXX_ENABLE_SHARED=OFF"
> +    ++ lib.optional headersOnly "-DLIBCXX_ENABLE_ABI_LINKER_SCRIPT=OFF";

Oh, definitely just use `llvmPackages_14` instead of trying to shove new-clang in another stdenv.

Other folks can chime in: @Ericson2314 @dtzWill @matthewbauer
