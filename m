From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add `haskell.lib.incremental` utility
Date: Tue, 06 Dec 2022 15:58:20 +0000
Message-ID: <204020.rc1041158133@nixpkgs.nixlore.dev>
In-Reply-To: <204020.rc1041120023@nixpkgs.nixlore.dev>
References: <204020@nixpkgs.nixlore.dev> <204020.rc1041120023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204020#discussion_r1041158133
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -26,6 +26,7 @@ in
>  , doBenchmark ? false
>  , doHoogle ? true
>  , doHaddockQuickjump ? doHoogle && lib.versionAtLeast ghc.version "8.6"
> +, doInstallDist ? false

I'm used to artifacts referring to what's typically already in the outputs, rather than the intermediate files that do not need to be exposed for a package to be useful.
How about `intermediate`?

> historic byproducts that were ancillary to the final outcome

Isn't this true of all software, no matter how complete?

> the `build` in `buildArtifacts` seems superfluous [...]

It may refer to `buildPhase`, but that's not obvious.
