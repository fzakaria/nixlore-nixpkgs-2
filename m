From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] genesys: init at 1.0.7
Date: Wed, 07 Jun 2023 17:54:50 +0000
Message-ID: <236056.rc1221975424@nixpkgs.nixlore.dev>
In-Reply-To: <236056.patch.3d0614dda65a@nixpkgs.nixlore.dev>
References: <236056@nixpkgs.nixlore.dev> <236056.patch.3d0614dda65a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236056#discussion_r1221975424
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/genesys/default.nix b/pkgs/applications/misc/genesys/default.nix
> @@ -0,0 +1,34 @@
> +{ lib, stdenv, fetchurl, jre, graphviz, makeWrapper }:
> +
> +stdenv.mkDerivation rec {

I think we should use the `finalAttrs` pattern here.

Let me share a couple of useful links regarding this:

1. History: https://discourse.nixos.org/t/avoid-rec-expresions-in-nixpkgs/8293
2. Documentation: https://nixos.org/manual/nixpkgs/unstable/#mkderivation-recursive-attributes
3. Recent example of implementation: https://github.com/NixOS/nixpkgs/compare/17f96f7b978e61576cfe16136eb418f74fab9952..9e6ea843e473d34d4f379b8b0d8ef0425a06defe
