From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] z3: init 4.8.15, 4.7.1
Date: Fri, 25 Mar 2022 16:00:58 +0000
Message-ID: <165730.c1079169798@nixpkgs.nixlore.dev>
In-Reply-To: <165730@nixpkgs.nixlore.dev>
References: <165730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165730#issuecomment-1079169798
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you please also fix `ocamlPackages.z3` as follows:
> 
> * remove the file `pkgs/development/ocaml-modules/z3/ocamlfind.patch`
> * apply the following patch:
> 
> ```
> --- a/pkgs/development/ocaml-modules/z3/default.nix
> +++ b/pkgs/development/ocaml-modules/z3/default.nix
> @@ -7,11 +7,6 @@ else
>  let z3-with-ocaml = (z3.override {
>    ocamlBindings = true;
>    inherit ocaml findlib zarith;
> -}).overrideAttrs (o: {
> -  patches = (o.patches or []) ++ [
> -    # Fix build; see: https://github.com/Z3Prover/z3/issues/5776
> -    ./ocamlfind.patch
> -  ];
>  }); in
>  
>  stdenv.mkDerivation {
> ```

Just committed https://github.com/NixOS/nixpkgs/pull/165730/commits/9c83a461e5789eb22c8a6f4c28f632e058cc8410.
