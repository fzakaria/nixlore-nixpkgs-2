From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] ocamlPackages.ocamlgraph: 1.8.8 -> 2.0.0
Date: Sat, 12 Jun 2021 21:11:56 +0000
Message-ID: <126703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126703
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* ocamlPackages.ocamlgraph: 1.8.8 -> 2.0.0
* ocamlPackages.ocamlgraph_gtk: init 2.0.0

`ocamlgraph` upgrade is required for `dose3` package.

## Pending

### Split off executables [editor](https://github.com/backtracking/ocamlgraph/blob/master/editor/dune) and [viewer](https://github.com/backtracking/ocamlgraph/blob/master/dgraph/dune)

Motivation: why would an application depending on this library have to inherit unused executables?

* Building executables ([editor](https://github.com/backtracking/ocamlgraph/blob/master/editor/dune), [viewer](https://github.com/backtracking/ocamlgraph/blob/master/dgraph/dune)) using buildDunePackage errors because it cannot find package, likely because it doesn't have `public_name` entry on dune file and also no opam package for application.

    Dune error is:
    > Error: I don't know about package dGraphViewer (passed through -p)

I don't use these executables and only needed to upgrade library for upgrading `dose3`.
* Possible solutions:
    1. ask upstream to add opam package and dune public_name entry to executables [[which I did](https://github.com/backtracking/ocamlgraph/issues/115)].
    2. patch it.
    3. do nothing.
      - It can be merged now.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/126703
base-commit: 25351c1ec086740cf5a7884a754a9bb5b6f74c14
