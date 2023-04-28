From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskellPackages.mkDerivation: New `intermediates` output
Date: Fri, 28 Apr 2023 10:13:31 +0000
Message-ID: <227985.rc1180218079@nixpkgs.nixlore.dev>
In-Reply-To: <227985.patch.1535bd0c58e0@nixpkgs.nixlore.dev>
References: <227985@nixpkgs.nixlore.dev> <227985.patch.1535bd0c58e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227985#discussion_r1180218079
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -93,6 +95,10 @@ in
>    # This can make it slightly faster to load this library into GHCi, but takes
>    # extra disk space and compile time.
>    enableLibraryForGhci ? false
> +  # Set this to a previous build of this same package to reuse the intermediate
> +  # build products from that prior build as a starting point for accelerating
> +  # this build
> +, previousIntermediates ? null

New arguments should also be documented in the nixpkgs manual.
