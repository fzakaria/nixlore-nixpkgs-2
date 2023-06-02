From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ol: init at 2.4
Date: Fri, 02 Jun 2023 17:41:28 +0000
Message-ID: <220919.rc1214647232@nixpkgs.nixlore.dev>
In-Reply-To: <220919.patch.abf4bb2b47dd@nixpkgs.nixlore.dev>
References: <220919@nixpkgs.nixlore.dev> <220919.patch.abf4bb2b47dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220919#discussion_r1214647232
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ol/default.nix b/pkgs/development/compilers/ol/default.nix
> @@ -0,0 +1,36 @@
> +{ lib, stdenv, fetchFromGitHub, makeWrapper, unixtools }:
> +
> +stdenv.mkDerivation rec {

Hi!

Since this is a new derivation, I would immediately use the `finalAttrs` pattern here.

Let me share a couple of useful links regarding this:

1. History: https://discourse.nixos.org/t/avoid-rec-expresions-in-nixpkgs/8293
2. Documentation: https://nixos.org/manual/nixpkgs/unstable/#mkderivation-recursive-attributes
3. Recent example of implementation: https://github.com/NixOS/nixpkgs/compare/17f96f7b978e61576cfe16136eb418f74fab9952..9e6ea843e473d34d4f379b8b0d8ef0425a06defe

Feel free to let me know if you need some assistance.
