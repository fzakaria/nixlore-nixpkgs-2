From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildDunePackage: use dune_2 by default
Date: Sun, 13 Mar 2022 18:59:54 +0000
Message-ID: <164007.rc825490111@nixpkgs.nixlore.dev>
In-Reply-To: <164007.rc825477255@nixpkgs.nixlore.dev>
References: <164007@nixpkgs.nixlore.dev> <164007.rc825477255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164007#discussion_r825490111
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/spacetime_lib/default.nix b/pkgs/development/ocaml-modules/spacetime_lib/default.nix
> @@ -1,4 +1,7 @@
> -{ lib, fetchFromGitHub, buildDunePackage, owee }:
> +{ lib, fetchFromGitHub, buildDunePackage, ocaml, owee }:
> +
> +lib.throwIfNot (lib.versionAtLeast "4.12" ocaml.version)

Right, I feel like `lib.versionOlder ocaml.version "4.13"` would be a bit more readable, but not too important.
