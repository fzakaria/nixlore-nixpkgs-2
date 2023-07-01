From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kamailio: init at 5.7.1
Date: Sat, 01 Jul 2023 21:07:37 +0000
Message-ID: <240944.rc1248976561@nixpkgs.nixlore.dev>
In-Reply-To: <240944.patch.cdab43d49630@nixpkgs.nixlore.dev>
References: <240944@nixpkgs.nixlore.dev> <240944.patch.cdab43d49630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240944#discussion_r1248976561
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sip/kamailio/default.nix b/pkgs/servers/sip/kamailio/default.nix
> @@ -0,0 +1,76 @@
> +{ callPackage
> +, fetchurl
> +, lib
> +, pkgs
> +, stdenv
> +}:
> +
> +stdenv.mkDerivation rec {

I think we should use the `finalAttrs` pattern here.

Let me share a couple of useful links regarding this:

1. History: https://discourse.nixos.org/t/avoid-rec-expresions-in-nixpkgs/8293
2. Documentation: https://nixos.org/manual/nixpkgs/unstable/#mkderivation-recursive-attributes
3. Recent example of implementation: https://github.com/NixOS/nixpkgs/compare/17f96f7b978e61576cfe16136eb418f74fab9952..9e6ea843e473d34d4f379b8b0d8ef0425a06defe
