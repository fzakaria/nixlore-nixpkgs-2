From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tart: init at 1.6.0
Date: Thu, 15 Jun 2023 20:42:55 +0000
Message-ID: <237895.rc1231516809@nixpkgs.nixlore.dev>
In-Reply-To: <237895.patch.b229e7636327@nixpkgs.nixlore.dev>
References: <237895@nixpkgs.nixlore.dev> <237895.patch.b229e7636327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237895#discussion_r1231516809
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/tart/default.nix b/pkgs/applications/virtualization/tart/default.nix
> @@ -0,0 +1,36 @@
> +{ lib
> +, stdenvNoCC
> +, fetchzip
> +}:
> +stdenvNoCC.mkDerivation rec {

I think we should use the `finalAttrs` pattern here. Let me share a couple of useful links regarding this:

1. History: https://discourse.nixos.org/t/avoid-rec-expresions-in-nixpkgs/8293
2. Documentation: https://nixos.org/manual/nixpkgs/unstable/#mkderivation-recursive-attributes
3. Recent example of implementation: https://github.com/NixOS/nixpkgs/compare/17f96f7b978e61576cfe16136eb418f74fab9952..9e6ea843e473d34d4f379b8b0d8ef0425a06defe
