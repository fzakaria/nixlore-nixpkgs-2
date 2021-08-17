From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: Fix overriding + `overrideAttrs`
Date: Tue, 17 Aug 2021 16:10:50 +0000
Message-ID: <134463.rc690519643@nixpkgs.nixlore.dev>
In-Reply-To: <134463.patch.f110a182a660@nixpkgs.nixlore.dev>
References: <134463@nixpkgs.nixlore.dev> <134463.patch.f110a182a660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134463#discussion_r690519643
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
> @@ -48,6 +48,10 @@ let lib = import ../../../lib; in lib.makeOverridable (
>  
>  , # The platform which build tools (especially compilers) build for in this stage,
>    targetPlatform
> +
> +, # The implementation of `mkDerivation`, parameterized with the final stdenv so we can tie the knot.
> +  # This is convient to have as a parameter so the stdenv "adapters" work better
> +  mkDerivationFromStdenv ? import ./make-derivation.nix { inherit lib config; }

Is it necessary to give a default value given that `mkDerivationFromStdenv-super` defaults to `defaultMkDerivationFromStdenv` in `adapters.nix`?
