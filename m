From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add `haskell.lib.incremental` utility
Date: Tue, 06 Dec 2022 15:27:11 +0000
Message-ID: <204020.rc1041120023@nixpkgs.nixlore.dev>
In-Reply-To: <204020@nixpkgs.nixlore.dev>
References: <204020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204020#discussion_r1041120023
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

On first reading, I thought this flag was going to be about `sdist`.
I've never understood why the directory is called `dist`. It is not for distributable files, although I can see a distant connection.

So for the output name, which I believe we should try to standardize beyond just haskellPackages, I think we should find a distinct name that isn't as distorted, so as not to disturb users who expect "distributable" files in such an output. https://github.com/NixOS/nixpkgs/pull/167670 uses a derivation name suffix `incrementalBuildArtifacts` rather than an output name, but it is rather distended. Perhaps that name could be distilled into something shorter.

(I hope my use of dist- words was not too distracting.)
