From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvmPackages_13.libcxx: fix darwin build
Date: Sat, 04 Nov 2023 08:57:44 +0000
Message-ID: <147289.rc1382359121@nixpkgs.nixlore.dev>
In-Reply-To: <147289.patch.7994b1dfc0a5@nixpkgs.nixlore.dev>
References: <147289@nixpkgs.nixlore.dev> <147289.patch.7994b1dfc0a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147289#discussion_r1382359121
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/13/libcxx/default.nix b/pkgs/development/compilers/llvm/13/libcxx/default.nix
> @@ -24,15 +32,29 @@ stdenv.mkDerivation rec {
> [...]
>      ] ++ lib.optional (!enableShared) "-DLIBCXX_ENABLE_SHARED=OFF";
>  
> +  buildFlags = lib.optional headersOnly "generate-cxx-headers";
> +  installTargets = lib.optional headersOnly "install-cxx-headers";
> +
> +  # At this point, cxxabi headers would be installed in the dev output, which
> +  # prevents moveToOutput from doing its job later in the build process.
> +  postInstall = lib.optionalString (!headersOnly) ''

@midchildan do you remember why this was necessary?  What difference would it make having headers installed directly into $dev compared to having moveToOutput move them there later?
