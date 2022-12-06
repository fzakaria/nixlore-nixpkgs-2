From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add `haskell.lib.incremental` utility
Date: Tue, 06 Dec 2022 15:39:05 +0000
Message-ID: <204020.rc1041134592@nixpkgs.nixlore.dev>
In-Reply-To: <204020.rc1041120023@nixpkgs.nixlore.dev>
References: <204020@nixpkgs.nixlore.dev> <204020.rc1041120023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204020#discussion_r1041134592
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -26,6 +26,7 @@ in
>  , doBenchmark ? false
>  , doHoogle ? true
>  , doHaddockQuickjump ? doHoogle && lib.versionAtLeast ghc.version "8.6"
> +, doInstallDist ? false

I think `incrementalBuildArtifacts` can definitely be shortened to at least `buildArtifacts` (since they don't necessarily need to be used for incremental builds) and it's still an accurate name.  The question is if that could be shortened even further to just `build` or `artifacts`.

I would personally try to get away with shortening that to just `artifacts` since I believe that name has the right connotation: "artifacts" tends to mean historic byproducts that were ancillary to the final outcome (in both a programming context and non-programming context).  Also, the `build` in `buildArtifacts` seems superfluous since everything produced by a Nix derivation is part of a build of some sort.
