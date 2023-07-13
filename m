From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodehun: init at 3.0.2
Date: Thu, 13 Jul 2023 08:21:34 +0000
Message-ID: <243027.rc1262198428@nixpkgs.nixlore.dev>
In-Reply-To: <243027.patch.0c38ea414063@nixpkgs.nixlore.dev>
References: <243027@nixpkgs.nixlore.dev> <243027.patch.0c38ea414063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243027#discussion_r1262198428
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/nodehun/default.nix b/pkgs/development/tools/nodehun/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +, fetchFromGitHub
> +, lib
> +, nodePackages
> +, nodejs
> +, python3
> +}:
> +
> +buildNpmPackage rec {

Can we use the `finalAttrs` pattern with `buildNpmPackage` ?

Let me share a couple of useful links regarding this:

1. History: https://discourse.nixos.org/t/avoid-rec-expresions-in-nixpkgs/8293
2. Documentation: https://nixos.org/manual/nixpkgs/unstable/#mkderivation-recursive-attributes
3. Recent example of implementation: https://github.com/NixOS/nixpkgs/compare/17f96f7b978e61576cfe16136eb418f74fab9952..9e6ea843e473d34d4f379b8b0d8ef0425a06defe
