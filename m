From: "neosimsim" <neosimsim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Agda don't install Everything module
Date: Fri, 22 Jan 2021 17:07:46 +0000
Message-ID: <110512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110512
X-GitHub-Login: neosimsim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
agdaPackages.mkDerivation: don't install Everything module

The Everthing module is not part of a library and should therefore
not be copied to the nix store.

This is particularly bad, if the Everything module is defined in
an agda library included directory, e.g. consider an agda-lib with

````
include: .
````

and Everything.agda in the project root (.), in which case the
Everything module would become part of the library.
If multiple such projects are in the dependency tree, the Everything
module becomes ambiguous and the build would fail.

###### Things done
Exclude Everything.agda etc. from `find` in `installPhase`.

- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Ensured that relevant documentation is up to date

---
GitHub: https://github.com/NixOS/nixpkgs/pull/110512
base-commit: fedfd59d7176bd3246203223884665ed5db038fc
