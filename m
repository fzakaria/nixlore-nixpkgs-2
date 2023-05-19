From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: ghcWithPackages needs buildHaskellPackages scope
Date: Fri, 19 May 2023 14:28:22 +0000
Message-ID: <230149.rc1199029979@nixpkgs.nixlore.dev>
In-Reply-To: <230149.rc1186603908@nixpkgs.nixlore.dev>
References: <230149@nixpkgs.nixlore.dev> <230149.rc1186603908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230149#discussion_r1199029979
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
> @@ -281,7 +281,7 @@ in package-set { inherit pkgs lib callPackage; } self // {
>      # GHC is setup with a package database with all the specified Haskell packages.
>      #
>      # ghcWithPackages :: (HaskellPkgSet -> [ HaskellPkg ]) -> Derivation
> -    ghcWithPackages = self.callPackage ./with-packages-wrapper.nix {

The mistake is most apparent for `pkgsCross.ghcjs.haskellPackages.ghcWithPackages` were it'd try to build `bash` for `javascript-unknown-ghcjs`. This doesn't really work as a test though, since such a derivation won't finish building even after this change due to the `ranlib` problem on that platform.

A test would be an execution test of a cross-compiled ghc with packages environment, *but* since it relies on shell wrappers and qemu user emulation can't intercept `fork()` it is not really possible to write a good test for this at the moment, I think.
