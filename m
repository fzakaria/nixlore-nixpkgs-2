From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ubpm: init at 1.7.3
Date: Mon, 03 Jul 2023 18:52:43 +0000
Message-ID: <224593.rc1251196989@nixpkgs.nixlore.dev>
In-Reply-To: <224593.patch.bb190d135963@nixpkgs.nixlore.dev>
References: <224593@nixpkgs.nixlore.dev> <224593.patch.bb190d135963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224593#discussion_r1251196989
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ubpm/default.nix b/pkgs/applications/misc/ubpm/default.nix
> @@ -0,0 +1,51 @@
> +{ stdenv, lib, fetchFromGitea, qmake, qttools, qtbase, qtserialport
> +, qtconnectivity, qtcharts, qttranslations, wrapQtAppsHook }:
> +
> +stdenv.mkDerivation rec {

I think we should use the `finalAttrs` pattern here.

Let me share a couple of useful links regarding this:

1. History: https://discourse.nixos.org/t/avoid-rec-expresions-in-nixpkgs/8293
2. Documentation: https://nixos.org/manual/nixpkgs/unstable/#mkderivation-recursive-attributes
3. Recent example of implementation: https://github.com/NixOS/nixpkgs/compare/17f96f7b978e61576cfe16136eb418f74fab9952..9e6ea843e473d34d4f379b8b0d8ef0425a06defe
