From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] llvmPackages_15: init at `15.0.7`
Date: Fri, 07 Oct 2022 16:47:35 +0000
Message-ID: <194634.rc990296263@nixpkgs.nixlore.dev>
In-Reply-To: <194634.rc990265244@nixpkgs.nixlore.dev>
References: <194634@nixpkgs.nixlore.dev> <194634.rc990265244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194634#discussion_r990296263
X-GitHub-Login: rrbutani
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

@lovesegfault thanks for the feedback!

> Also, I think my change here is a cleaner way of doing the headersOnly build?

Agreed; setting `LIBCXX_CXX_ABI` to `none` seems less brittle than strategically setting `libc++` build options.

I was concerned about what else `LIBCXX_CXX_ABI` influences but looking through the libcxx build defs again this seems fine.
