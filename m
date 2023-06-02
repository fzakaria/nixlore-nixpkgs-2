From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notes: init at 2.2.0
Date: Fri, 02 Jun 2023 17:40:15 +0000
Message-ID: <223554.rc1214646314@nixpkgs.nixlore.dev>
In-Reply-To: <223554.patch.516ca7d8a332@nixpkgs.nixlore.dev>
References: <223554@nixpkgs.nixlore.dev> <223554.patch.516ca7d8a332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223554#discussion_r1214646314
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/notes/default.nix b/pkgs/applications/office/notes/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +, stdenv
> +, fetchFromGitHub
> +, cmake
> +, wrapQtAppsHook
> +, qtbase
> +}:
> +
> +stdenv.mkDerivation rec {

Hi!

Since this is a new derivation, I would immediately use the `finalAttrs` pattern here.

Let me share a couple of useful links regarding this:

1. History: https://discourse.nixos.org/t/avoid-rec-expresions-in-nixpkgs/8293
2. Documentation: https://nixos.org/manual/nixpkgs/unstable/#mkderivation-recursive-attributes
3. Recent example of implementation: https://github.com/NixOS/nixpkgs/compare/17f96f7b978e61576cfe16136eb418f74fab9952..9e6ea843e473d34d4f379b8b0d8ef0425a06defe

Feel free to let me know if you need some assistance.
