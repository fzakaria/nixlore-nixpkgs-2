From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flake.nix: inject Nixpkgs revision into `lib`
Date: Thu, 13 Jul 2023 11:58:23 +0000
Message-ID: <242732.rc1262453737@nixpkgs.nixlore.dev>
In-Reply-To: <242732.patch.19a765a0379d@nixpkgs.nixlore.dev>
References: <242732@nixpkgs.nixlore.dev> <242732.patch.19a765a0379d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242732#discussion_r1262453737
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/flake.nix b/flake.nix
> @@ -9,31 +9,34 @@
> [...]
>  
>        forAllSystems = lib.genAttrs lib.systems.flakeExposed;
>      in
>      {
> -      lib = lib.extend (final: prev: {
> -
> -        nixos = import ./nixos/lib { lib = final; };
> +      lib = lib // {

This would break
 - https://github.com/NixOS/nixpkgs/pull/93707


Fundamentally we have two "kinds" of `lib`: the flake attribute, which could be anything on any given flake, and we have the Nixpkgs `lib`. There's nothing we can do about that.
On top of that, we have the actual value of `lib` in the Nixpkgs flake, which is the Nixpkgs `lib` with some extras. We could frame this in two ways: either `lib` always has the flake extras when you use it through flakes, or the extras only exist as part of the flake and any propagation of those is accidental.
This is an important design decision that we can just change on a whim in a PR about a separate topic.

You're trying to achieve something similar with the version info, so I wonder why you chose to propagate one but not the other. I'll assume you weren't aware of the relative importance of the design decision.
