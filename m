From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] texlive_latest: init at 2023.20230606
Date: Wed, 07 Jun 2023 13:47:55 +0000
Message-ID: <236382.rc1221634463@nixpkgs.nixlore.dev>
In-Reply-To: <236382.patch.11f4310dbf23@nixpkgs.nixlore.dev>
References: <236382@nixpkgs.nixlore.dev> <236382.patch.11f4310dbf23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236382#discussion_r1221634463
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/luametatex/default.nix b/pkgs/tools/typesetting/tex/luametatex/default.nix
> @@ -0,0 +1,23 @@
> +{ stdenv, lib, fetchFromGitHub, cmake, ... }:
> +stdenv.mkDerivation rec {

I think we should use the `finalAttrs` pattern here.

Let me share a couple of useful links regarding this:

1. History: https://discourse.nixos.org/t/avoid-rec-expresions-in-nixpkgs/8293
2. Documentation: https://nixos.org/manual/nixpkgs/unstable/#mkderivation-recursive-attributes
3. Recent example of implementation: https://github.com/NixOS/nixpkgs/compare/17f96f7b978e61576cfe16136eb418f74fab9952..9e6ea843e473d34d4f379b8b0d8ef0425a06defe
