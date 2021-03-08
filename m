From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Hercules CI updates
Date: Mon, 08 Mar 2021 00:24:00 +0000
Message-ID: <115330.rc589112529@nixpkgs.nixlore.dev>
In-Reply-To: <115330.patch.fdfbd17b7072@nixpkgs.nixlore.dev>
References: <115330@nixpkgs.nixlore.dev> <115330.patch.fdfbd17b7072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115330#discussion_r589112529
X-GitHub-Login: cdepillabout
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

Two small nitpicks:

- Could you just mark `hercules-ci-cli` as unbroken in `configuration-hackage2nix.nix` rather than using `unmarkBroken` here?  Normally we avoid using `unmarkBroken` in this file.
- It looks like you've added a patch for `hercules-ci-agent`.  Would it be possible to use `fetchpatch` to pull this from upstream instead of adding it to nixpkgs?  Alternatively, aren't you guys the maintainers of cachix?  Could you make a new release of cachix rather than patch it up in nixpkgs?

Other than that, this LGTM.
