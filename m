From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.cudf: init 0.9
Date: Thu, 10 Jun 2021 19:42:53 +0000
Message-ID: <126483.rc649477818@nixpkgs.nixlore.dev>
In-Reply-To: <126483.patch.0faacd0fcf54@nixpkgs.nixlore.dev>
References: <126483@nixpkgs.nixlore.dev> <126483.patch.0faacd0fcf54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126483#discussion_r649477818
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/cudf/default.nix b/pkgs/development/ocaml-modules/cudf/default.nix
> @@ -0,0 +1,52 @@
> +{ lib, fetchurl, stdenv, ocaml, ocamlbuild, findlib, ocaml_extlib, glib, perl, pkg-config, stdlib-shims, ounit }:
> +
> +stdenv.mkDerivation {
> +  pname = "ocaml-${ocaml.version}-cudf";

```suggestion
  pname = "ocaml${ocaml.version}-cudf";
```

Otherwise the package will be named « ocaml » and its version will be `${ocaml.version}-cudf-0.9`.
