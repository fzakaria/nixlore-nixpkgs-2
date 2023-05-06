From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: ghcWithPackages needs buildHaskellPackages scope
Date: Sat, 06 May 2023 03:00:10 +0000
Message-ID: <230149.rc1186603908@nixpkgs.nixlore.dev>
In-Reply-To: <230149.patch.391a9612d81f@nixpkgs.nixlore.dev>
References: <230149@nixpkgs.nixlore.dev> <230149.patch.391a9612d81f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230149#discussion_r1186603908
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
> @@ -281,7 +281,7 @@ in package-set { inherit pkgs lib callPackage; } self // {
>      # GHC is setup with a package database with all the specified Haskell packages.
>      #
>      # ghcWithPackages :: (HaskellPkgSet -> [ HaskellPkg ]) -> Derivation
> -    ghcWithPackages = self.callPackage ./with-packages-wrapper.nix {

I don't think I have enough knowledge about cross-compiling to be able to judge this PR.  But I do have a couple questions that will hopefully be helpful for my understanding:

1.  I'm guessing that some of the arguments to https://github.com/NixOS/nixpkgs/blob/c66d7f97164b608972a15bc0936fce9a53bf4c66/pkgs/development/haskell-modules/with-packages-wrapper.nix specifically need to come from `buildHaskellPackages` instead of `self`.  Which arguments?  `stdenv` and `hoogleWithPackages`?

2. Can you give an example of how you'd call `ghcWithPackages` in some way where it would break when using `self.callPackage` (as currently in `master`), but not when using `buildHaskellPackages.callPackage` (as in this PR)?

Also, I guess it might be good to have a test for this, just so we don't accidentally lose this change.  Although I don't have a good feeling for how easy it would be to write or maintain.
