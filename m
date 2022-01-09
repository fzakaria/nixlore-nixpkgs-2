From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Idris2: Refactor default.nix
Date: Sun, 09 Jan 2022 17:35:41 +0000
Message-ID: <154052.rc780810774@nixpkgs.nixlore.dev>
In-Reply-To: <154052.patch.205b0f2c5e82@nixpkgs.nixlore.dev>
References: <154052@nixpkgs.nixlore.dev> <154052.patch.205b0f2c5e82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154052#discussion_r780810774
X-GitHub-Login: fabianhjr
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

Is it necessary to have platformChez both as a buildInput and a nativeBuildInput?
