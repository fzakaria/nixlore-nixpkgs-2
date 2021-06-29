From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.stringext: 1.4.0 -> 1.6.0
Date: Tue, 29 Jun 2021 09:49:54 +0000
Message-ID: <128598.rc660458912@nixpkgs.nixlore.dev>
In-Reply-To: <128598.patch.b8f078f09679@nixpkgs.nixlore.dev>
References: <128598@nixpkgs.nixlore.dev> <128598.patch.b8f078f09679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128598#discussion_r660458912
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/stringext/default.nix b/pkgs/development/ocaml-modules/stringext/default.nix
> @@ -1,28 +1,21 @@
> -{ stdenv, lib, fetchzip, ocaml, findlib, ocamlbuild, ounit, qcheck
> +{ stdenv, lib, fetchurl, ocaml, buildDunePackage, ounit, qtest
>  # Optionally enable tests; test script use OCaml-4.01+ features
>  , doCheck ? lib.versionAtLeast (lib.getVersion ocaml) "4.01"

```suggestion
, doCheck ? lib.versionAtLeast ocaml.version "4.04"
```
