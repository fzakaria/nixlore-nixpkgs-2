From: "pnmadelaine" <pnmadelaine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fstar: 0.9.6.0 -> 2021.07.31
Date: Thu, 26 Aug 2021 09:18:56 +0000
Message-ID: <135707.rc696450147@nixpkgs.nixlore.dev>
In-Reply-To: <135707.rc696274720@nixpkgs.nixlore.dev>
References: <135707@nixpkgs.nixlore.dev> <135707.rc696274720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135707#discussion_r696450147
X-GitHub-Login: pnmadelaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/fstar/default.nix b/pkgs/development/compilers/fstar/default.nix
> @@ -1,36 +1,63 @@
>  { lib, stdenv, fetchFromGitHub, z3, ocamlPackages, makeWrapper, installShellFiles }:
> 
> +let
> +  # FStar requires sedlex < 2.4
> +  sedlex-2_3 = ocamlPackages.sedlex_2.overrideAttrs (_: rec {

i don't know what is usually done about issues like this, in my mind it was just a quick fix until https://github.com/FStarLang/FStar/issues/2343 is solved
