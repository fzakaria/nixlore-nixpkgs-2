From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: move default module location logic to `eval-config.nix`
Date: Thu, 16 Dec 2021 22:14:24 +0000
Message-ID: <126769.c996234861@nixpkgs.nixlore.dev>
In-Reply-To: <126769@nixpkgs.nixlore.dev>
References: <126769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126769#issuecomment-996234861
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The way I think of it, is that indeed `nixpkgs/lib` is supposed to be self-contained. It should be possible to use it by itself, such as with the `nixpkgs/lib/flake.nix` flake.

This is different from the (currently unofficial; https://github.com/NixOS/nix/issues/4744) `lib` flake attribute, which, viewed top-down, represents the functions that are available inside any flake. For nixpkgs, this means exposing a NixOS function, as well as the functions from the `nixpkgs/lib` component.

That's my "ivory tower" interpretation. However, `lib` is already tightly coupled to the `nixpkgs/pkgs` component, providing some of the logic for `nixpkgs/pkgs/stdenv` for instance. The dependency is in the "correct" direction, but the coupling is definitely there.

##### More thoughts

Categorization of nixpkgs dependencies:

Undisputed:

pkgs -> lib
nixos -> lib

Apparently necessary:

nixos -> pkgs

flake -> lib
flake -> pkgs
flake -> nixos

Practical:

pkgs -> nixos (pkgs.nixosTests, pkgs.nixosTest, pkgs.nixos, pkgs.dockerTools.nixosImage (potentially, poc: https://github.com/NixOS/nixpkgs/pull/148456)

Dubious:

lib -> nixos

Disallowed:

lib -> * (apparently)
\* -> flake

##### Even more thoughts

If we have `lib.nixosSystem`, why wouldn't we have `lib.nixDarwinSystem`?
Actually I'd really like for `nix-darwin` to be integrated into `nixpkgs`. We could have platform-independent modules. `lib.nixosDarwinSystem` anyone?

I'm not 100% opposed to a change like this, but I think the current solution is not optimal, because it reinforces the existence of two differenet `lib`-like objects that are usually interchangeable, rather than removing the artificial distinction between the two `lib`s. A solution where `nixosSystem` becomes part of `nixpkgs/lib` would be a step in the right direction, but not a solution for the `lib/flake.nix` flake, which is inherently unsolvable.

So architecturally we're between a rock (nixpkgs-flake.lib) and a hard place (lib/flake.nix). Perhaps we should admit defeat and make a pragmatic choice by adding `nixosSystem` to `pkgs.lib`?
