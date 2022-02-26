From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] callCabal2nix: Use stdenvNoCC
Date: Sat, 26 Feb 2022 12:51:32 +0000
Message-ID: <161961.rc815307945@nixpkgs.nixlore.dev>
In-Reply-To: <161961.patch.b4524d8eda7f@nixpkgs.nixlore.dev>
References: <161961@nixpkgs.nixlore.dev> <161961.patch.b4524d8eda7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161961#discussion_r815307945
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
> @@ -124,20 +124,17 @@ let
>    haskellSrc2nix = { name, src, sha256 ? null, extraCabal2nixOptions ? "" }:
>      let
>        sha256Arg = if sha256 == null then "--sha256=" else ''--sha256="${sha256}"'';
> -    in buildPackages.stdenv.mkDerivation {
> -      name = "cabal2nix-${name}";
> +    in buildPackages.runCommand "cabal2nix-${name}" {

Wondering why `buildPackages` was used here in the first place…
