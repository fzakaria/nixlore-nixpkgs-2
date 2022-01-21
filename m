From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc8107: fix seperate bin outputs on aarch64-darwin
Date: Fri, 21 Jan 2022 13:53:39 +0000
Message-ID: <154046.rc789675340@nixpkgs.nixlore.dev>
In-Reply-To: <154046.rc781430010@nixpkgs.nixlore.dev>
References: <154046@nixpkgs.nixlore.dev> <154046.rc781430010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154046#discussion_r789675340
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.10.7.nix b/pkgs/development/compilers/ghc/8.10.7.nix
> @@ -212,6 +212,14 @@ stdenv.mkDerivation (rec {
>        url = "https://gitlab.haskell.org/ghc/ghc/-/commit/97d0b0a367e4c6a52a17c3299439ac7de129da24.patch";
>        sha256 = "0r4zjj0bv1x1m2dgxp3adsf2xkr94fjnyj1igsivd9ilbs5ja0b5";
>      })
> +  ] ++ lib.optionals (stdenv.isDarwin && stdenv.isAarch64) [

Yeah, I dunno. aarch64 darwin has been such a pain, but I don't know if that's really an argument for isolating any changes there.
