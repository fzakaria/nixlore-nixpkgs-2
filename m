From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fstar: 0.9.6.0 -> 2021.07.31
Date: Thu, 26 Aug 2021 04:12:13 +0000
Message-ID: <135707.rc696274720@nixpkgs.nixlore.dev>
In-Reply-To: <135707.patch.64058921ab4c@nixpkgs.nixlore.dev>
References: <135707@nixpkgs.nixlore.dev> <135707.patch.64058921ab4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135707#discussion_r696274720
X-GitHub-Login: davidak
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

would it make sense to make this available in nixpkgs?
