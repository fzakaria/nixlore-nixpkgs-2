From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] atlauncher: init at 3.4.28.1
Date: Sat, 17 Jun 2023 15:45:42 +0000
Message-ID: <237183.rc1233083200@nixpkgs.nixlore.dev>
In-Reply-To: <237183.patch.4908631f89d2@nixpkgs.nixlore.dev>
References: <237183@nixpkgs.nixlore.dev> <237183.patch.4908631f89d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237183#discussion_r1233083200
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/atlauncher/default.nix b/pkgs/games/atlauncher/default.nix
> @@ -0,0 +1,57 @@
> +{ copyDesktopItems, fetchurl, jre, lib, makeDesktopItem, makeWrapper, stdenv, steam-run, withSteamRun ? true, writeShellScript }:
> +
> +stdenv.mkDerivation rec {

I think we should use the `finalAttrs` pattern here.

Since this is your first PR, let me share a couple of useful links regarding this:

1. History: https://discourse.nixos.org/t/avoid-rec-expresions-in-nixpkgs/8293
2. Documentation: https://nixos.org/manual/nixpkgs/unstable/#mkderivation-recursive-attributes
3. Recent example of implementation: https://github.com/NixOS/nixpkgs/compare/17f96f7b978e61576cfe16136eb418f74fab9952..9e6ea843e473d34d4f379b8b0d8ef0425a06defe
