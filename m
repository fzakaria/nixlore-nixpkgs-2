From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages: refactor
Date: Thu, 31 Dec 2020 23:02:14 +0000
Message-ID: <105877.rc550703396@nixpkgs.nixlore.dev>
In-Reply-To: <105877.patch.90b7ca268557@nixpkgs.nixlore.dev>
References: <105877@nixpkgs.nixlore.dev> <105877.patch.90b7ca268557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105877#discussion_r550703396
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/elpi/default.nix b/pkgs/development/ocaml-modules/elpi/default.nix
> @@ -1,15 +1,19 @@
> [...]
> +{ lib, fetchFromGitHub, buildDunePackage, camlp5
>  , ppxlib, ppx_deriving, re, perl, ncurses
> +, version ? "1.12.0"
>  }:
>  
> +let fetched = import ../../../build-support/coq/meta-fetch/default.nix
> +  {inherit lib; inherit fetchFromGitHub; } ({
> +    release."1.12.0".sha256 = "0zx32wfckdpm5wzmb4rmyy4ly16s6c6ndkglgd9xrzxlm346lsj2";

> hash mismatch in fixed-output derivation '/nix/store/spxi39fwc3jzgc2wh6l31plb64nax0iz-source':
  wanted: sha256:0zx32wfckdpm5wzmb4rmyy4ly16s6c6ndkglgd9xrzxlm346lsj2
  got:    sha256:1agisdnaq9wrw3r73xz14yrq3wx742i6j8i5icjagqk0ypmly2is
