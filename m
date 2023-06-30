From: "Julow" <Julow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Ocamlformat 0 25 1
Date: Fri, 30 Jun 2023 07:44:52 +0000
Message-ID: <227229.rc1247547548@nixpkgs.nixlore.dev>
In-Reply-To: <227229.rc1247174172@nixpkgs.nixlore.dev>
References: <227229@nixpkgs.nixlore.dev> <227229.rc1247174172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227229#discussion_r1247547548
X-GitHub-Login: Julow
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

OCamlformat is not in `ocamlPackages`, it's at the root of nixpkgs. It has to build against the "main" version of ocaml (the one exposed in the root of nixpkgs).
