From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Ocamlformat 0 25 1
Date: Fri, 30 Jun 2023 12:35:04 +0000
Message-ID: <227229.rc1247813501@nixpkgs.nixlore.dev>
In-Reply-To: <227229.rc1247174172@nixpkgs.nixlore.dev>
References: <227229@nixpkgs.nixlore.dev> <227229.rc1247174172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227229#discussion_r1247813501
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocamlformat/generic.nix b/pkgs/development/ocaml-modules/ocamlformat/generic.nix
> @@ -0,0 +1,63 @@
> +{ lib, fetchurl, ocaml-ng, version }:
> +
> +# The ocamlformat package have been split into two in version 0.25.1:
> +# one for the library and one for the executable.
> +# Both have the same sources and very similar dependencies.
> +
> +with ocaml-ng.ocamlPackages;

This is a good point though, because while ocamlformat is a tool and the version of OCaml it was build with doesn't matter, the new library should be part of ocamlPackages, just like ocamlformat-rpc-lib is.
