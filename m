From: "GabrielDougherty" <GabrielDougherty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml-ng.ocamlPackages_5_0: add to Hydra
Date: Sun, 19 Mar 2023 06:18:10 +0000
Message-ID: <220894.c1475120447@nixpkgs.nixlore.dev>
In-Reply-To: <220894@nixpkgs.nixlore.dev>
References: <220894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220894#issuecomment-1475120447
X-GitHub-Login: GabrielDougherty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wrong premise, ocamlPackages is intentionally not built by Hydra: https://github.com/NixOS/nixpkgs/commit/ccd1029f58a3

@sternenseemann in the discussion on that commit, the commit author says disabling Hydra builds was meant to be a temporary measure.

> Search issues can be fixed by making pkgs/top-level/packages-config.nix recurse into ocaml-ng which will then be used by the NixOS search indexer. You can take inspiration from what we are doing for Haskell:

This is not necessary if I am already recursing into ocaml-ng.ocamlPackages in `all-packages.nix`, correct?

> Which is what I https://github.com/NixOS/nixos-search/issues/635#issuecomment-1465293091 and I still suggest we revert back to.

@ncfavier There has been a lot of support for OCaml Hydra builds from the OCaml [CODEOWNERS](https://github.com/NixOS/nixpkgs/commit/f6bbab1940f15d80cc6593552ece764fa1677b7c) in this thread which is why the PR changed to its current form.
