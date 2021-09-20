From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsMusl.haskell.compiler.ghc8107Binary: Remove now-incorrect gmp dependency
Date: Mon, 20 Sep 2021 17:02:49 +0000
Message-ID: <138523.rc712354415@nixpkgs.nixlore.dev>
In-Reply-To: <138523.rc712307798@nixpkgs.nixlore.dev>
References: <138523@nixpkgs.nixlore.dev> <138523.rc712307798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138523#discussion_r712354415
X-GitHub-Login: nh2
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

Thanks, I have fixed the dangling reference.
