From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ocamlPackages.tezos-*: 8.3 -> 10.2
Date: Tue, 28 Sep 2021 11:16:44 +0000
Message-ID: <134424.rc717472590@nixpkgs.nixlore.dev>
In-Reply-To: <134424.patch.9abfe91bd66f@nixpkgs.nixlore.dev>
References: <134424@nixpkgs.nixlore.dev> <134424.patch.9abfe91bd66f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134424#discussion_r717472590
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/getopt/default.nix b/pkgs/development/ocaml-modules/getopt/default.nix
> @@ -0,0 +1,27 @@
> +{ lib, fetchzip, stdenv, ocaml, findlib, ocamlbuild }:
> +
> +stdenv.mkDerivation {
> +  pname = "getopt";
> +  version = "20120615";
> +
> +  src = fetchzip {
> +    url = https://download.ocamlcore.org/ocaml-getopt/ocaml-getopt/20120615/ocaml-getopt-20120615.tar.gz;

```suggestion
stdenv.mkDerivation rec {
  pname = "getopt";
  version = "20120615";

  src = fetchzip {
    url = https://download.ocamlcore.org/ocaml-getopt/ocaml-getopt/${version}/ocaml-getopt-${version}.tar.gz;
```
