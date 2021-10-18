From: "Julow" <Julow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Upgrade ocamlPackages.yaml and add ocamlPackages.yaml-sexp
Date: Mon, 18 Oct 2021 14:07:21 +0000
Message-ID: <142089.rc730960140@nixpkgs.nixlore.dev>
In-Reply-To: <142089.rc730956208@nixpkgs.nixlore.dev>
References: <142089@nixpkgs.nixlore.dev> <142089.rc730956208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142089#discussion_r730960140
X-GitHub-Login: Julow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/yaml/yaml-sexp.nix b/pkgs/development/ocaml-modules/yaml/yaml-sexp.nix
> @@ -0,0 +1,23 @@
> +{ lib, fetchurl, buildDunePackage, yaml, dune-configurator, ppx_sexp_conv, sexplib }:
> +
> +buildDunePackage rec {

Anyway, I've found a way to write this with `inherit`. It's slightly less nice because every attrs need to be specified (eg. if `minimumOCamlVersion` is ever added to the main package, it won't be here)
