From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bartender: init at 4.2.21
Date: Fri, 30 Jun 2023 06:13:13 +0000
Message-ID: <240618.rc1247475970@nixpkgs.nixlore.dev>
In-Reply-To: <240618.patch.6482536377fb@nixpkgs.nixlore.dev>
References: <240618@nixpkgs.nixlore.dev> <240618.patch.6482536377fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240618#discussion_r1247475970
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/bartender/default.nix b/pkgs/os-specific/darwin/bartender/default.nix
> @@ -0,0 +1,48 @@
> +{ lib
> +, stdenvNoCC
> +, fetchurl
> +, undmg
> +}:
> +
> +stdenvNoCC.mkDerivation rec {

I think we should use the `finalAttrs` pattern here.

Let me share a couple of useful links regarding this:

1. History: https://discourse.nixos.org/t/avoid-rec-expresions-in-nixpkgs/8293
2. Documentation: https://nixos.org/manual/nixpkgs/unstable/#mkderivation-recursive-attributes
3. Recent example of implementation: https://github.com/NixOS/nixpkgs/compare/17f96f7b978e61576cfe16136eb418f74fab9952..9e6ea843e473d34d4f379b8b0d8ef0425a06defe
