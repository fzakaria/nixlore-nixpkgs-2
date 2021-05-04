From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] stdenv.mkDerivation: overlay style overridable recursive attributes
Date: Tue, 04 May 2021 15:05:48 +0000
Message-ID: <119942.rc625863492@nixpkgs.nixlore.dev>
In-Reply-To: <119942.patch.0e00acafe9dc@nixpkgs.nixlore.dev>
References: <119942@nixpkgs.nixlore.dev> <119942.patch.0e00acafe9dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119942#discussion_r625863492
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -19,6 +19,58 @@ in rec {
> [...]
> +              #   overrideAttrs (self: super: {})
> +              # Which means the first parameter can be either self or super.
> +              # This is surprising, but far better than the confusion that would
> +              # arise from flipping an overlay's parameters in some cases.
> +              let x = f0 super;
> +              in
> +                if builtins.isFunction x
> +                then f0 self super # double call looks inefficient, but `f0 super` was a cheap thunk

Also maybe point out since `self` is the first arg currying coudn't help anyways.
