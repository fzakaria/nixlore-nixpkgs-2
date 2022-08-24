From: "avieth" <avieth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.lib.makePackageSet: all-cabal-hashes can be a directory
Date: Wed, 24 Aug 2022 18:29:34 +0000
Message-ID: <188203.rc954150972@nixpkgs.nixlore.dev>
In-Reply-To: <188203.rc954117309@nixpkgs.nixlore.dev>
References: <188203@nixpkgs.nixlore.dev> <188203.rc954117309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188203#discussion_r954150972
X-GitHub-Login: avieth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
> @@ -137,9 +137,15 @@ let
>      '';
>  
>    all-cabal-hashes-component = name: version: buildPackages.runCommand "all-cabal-hashes-component-${name}-${version}" {} ''

Sure, will add some comments.

> Also, just curious, but how are you making use of this?

We read a `flake.lock` to get the details about the `all-cabal-hackage` revision we're using (the `commercialhaskell` owned repository), and then we use that to `fetchTarball` and pass it as an `all-cabal-hashes` override. The goal is to use the flake input locking as a mechanism for updating the hackage revision that we use. But that gives us a directory, not a tarball, so it won't work without this patch.
