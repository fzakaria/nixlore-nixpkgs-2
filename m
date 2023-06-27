From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sexp: init at 0.8.6
Date: Tue, 27 Jun 2023 16:22:47 +0000
Message-ID: <239889.rc1244023686@nixpkgs.nixlore.dev>
In-Reply-To: <239889.patch.d8c6a48180ef@nixpkgs.nixlore.dev>
References: <239889@nixpkgs.nixlore.dev> <239889.patch.d8c6a48180ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239889#discussion_r1244023686
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sexp/default.nix b/pkgs/development/libraries/sexp/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +, cmake
> +, fetchFromGitHub
> +, gtest
> +, pkg-config
> +, zlib
> +}:
> +
> +stdenv.mkDerivation rec {

I think we should use the `finalAttrs` pattern here.

Since this is your first PR, let me share a couple of useful links regarding this:

1. History: https://discourse.nixos.org/t/avoid-rec-expresions-in-nixpkgs/8293
2. Documentation: https://nixos.org/manual/nixpkgs/unstable/#mkderivation-recursive-attributes
3. Recent example of implementation: https://github.com/NixOS/nixpkgs/compare/17f96f7b978e61576cfe16136eb418f74fab9952..9e6ea843e473d34d4f379b8b0d8ef0425a06defe

Cheers.
