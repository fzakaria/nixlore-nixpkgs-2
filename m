From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gamepad-tool: init at 1.2
Date: Fri, 02 Jun 2023 19:18:49 +0000
Message-ID: <235580.rc1214736475@nixpkgs.nixlore.dev>
In-Reply-To: <235580.r1458358295@nixpkgs.nixlore.dev>
References: <235580@nixpkgs.nixlore.dev> <235580.r1458358295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235580#discussion_r1214736475
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gamepadtool/default.nix b/pkgs/games/gamepadtool/default.nix
> @@ -0,0 +1,46 @@
> +{ stdenv, fetchurl, dpkg, lib, qt5, autoPatchelfHook, SDL2 }:
> +
> +stdenv.mkDerivation rec {

I think we should use the `finalAttrs` pattern here.

Let me share a couple of useful links regarding this:

1. History: https://discourse.nixos.org/t/avoid-rec-expresions-in-nixpkgs/8293
2. Documentation: https://nixos.org/manual/nixpkgs/unstable/#mkderivation-recursive-attributes
3. Recent example of implementation: https://github.com/NixOS/nixpkgs/compare/17f96f7b978e61576cfe16136eb418f74fab9952..9e6ea843e473d34d4f379b8b0d8ef0425a06defe
