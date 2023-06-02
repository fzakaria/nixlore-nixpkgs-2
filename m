From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcodes: init at 1.3.0
Date: Fri, 02 Jun 2023 18:04:09 +0000
Message-ID: <227980.rc1214666653@nixpkgs.nixlore.dev>
In-Reply-To: <227980.patch.be2631923659@nixpkgs.nixlore.dev>
References: <227980@nixpkgs.nixlore.dev> <227980.patch.be2631923659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227980#discussion_r1214666653
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/xcodes/default.nix b/pkgs/development/tools/xcodes/default.nix
> @@ -0,0 +1,29 @@
> +{ lib, stdenv, fetchurl, unzip }:
> +
> +stdenv.mkDerivation rec {

Hi,

Since this is a new derivation, let's adopt the `finalAttrs` pattern here.

Let me share a couple of useful links regarding this:

1. History: https://discourse.nixos.org/t/avoid-rec-expresions-in-nixpkgs/8293
2. Documentation: https://nixos.org/manual/nixpkgs/unstable/#mkderivation-recursive-attributes
3. Recent example of implementation: https://github.com/NixOS/nixpkgs/compare/17f96f7b978e61576cfe16136eb418f74fab9952..9e6ea843e473d34d4f379b8b0d8ef0425a06defe
