From: "dfordivam" <dfordivam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ghcjs: init at 8.10.7
Date: Wed, 08 Sep 2021 06:11:27 +0000
Message-ID: <137066.rc704076612@nixpkgs.nixlore.dev>
In-Reply-To: <137066.rc704062515@nixpkgs.nixlore.dev>
References: <137066@nixpkgs.nixlore.dev> <137066.rc704062515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137066#discussion_r704076612
X-GitHub-Login: dfordivam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.10.7.nix b/pkgs/development/compilers/ghc/8.10.7.nix
> @@ -156,6 +156,10 @@ stdenv.mkDerivation (rec {
>      # upstream patch. Don't forget to check backport status of the upstream patch
>      # when adding new GHC releases in nixpkgs.
>      ./respect-ar-path.patch
> +
> +    # In order to build ghcjs packages, the Cabal of the ghc used for the ghcjs
> +    # needs to be patched. Ref https://github.com/haskell/cabal/pull/7575
> +    ./cabal-ghcjs-support.patch

Yes there is a commit, but it is in Cabal package, and in the ghc code it is present in "libraries/Cabal" path, so applying patch will not work. (unless we patch the paths in the patch)
