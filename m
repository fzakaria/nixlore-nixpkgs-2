From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coq: default to version 8.16
Date: Tue, 11 Oct 2022 12:13:21 +0000
Message-ID: <195516.rc992246471@nixpkgs.nixlore.dev>
In-Reply-To: <195516.patch.47326b2a2369@nixpkgs.nixlore.dev>
References: <195516@nixpkgs.nixlore.dev> <195516.patch.47326b2a2369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195516#discussion_r992246471
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/coq/default.nix b/pkgs/applications/science/logic/coq/default.nix
> @@ -68,11 +70,12 @@ let
>    '' else "";
>    ocamlPackages = if !isNull customOCamlPackages then customOCamlPackages
>      else with versions; switch coq-version [
> -      { case = range "8.14" "8.14"; out = ocamlPackages_4_12; }
> +      { case = range "8.16" "8.17"; out = ocamlPackages_4_14; }
> +      { case = range "8.14" "8.15"; out = ocamlPackages_4_12; }
>        { case = range "8.11" "8.13"; out = ocamlPackages_4_10; }

FWIW, Coq 8.11 does support OCaml 4.10 (actually even OCaml 4.11), but starting at version 8.11.1 only (according to the version constraints in the opam-repository files).

Again, according to the same opam-repository constraints, support for OCaml 4.14 starts at Coq 8.13.0.
