From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsMusl.haskell.compiler.ghc8107Binary: Remove now-incorrect gmp dependency
Date: Mon, 20 Sep 2021 16:02:06 +0000
Message-ID: <138523.rc712307798@nixpkgs.nixlore.dev>
In-Reply-To: <138523.patch.a51af7d41755@nixpkgs.nixlore.dev>
References: <138523@nixpkgs.nixlore.dev> <138523.patch.a51af7d41755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138523#discussion_r712307798
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.10.7-binary.nix b/pkgs/development/compilers/ghc/8.10.7-binary.nix
> @@ -152,21 +157,21 @@ stdenv.mkDerivation rec {
> [...]
> +  #           https://gitlab.haskell.org/ghc/ghc/-/issues/20059
> +  #       and update this comment accordingly.
> +
>    nativeBuildInputs = [ perl ];
>    propagatedBuildInputs =
>      lib.optionals useLLVM [ llvmPackages.llvm ]
> -    # Because musl bindists currently provide no way to tell where
> -    # libgmp is (see not [musl bindists have no .buildinfo]), we need

Can the comment on musl bindists have no .buildinfo further down removed here as well (or clarified wrt musl)?
