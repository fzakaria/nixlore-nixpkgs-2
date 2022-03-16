From: "AllanBlanchard" <AllanBlanchard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ocaml dune and dune subpackages coherence
Date: Wed, 16 Mar 2022 14:31:26 +0000
Message-ID: <164287.c1069193867@nixpkgs.nixlore.dev>
In-Reply-To: <164287@nixpkgs.nixlore.dev>
References: <164287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164287#issuecomment-1069193867
X-GitHub-Login: AllanBlanchard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok it probably a bit hackish, but the following files/configurations allowed me to get a Dune 3 environment. I am not really familiar with Nix so it might be awful, but hey, it works for me.

[dune-packages.zip](https://github.com/NixOS/nixpkgs/files/8263099/dune-packages.zip)

with the following overlay

```nix
let
  sources = import ./sources.nix {}; # links to some packages sources
  ocamlOverlay = oself: osuper: {
    # Nix + Dune 3
    dune-build-3 =
      osuper.buildDunePackage.override {
        dune_2 = oself.dune_3;
      };
    dune-ordering-3 =
      oself.callPackage ./dune-ordering.nix {
        dune_2 = oself.dune_3;
        buildDunePackage = oself.dune-build-3;
      };
    dune-dyn-3 =
      oself.callPackage ./dune-dyn.nix {
        dune_2 = oself.dune_3;
        buildDunePackage = oself.dune-build-3;
        dune-ordering = oself.dune-ordering-3;
      };
    dune-stdune-3 =
      oself.callPackage ./dune-stdune.nix {
        dune_2 = oself.dune_3;
        buildDunePackage = oself.dune-build-3;
        dune-ordering = oself.dune-ordering-3;
        dune-dyn = oself.dune-dyn-3;
      };
    dune-private-libs-3 =
      oself.callPackage ./dune-private-libs.nix {
        dune_2 = oself.dune_3;
        buildDunePackage = oself.dune-build-3;
        dune-ordering = oself.dune-ordering-3;
        dune-stdune = oself.dune-stdune-3;
        dune-dyn = oself.dune-dyn-3;
      };
    dune-site-3 =
      osuper.dune-site.override {
        dune_2 = oself.dune_3;
        buildDunePackage = oself.dune-build-3;
        dune-private-libs = oself.dune-private-libs-3;
      };
  };
  overlay = self: super: {
    niv = (import sources.niv {}).niv;
    ocaml-ng = super.lib.mapAttrs (
      name: value:
        if builtins.hasAttr "overrideScope'" value
        then value.overrideScope' ocamlOverlay
        else value
    ) super.ocaml-ng;
    inherit (super.callPackage sources."gitignore.nix" {}) gitignoreSource;
  };
  pkgs = import sources.nixpkgs {
    config.allowUnfree = true;
    overlays = [ overlay ];
  };
in
pkgs
```
