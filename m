From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell into default.nix: 'with import <nixpkgs> {};' ignored, but the same given on cmdline worked
Date: Sun, 08 Jan 2023 07:59:06 +0000
Message-ID: <172061.c1374748687@nixpkgs.nixlore.dev>
In-Reply-To: <172061@nixpkgs.nixlore.dev>
References: <172061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172061#issuecomment-1374748687
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would expect the following to work in light of your comment, but I get a different error:
>
> ```
>  % nix-shell -p '
> let
>   pkgs = import <nixpkgs> {};
> in
> pkgs.callPackage ./default.nix {}
> '
> error: Function called without required argument "findlib" at /Users/ahillman/Development/nixpkgs/pkgs/development/ocaml-modules/expat/default.nix:1, did you mean "indilib"?
> ```
`pkgs.callPackage` will only be able to fill in arguments that have corresponding attribute in `pkgs`. There is no `pkgs.findlib` – OCaml libraries are nested under `ocamlPackages` prefix.

If you are packaging an OCaml library (that will end up in `pkgs/development/ocaml-modules`), you should use `pkgs.ocamlPackages.callPackage` instead of `pkgs.callPackage`.

On the other hand, if you are packaging an OCaml program, you should take `ocamlPackages` as an argument and use `ocamlPackages.findlib` in the package expression (see e.g. [frama-c](https://github.com/NixOS/nixpkgs/blob/e9857feb1d4c30e0ac9e7b8d94a165c30f6c9ad3/pkgs/development/tools/analysis/frama-c/default.nix)).

Similar advice applies for other languages with libraries not in the top-level package set. For example, Python 3 packages are inside `python3.pkgs` attribute set.
