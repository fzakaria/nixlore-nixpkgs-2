From: "anmonteiro" <anmonteiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Ocamlformat 0 25 1
Date: Thu, 29 Jun 2023 21:03:31 +0000
Message-ID: <227229.rc1247174172@nixpkgs.nixlore.dev>
In-Reply-To: <227229.patch.26775c365901@nixpkgs.nixlore.dev>
References: <227229@nixpkgs.nixlore.dev> <227229.patch.26775c365901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227229#discussion_r1247174172
X-GitHub-Login: anmonteiro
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

why is this using `ocaml-ng.ocamlPackages`?

Doesn't this mean OCamlformat will always build against 4.14 libraries (the current ocamlPackages) even if you want `ocaml-ng.ocamlPackages_4_12` or something?
