From: "abhillman" <abhillman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Request: Document "Hacking" in CONTRIBUTING.md
Date: Sun, 08 Jan 2023 08:36:01 +0000
Message-ID: <209635.c1374759641@nixpkgs.nixlore.dev>
In-Reply-To: <209635@nixpkgs.nixlore.dev>
References: <209635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209635#issuecomment-1374759641
X-GitHub-Login: abhillman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I still think that if you are contributing a package to Nixpkgs, it is best to add an attribute to the appropriate package set. Then you will be able to just use e.g. `nix-build -A ocamlPackages.ocaml_expat`:
> 
> https://github.com/NixOS/nixpkgs/blob/e9857feb1d4c30e0ac9e7b8d94a165c30f6c9ad3/pkgs/top-level/ocaml-packages.nix#L981-L984
> 
> Looks like the [OCaml section of the manual](https://nixos.org/manual/nixpkgs/stable/#sec-language-ocaml) does not mention that OCaml packages are defined in `pkgs/top-level/ocaml-packages.nix`. There should probably be a paragraph about it like in the [Octave section](https://nixos.org/manual/nixpkgs/stable/#ssec-octave-packaging):
> 
> > All Octave packages are defined in [pkgs/top-level/octave-packages.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/octave-packages.nix) rather than `pkgs/all-packages.nix` . Each package is defined in their own file in the [pkgs/development/octave-modules](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/octave-modules) directory. Octave packages are made available through `all-packages.nix` through both the attribute `octavePackages` and `octave.pkgs` . You can test building an Octave package as follows:

This very much makes sense to me; so the documentation could be oriented around, say the very example I was working on (attempting to make a modification to an OCaml library). And point out that when making edits, calling from the top-level (i.e. `ocaml-packages.nix` in this case) is most effective for iterating.

Are there good guidelines on acceptance criteria for documentation and any "owners" in that domain for `nixpkgs`? Would love to help.
