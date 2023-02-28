From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add cabal-paths patch for ghc 9.2.x
Date: Tue, 28 Feb 2023 17:37:19 +0000
Message-ID: <216857.c1448593341@nixpkgs.nixlore.dev>
In-Reply-To: <216857@nixpkgs.nixlore.dev>
References: <216857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216857#issuecomment-1448593341
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewess What do you think of [this](https://github.com/sternenseemann/cabal/compare/982646d67b95b32813b89ab5d2d2f4d4dc03fb2b..sterni-Cabal-3.6-for-aarch64-darwin)? I tried moving all code generation logic into the Template, so that only the decision whether stuff is emitted or not (and the generation of the warning text) is left in the `PathsModule` module. This way the amount of weird code in there is limited and things are hopefully a bit clearer or easier to understand thanks to the separation.

For testing I have the following Nix expression which uses my local working copy of `Cabal` and injects it into `setupHaskellDepends`. The patched version takes precedence over the bundled one. The project in `./.` is just a simple example usage of `Paths_*`. Could be polished a bit more with expected failures etc. which may be interesting for porting that as a test to nixpkgs.
```nix
{ pkgs ? import <nixpkgs> { } }:

let
  inherit (pkgs) haskellPackages lib;
  Cabal = haskellPackages.callCabal2nix "Cabal.cabal.nix" ~/src/hs/ghc/libraries/Cabal/Cabal { };

in
haskellPackages.mkDerivation {
  pname = "paths-test";
  version = "0";
  src = ./.;
  setupHaskellDepends = [ Cabal ];
  license = lib.licenses.bsd3;
  # Change these to make the patch do something
  enableSeparateDataOutput = false;
  enableSeparateBinOutput = false;
}
```
