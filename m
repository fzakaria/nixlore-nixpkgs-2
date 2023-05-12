From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.opam-publish: init at 2.2.0
Date: Fri, 12 May 2023 04:40:52 +0000
Message-ID: <229665.rc1191898954@nixpkgs.nixlore.dev>
In-Reply-To: <229665.rc1190342689@nixpkgs.nixlore.dev>
References: <229665@nixpkgs.nixlore.dev> <229665.rc1190342689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229665#discussion_r1191898954
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -1242,6 +1242,8 @@ let
>        inherit (pkgs) unzip;
>      };
>  
> +    opam-publish = callPackage ../development/ocaml-modules/opam-publish { };

> In order to build the derivation, one would need to get the default OCaml toolchain as well as a bunch of packages from this toolchain. If the user in question is also using an alternative toolchain from ocaml-ng.ocamlPackages_*, then they are duplicating all of this work.

If said user is really reluctant to download a pre-built binary of `opam-publish` from any cache, then they can simply override its derivation (as in `opam-publish.override { ocamlPackages = custom-trusted-ocaml-packages-set; }`).
