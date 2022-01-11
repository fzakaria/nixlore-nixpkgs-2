From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Idris2: Refactor default.nix
Date: Tue, 11 Jan 2022 08:14:13 +0000
Message-ID: <154052.rc781858719@nixpkgs.nixlore.dev>
In-Reply-To: <154052.rc780810774@nixpkgs.nixlore.dev>
References: <154052@nixpkgs.nixlore.dev> <154052.rc780810774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154052#discussion_r781858719
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/idris2/default.nix b/pkgs/development/compilers/idris2/default.nix
> @@ -23,14 +32,10 @@ stdenv.mkDerivation rec {
> [...]
> -  # to the user to guarantee chez (or any other codgen dependency) is available
> -  # in the path during compilation of programs with idris2.
>    strictDeps = true;
> -  nativeBuildInputs = [ makeWrapper clang chez ]
> +  nativeBuildInputs = [ makeWrapper clang platformChez ]
>      ++ lib.optional stdenv.isDarwin [ zsh ];
> -  buildInputs = [ gmp ];
> +  buildInputs = [ platformChez gmp ];

~I think buildInputs will be available both in build and runtime so I think removing it from nativeDependecies should still work.~

that is not correct. This is indeed needed in both.
