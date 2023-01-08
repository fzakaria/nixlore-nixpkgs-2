From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Request: Document "Hacking" in CONTRIBUTING.md
Date: Sun, 08 Jan 2023 08:27:34 +0000
Message-ID: <209635.c1374757251@nixpkgs.nixlore.dev>
In-Reply-To: <209635@nixpkgs.nixlore.dev>
References: <209635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209635#issuecomment-1374757251
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still think that if you are contributing a package to Nixpkgs, it is best to add an attribute to the appropriate package set. Then you will be able to just use e.g. `nix-build -A ocamlPackages.ocaml_expat`:

https://github.com/NixOS/nixpkgs/blob/e9857feb1d4c30e0ac9e7b8d94a165c30f6c9ad3/pkgs/top-level/ocaml-packages.nix#L981-L984

Looks like the [OCaml section of the manual](https://nixos.org/manual/nixpkgs/stable/#sec-language-ocaml) does not mention that OCaml packages are defined in `pkgs/top-level/ocaml-packages.nix`. There should probably be a paragraph about it like in the [Octave section](https://nixos.org/manual/nixpkgs/stable/#ssec-octave-packaging):

> All Octave packages are defined in [pkgs/top-level/octave-packages.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/octave-packages.nix) rather than `pkgs/all-packages.nix` . Each package is defined in their own file in the [pkgs/development/octave-modules](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/octave-modules) directory. Octave packages are made available through `all-packages.nix` through both the attribute `octavePackages` and `octave.pkgs` . You can test building an Octave package as follows:
