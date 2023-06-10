From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cannelloni: init at 1.1.0
Date: Sat, 10 Jun 2023 13:05:15 +0000
Message-ID: <222367.rc1225350207@nixpkgs.nixlore.dev>
In-Reply-To: <222367.patch.d9a45f203438@nixpkgs.nixlore.dev>
References: <222367@nixpkgs.nixlore.dev> <222367.patch.d9a45f203438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222367#discussion_r1225350207
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/cannelloni/default.nix b/pkgs/os-specific/linux/cannelloni/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, lib, fetchFromGitHub, cmake, lksctp-tools, sctpSupport ? true }:
> +stdenv.mkDerivation rec {

I think we should use the `finalAttrs` pattern here. Let me share a couple of useful links regarding this:

1. History: https://discourse.nixos.org/t/avoid-rec-expresions-in-nixpkgs/8293
2. Documentation: https://nixos.org/manual/nixpkgs/unstable/#mkderivation-recursive-attributes
3. Recent example of implementation: https://github.com/NixOS/nixpkgs/compare/17f96f7b978e61576cfe16136eb418f74fab9952..9e6ea843e473d34d4f379b8b0d8ef0425a06defe
