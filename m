From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matterhorn: fix build
Date: Wed, 08 Jul 2020 06:05:53 +0000
Message-ID: <92618.rc451303303@nixpkgs.nixlore.dev>
In-Reply-To: <92618.rc451237255@nixpkgs.nixlore.dev>
References: <92618@nixpkgs.nixlore.dev> <92618.rc451237255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92618#discussion_r451303303
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -930,6 +930,9 @@ self: super: {
>    cabal2nix = generateOptparseApplicativeCompletion "cabal2nix" super.cabal2nix;
>    stack = generateOptparseApplicativeCompletion "stack" super.stack;
>  
> +  # matterhorn needs this
> +  Unique = doJailbreak super.Unique;

@Kiwi I'm sorry that you end up having to keep fixing this.

The nixpkgs haskell packages generally follow Stackage, which has major updates about every 3 to 6 months.  For packages that are in stackage, nixpkgs generally has good support, and you don't end up having to fix things too often.

For packages not in Stackage, it needs a lot more work from the nixpkgs maintainers to make sure everything compiles together.  You are much more likely to see packages failing that are not in stackage.

Also, users will sometimes go through and remove things like `doJailbreak` when they are no longer needed.  My guess is that at some point `Unique` was compiling correctly without `doJailbreak`, so someone removed.  Then possibly with a future update of `Unique` or stackage, version bounds were incorrect again, so it needs to be fixed again.

The easiest solution here is to get `Unique` (and possibly `matterhorn`) into Stackage.

If you don't want to do that, then possibly create issues upstream and urge the maintainers to make new releases that fix versioning problems.  Many packages have versions that are too strict, and really require frequent updates from their maintainers.  For maintainers that don't want to do this, they should use versions that are not as strict.

If upstream is not responsive, then we generally use `doJailbreak` here in nixpkgs, but it is the nixpkgs users responsibility to be vigilant when the package ends up breaking again.
