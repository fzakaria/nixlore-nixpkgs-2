From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dcc: init at 2.3.168
Date: Tue, 06 Jun 2023 09:25:40 +0000
Message-ID: <141712.rc1219271714@nixpkgs.nixlore.dev>
In-Reply-To: <141712.patch.28373e873e69@nixpkgs.nixlore.dev>
References: <141712@nixpkgs.nixlore.dev> <141712.patch.28373e873e69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141712#discussion_r1219271714
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/dcc/default.nix b/pkgs/servers/mail/dcc/default.nix
> @@ -0,0 +1,42 @@
> +{ stdenv, lib, fetchurl }:
> +
> +stdenv.mkDerivation rec {

I think we should use the `finalAttrs` pattern here.

Let me share a couple of useful links regarding this:

1. History: https://discourse.nixos.org/t/avoid-rec-expresions-in-nixpkgs/8293
2. Documentation: https://nixos.org/manual/nixpkgs/unstable/#mkderivation-recursive-attributes
3. Recent example of implementation: https://github.com/NixOS/nixpkgs/compare/17f96f7b978e61576cfe16136eb418f74fab9952..9e6ea843e473d34d4f379b8b0d8ef0425a06defe
