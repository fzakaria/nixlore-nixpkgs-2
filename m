From: "hexagonal-sun" <hexagonal-sun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc8107: fix seperate bin outputs on aarch64-darwin
Date: Mon, 10 Jan 2022 22:01:38 +0000
Message-ID: <154046.rc781596686@nixpkgs.nixlore.dev>
In-Reply-To: <154046.rc781430010@nixpkgs.nixlore.dev>
References: <154046@nixpkgs.nixlore.dev> <154046.rc781430010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154046#discussion_r781596686
X-GitHub-Login: hexagonal-sun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.10.7.nix b/pkgs/development/compilers/ghc/8.10.7.nix
> @@ -212,6 +212,14 @@ stdenv.mkDerivation (rec {
>        url = "https://gitlab.haskell.org/ghc/ghc/-/commit/97d0b0a367e4c6a52a17c3299439ac7de129da24.patch";
>        sha256 = "0r4zjj0bv1x1m2dgxp3adsf2xkr94fjnyj1igsivd9ilbs5ja0b5";
>      })
> +  ] ++ lib.optionals (stdenv.isDarwin && stdenv.isAarch64) [

Technically, I suppose the patch isn't just applicable to `arm64-darwin` but all other platforms; It doesn't have to be an optional patch. But I do agree, this is a hack around the fact that DCE is broken with LLVM.
