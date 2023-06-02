From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gitx-bin: init at 0.23
Date: Fri, 02 Jun 2023 21:28:59 +0000
Message-ID: <225130.rc1214858805@nixpkgs.nixlore.dev>
In-Reply-To: <225130.r1458496304@nixpkgs.nixlore.dev>
References: <225130@nixpkgs.nixlore.dev> <225130.r1458496304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225130#discussion_r1214858805
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitx/default.nix b/pkgs/applications/version-management/gitx/default.nix
> @@ -0,0 +1,43 @@
> +{ lib
> +, fetchurl
> +, undmg
> +, stdenv
> +, metaCommon ? { }
> +}:
> +
> +stdenv.mkDerivation rec {

I think we should use the `finalAttrs` pattern here.

Let me share a couple of useful links regarding this:

1. History: https://discourse.nixos.org/t/avoid-rec-expresions-in-nixpkgs/8293
2. Documentation: https://nixos.org/manual/nixpkgs/unstable/#mkderivation-recursive-attributes
3. Recent example of implementation: https://github.com/NixOS/nixpkgs/compare/17f96f7b978e61576cfe16136eb418f74fab9952..9e6ea843e473d34d4f379b8b0d8ef0425a06defe
