From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skhd: 0.3.5 -> 0.3.9
Date: Wed, 07 Jun 2023 17:50:29 +0000
Message-ID: <236188.rc1221971535@nixpkgs.nixlore.dev>
In-Reply-To: <236188.patch.844c40b489a6@nixpkgs.nixlore.dev>
References: <236188@nixpkgs.nixlore.dev> <236188.patch.844c40b489a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236188#discussion_r1221971535
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/skhd/default.nix b/pkgs/os-specific/darwin/skhd/default.nix
> @@ -1,17 +1,25 @@
> [...]
> +{ lib
> +, stdenv
> +, fetchFromGitHub
> +, Cocoa
> +, CoreFoundation
> +}:
>  
>  stdenv.mkDerivation rec {

I think we should use the `finalAttrs` pattern here.

Let me share a couple of useful links regarding this:

1. History: https://discourse.nixos.org/t/avoid-rec-expresions-in-nixpkgs/8293
2. Documentation: https://nixos.org/manual/nixpkgs/unstable/#mkderivation-recursive-attributes
3. Recent example of implementation: https://github.com/NixOS/nixpkgs/compare/17f96f7b978e61576cfe16136eb418f74fab9952..9e6ea843e473d34d4f379b8b0d8ef0425a06defe
