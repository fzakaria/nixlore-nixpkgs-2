From: "Niols" <Niols@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.opam-publish: init at 2.2.0
Date: Thu, 11 May 2023 14:42:06 +0000
Message-ID: <229665.rc1191284755@nixpkgs.nixlore.dev>
In-Reply-To: <229665.rc1190342689@nixpkgs.nixlore.dev>
References: <229665@nixpkgs.nixlore.dev> <229665.rc1190342689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229665#discussion_r1191284755
X-GitHub-Login: Niols
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -1242,6 +1242,8 @@ let
>        inherit (pkgs) unzip;
>      };
>  
> +    opam-publish = callPackage ../development/ocaml-modules/opam-publish { };

> Then please move this out of `ocamlPackages`.

Happily. How does that work with the arguments of the package? Do I just take `ocamlPackages` as argument instead of the individual packages?

> What do you call “duplicating the OCaml toolchain”? `opam-publish` does not use OCaml.

In order to build the derivation, one would need to get the default OCaml toolchain as well as a bunch of packages from this toolchain. If the user in question is also using an alternative toolchain from `ocaml-ng.ocamlPackages_*`, then they are duplicating all of this work. (Of course, if things are in cache it makes very little difference.)

At runtime, I suppose `opam-publish` must need the OCaml runtime and some shared libraries, and all of that could be duplicated too, but that is probably not very big.
