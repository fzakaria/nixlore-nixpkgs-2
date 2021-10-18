From: "Julow" <Julow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Upgrade ocamlPackages.yaml and add ocamlPackages.yaml-sexp
Date: Mon, 18 Oct 2021 14:04:09 +0000
Message-ID: <142089.rc730956208@nixpkgs.nixlore.dev>
In-Reply-To: <142089.patch.5f13a342524a@nixpkgs.nixlore.dev>
References: <142089@nixpkgs.nixlore.dev> <142089.patch.5f13a342524a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142089#discussion_r730956208
X-GitHub-Login: Julow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/yaml/yaml-sexp.nix b/pkgs/development/ocaml-modules/yaml/yaml-sexp.nix
> @@ -0,0 +1,23 @@
> +{ lib, fetchurl, buildDunePackage, yaml, dune-configurator, ppx_sexp_conv, sexplib }:
> +
> +buildDunePackage rec {

I would have liked to write it like:
```nix
yaml.overrideAttrs (old: {
  pname = "yaml-sexp";
  buildInputs = ...;
  meta = old.meta // { description = "..."; };
})
```

but unfortunately, `buildDunePackage` is not overridable.
