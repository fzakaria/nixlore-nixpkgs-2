From: "meithecatte" <meithecatte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] isabelle: 2020 -> 2021
Date: Mon, 05 Apr 2021 20:14:58 +0000
Message-ID: <115339.rc607307189@nixpkgs.nixlore.dev>
In-Reply-To: <115339.rc592695412@nixpkgs.nixlore.dev>
References: <115339@nixpkgs.nixlore.dev> <115339.rc592695412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115339#discussion_r607307189
X-GitHub-Login: meithecatte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/polyml/default.nix b/pkgs/development/compilers/polyml/default.nix
> @@ -18,6 +18,10 @@ stdenv.mkDerivation rec {
>      "--with-gmp"
>    ];
>  
> +  buildPhase = ''
> +    make compiler

`makeFlags = [ "compiler" ];` would do `make compiler` during `buildPhase` and `make compiler install` in the `installPhase`, which is wrong. However, I have found the `buildFlags` option, I will use it instead.
