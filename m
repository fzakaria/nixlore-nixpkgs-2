From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level/release-haskell.nix: test static linking as well
Date: Sat, 22 May 2021 13:08:49 +0000
Message-ID: <124025.rc637402215@nixpkgs.nixlore.dev>
In-Reply-To: <124025.patch.0fddf5bd5a3e@nixpkgs.nixlore.dev>
References: <124025@nixpkgs.nixlore.dev> <124025.patch.0fddf5bd5a3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124025#discussion_r637402215
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
> @@ -93,6 +96,16 @@ let
>          writers = testPlatforms.writers;
>        };
>  
> +      # test some statically linked packages to catch regressions
> +      # and get some cache going for static compilation with GHC
> +      pkgsStatic.haskellPackages = {
> +        inherit (staticHaskellPackagesPlatforms)

any suggestions on changes to this list? It shouldn't be too big, but some packages which are a) important and b) unlikely to break (or will degrade the quality of haskellPackages significantly if they break). Also maybe some kind of smaller tool which is a bit more complicated than `hello` could be a good idea.
