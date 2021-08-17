From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: Fix overriding + `overrideAttrs`
Date: Tue, 17 Aug 2021 16:38:07 +0000
Message-ID: <134463.rc690540659@nixpkgs.nixlore.dev>
In-Reply-To: <134463.rc690539646@nixpkgs.nixlore.dev>
References: <134463@nixpkgs.nixlore.dev> <134463.rc690539646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134463#discussion_r690540659
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
> @@ -2,7 +2,31 @@
> [...]
> +  defaultMkDerivationFromStdenv = import ./generic/make-derivation.nix { inherit lib config; };
> +
> +  # Low level function to help with overriding `mkDerivationFromStdenv`. One
> +  # gives it the old stdenv arguments and a "continuation" funciont, and
> +  # underneath the final stdenv argument it yields to the continuation to do
> +  # whatever it wants with old `mkDerivation` (old `mkDerivationFromStdenv`
> +  # applied to the *new, final* stdenv) provided for convience.
> +  withOldMkDerivation = stdenvSuperArgs: k: stdenvSelf: let

It's not the stdenv itself, but the arguments passed to `generic/default.nix`.
