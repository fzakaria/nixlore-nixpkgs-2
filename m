From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Hercules CI updates
Date: Mon, 08 Mar 2021 10:20:58 +0000
Message-ID: <115330.rc589314259@nixpkgs.nixlore.dev>
In-Reply-To: <115330.rc589112529@nixpkgs.nixlore.dev>
References: <115330@nixpkgs.nixlore.dev> <115330.rc589112529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115330#discussion_r589314259
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1515,8 +1515,18 @@ self: super: {
> [...]
> +      (appendPatch
> +        (addBuildDepend super.cachix super.hercules-ci-cnix-store)
> +        ./patches/cachix-cnix.patch);
> +  };
> +
> +  hercules-ci-cli = generateOptparseApplicativeCompletion "hci" (
> +    # See hercules-ci-optparse-applicative in non-hackage-packages.nix.
> +    addBuildDepend (unmarkBroken super.hercules-ci-cli) super.hercules-ci-optparse-applicative

> * Could you just mark `hercules-ci-cli` as unbroken in `configuration-hackage2nix.nix` rather than using `unmarkBroken` here?  Normally we avoid using `unmarkBroken` in this file.

It seems to be marked as broken by the solver, which makes sense because the "hercules-ci-optparse-applicative" dependency isn't on hackage. Hackage2nix doesn't seem to allow me to explicitly mark a package as unbroken, which seems appropriate.

That package is a fork of `optparse-applicative` with a different name to avoid a ton of unnecessary rebuilds. It's not on hackage because I don't want to pollute the package list with a package that should be temporary.

> * It looks like you've added a patch for `hercules-ci-agent`.  Would it be possible to use `fetchpatch` to pull this from upstream instead of adding it to nixpkgs?  Alternatively, aren't you guys the maintainers of cachix?  Could you make a new release of cachix rather than patch it up in nixpkgs?

Hercules CI and Cachix are in different companies nowadays so we can each focus on one project. Normally Domen responds quickly, but this time he's left two PRs sitting for a couple of days, so I assume he's taking a bit of a break. The PR fixes the profiling build along with some tech debt between the two projects.
Meanwhile I do need these changes to build agent 0.8.0 properly and fix the build in Nixpkgs.

Pulling from upstream doesn't seem like a good idea because there's a chance he requests changes that will then make the patch unavailable in Nixpkgs.
