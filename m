From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell.compiler.ghc{901,921,HEAD}: fix aarch64-darwin build
Date: Mon, 08 Nov 2021 22:40:03 +0000
Message-ID: <145128.rc745148585@nixpkgs.nixlore.dev>
In-Reply-To: <145128.patch.044e86024237@nixpkgs.nixlore.dev>
References: <145128@nixpkgs.nixlore.dev> <145128.patch.044e86024237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145128#discussion_r745148585
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/9.2.1.nix b/pkgs/development/compilers/ghc/9.2.1.nix
> @@ -185,6 +187,9 @@ stdenv.mkDerivation (rec {
>      export NIX_LDFLAGS+=" -rpath $out/lib/ghc-${version}"
>    '' + lib.optionalString stdenv.isDarwin ''
>      export NIX_LDFLAGS+=" -no_dtrace_dof"
> +
> +    # GHC tries the host xattr /usr/bin/xattr by default which fails since it expects python to be 2.7
> +    export XATTR=${lib.getBin xattr}/bin/xattr

This is incorrect, the `XATTR` env var is not yet supported by GHC's 9.2 branch, see https://gitlab.haskell.org/ghc/ghc/-/merge_requests/6862
