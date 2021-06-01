From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.junit: init 2.0.2
Date: Tue, 01 Jun 2021 18:55:55 +0000
Message-ID: <125218.rc643402573@nixpkgs.nixlore.dev>
In-Reply-To: <125218.patch.c77fa850179e@nixpkgs.nixlore.dev>
References: <125218@nixpkgs.nixlore.dev> <125218.patch.c77fa850179e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125218#discussion_r643402573
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/junit/default.nix b/pkgs/development/ocaml-modules/junit/default.nix
> @@ -0,0 +1,17 @@
> +{ lib, fetchFromGitHub, buildDunePackage, ptime, tyxml }:
> +
> +let
> +  shared = (import ./shared.nix) { inherit lib fetchFromGitHub; };
> +in

You can avoid some boilerplate by moving the contents of `shared` into the `junit` derivation. Then the other packages can inherit from their `junit` dependency rather than from `shared`.
