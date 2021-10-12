From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zz: unstable-2021-03-07 -> unstable-2021-05-04
Date: Tue, 12 Oct 2021 13:18:29 +0000
Message-ID: <141360.rc727128525@nixpkgs.nixlore.dev>
In-Reply-To: <141360.rc727111210@nixpkgs.nixlore.dev>
References: <141360@nixpkgs.nixlore.dev> <141360.rc727111210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141360#discussion_r727128525
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zz/default.nix b/pkgs/development/compilers/zz/default.nix
> @@ -1,20 +1,27 @@
> -{ lib, rustPlatform, fetchFromGitHub, makeWrapper, z3 }:
> +{ lib, rustPlatform, fetchFromGitHub, makeWrapper, z3, pkgsHostTarget }:
> +
> +let
> +  runtimeDeps = [
> +    z3
> +    pkgsHostTarget.targetPackages.stdenv.cc
> +  ];

having large expression in string interpolation is often quite cumbersome and editors struggle to indent it sensibly.
