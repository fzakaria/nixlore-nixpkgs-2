From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] basecamp: init at 2.3.8
Date: Fri, 02 Jun 2023 19:50:32 +0000
Message-ID: <225256.rc1214768675@nixpkgs.nixlore.dev>
In-Reply-To: <225256.patch.af7cecd655f5@nixpkgs.nixlore.dev>
References: <225256@nixpkgs.nixlore.dev> <225256.patch.af7cecd655f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225256#discussion_r1214768675
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/basecamp/default.nix b/pkgs/applications/misc/basecamp/default.nix
> @@ -0,0 +1,42 @@
> +{ lib
> +, fetchurl
> +, undmg
> +, stdenv
> +}:
> +
> +stdenv.mkDerivation rec {

I think we should use the `finalAttrs` pattern here.

Let me share a couple of useful links regarding this:

1. History: https://discourse.nixos.org/t/avoid-rec-expresions-in-nixpkgs/8293
2. Documentation: https://nixos.org/manual/nixpkgs/unstable/#mkderivation-recursive-attributes
3. Recent example of implementation: https://github.com/NixOS/nixpkgs/compare/17f96f7b978e61576cfe16136eb418f74fab9952..9e6ea843e473d34d4f379b8b0d8ef0425a06defe
