From: "meithecatte" <meithecatte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] isabelle: 2020 -> 2021
Date: Mon, 08 Mar 2021 16:40:12 +0000
Message-ID: <115339.rc589570393@nixpkgs.nixlore.dev>
In-Reply-To: <115339.rc589053338@nixpkgs.nixlore.dev>
References: <115339@nixpkgs.nixlore.dev> <115339.rc589053338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115339#discussion_r589570393
X-GitHub-Login: meithecatte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/polyml/default.nix b/pkgs/development/compilers/polyml/default.nix
> @@ -18,6 +18,11 @@ stdenv.mkDerivation rec {
>      "--with-gmp"
>    ];
>  
> +  buildPhase = ''
> +    make compiler
> +    make compiler

Actually, I was wrong here. The build scripts used by Isabelle use `make compiler` twice, so that's what I tried at first, but now that I've checked, a single `make compiler` resolves the issue too.

I briefly browsed through PolyML's Makefile and I don't think there's anything that might make the result of a double `make compiler` differ from a single run.
