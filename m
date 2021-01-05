From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages: refactor
Date: Tue, 05 Jan 2021 00:03:08 +0000
Message-ID: <105877.rc551640911@nixpkgs.nixlore.dev>
In-Reply-To: <105877.rc550703396@nixpkgs.nixlore.dev>
References: <105877@nixpkgs.nixlore.dev> <105877.rc550703396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105877#discussion_r551640911
X-GitHub-Login: CohenCyril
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

strange... thanks!
