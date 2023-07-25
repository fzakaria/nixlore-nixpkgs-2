From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] localproxy: init at 3.1.0
Date: Tue, 25 Jul 2023 14:31:49 +0000
Message-ID: <245073.rc1273641682@nixpkgs.nixlore.dev>
In-Reply-To: <245073.patch.dc14a2a5129c@nixpkgs.nixlore.dev>
References: <245073@nixpkgs.nixlore.dev> <245073.patch.dc14a2a5129c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245073#discussion_r1273641682
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/localproxy/default.nix b/pkgs/applications/networking/localproxy/default.nix
> @@ -0,0 +1,28 @@
> +{ lib, pkgs, stdenv, fetchFromGitHub, cmake, openssl, protobuf3_19, catch2
> +, boost181, icu }:
> +let boost = pkgs.boost181.override { enableStatic = true; };
> +in stdenv.mkDerivation rec {

I think we should use the `finalAttrs` pattern here.

Since this is your first PR, let me share a couple of useful links regarding this:

1. History: https://discourse.nixos.org/t/avoid-rec-expresions-in-nixpkgs/8293
2. Documentation: https://nixos.org/manual/nixpkgs/unstable/#mkderivation-recursive-attributes
3. Recent example of implementation: https://github.com/NixOS/nixpkgs/compare/17f96f7b978e61576cfe16136eb418f74fab9952..9e6ea843e473d34d4f379b8b0d8ef0425a06defe
