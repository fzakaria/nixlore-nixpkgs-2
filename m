From: "Niols" <Niols@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.opam-publish: init at 2.2.0
Date: Wed, 10 May 2023 20:19:21 +0000
Message-ID: <229665.rc1190356784@nixpkgs.nixlore.dev>
In-Reply-To: <229665.rc1190342689@nixpkgs.nixlore.dev>
References: <229665@nixpkgs.nixlore.dev> <229665.rc1190342689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229665#discussion_r1190356784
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

I don't think the behaviour changes in any way. So you'd recommend to move this package to top-level altogether, or to put an alias there?

I was wondering if it wasn't good to keep it in `ocamlPackages` so that if someone uses both packages from eg. `ocaml-ng.ocamlPackages_*` and `opam-publish` they can avoid duplicating the OCaml toolchain? I am just still discovering all of this, so sorry if I make little sense :p
