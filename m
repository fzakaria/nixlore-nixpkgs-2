From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc8107: fix seperate bin outputs on aarch64-darwin
Date: Mon, 10 Jan 2022 18:10:24 +0000
Message-ID: <154046.rc781430010@nixpkgs.nixlore.dev>
In-Reply-To: <154046.patch.b0dcd7fa3437@nixpkgs.nixlore.dev>
References: <154046@nixpkgs.nixlore.dev> <154046.patch.b0dcd7fa3437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154046#discussion_r781430010
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.10.7.nix b/pkgs/development/compilers/ghc/8.10.7.nix
> @@ -212,6 +212,14 @@ stdenv.mkDerivation (rec {
>        url = "https://gitlab.haskell.org/ghc/ghc/-/commit/97d0b0a367e4c6a52a17c3299439ac7de129da24.patch";
>        sha256 = "0r4zjj0bv1x1m2dgxp3adsf2xkr94fjnyj1igsivd9ilbs5ja0b5";
>      })
> +  ] ++ lib.optionals (stdenv.isDarwin && stdenv.isAarch64) [

Unsure if this should be optional. In general optional patches are quite a nightmare and easily lead to regresions not being noticed, but since this patch is *quite* invasive and also pretty hacky, I'm inclined to leave it conditional.

Not sure what the other haskell maintainers think.
