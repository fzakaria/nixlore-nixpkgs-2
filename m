From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] reason: ppxlib migration
Date: Tue, 08 Jun 2021 20:56:59 +0000
Message-ID: <126066.rc647787751@nixpkgs.nixlore.dev>
In-Reply-To: <126066.rc646612503@nixpkgs.nixlore.dev>
References: <126066@nixpkgs.nixlore.dev> <126066.rc646612503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126066#discussion_r647787751
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/reason/default.nix b/pkgs/development/compilers/reason/default.nix
> @@ -13,11 +13,27 @@ stdenv.mkDerivation rec {
> [...]
> +    menhir
> +  ];
> +
> +  propagatedBuildInputs = [
> +    menhirLib
> +    merlin-extend
> +    ppxlib
> +  ];

Indeed, this is surprising. When removing `ppx_derivers` from the propagated inputs of `reason`, the error log reads:

>  161 |  (requires compiler-libs.common result ppx_derivers)
                                               ^^^^^^^^^^^^
  Error: Library "ppx_derivers" not found.
  -> required by library "reason.ocaml-migrate-parsetree" in

this suggests that `result` is also required…
