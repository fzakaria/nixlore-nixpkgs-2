From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.clash-prelude: fix build by disabling tests
Date: Fri, 24 Jun 2022 14:15:25 +0000
Message-ID: <178868.rc906109239@nixpkgs.nixlore.dev>
In-Reply-To: <178868.patch.096ea49aa8b4@nixpkgs.nixlore.dev>
References: <178868@nixpkgs.nixlore.dev> <178868.patch.096ea49aa8b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178868#discussion_r906109239
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2604,4 +2604,7 @@ in {
>    purescript-ast = purescriptBrokenFlag (super.purescript-ast.overrideScope purescriptOverlay);
>  
>    purenix = super.purenix.overrideScope purescriptOverlay;
> +
> +  # tests use doctest-parallel which produces some errors during testing

A couple things:

- Could you rebase this on the `haskell-updates` branch?  We generally ask that all haskell-related PRs go to that branch.
- Are you sure that these doctests are failing because of some Nix/sandbox related reason, and not because they are actually broken for some reason?  Do you know why they are broken?  Does it make sense to have an upstream issue tracking this?
- It looks like `clash-prelude` is in `pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml`.  Could you remove it from that list and confirm that it no longer depends on any packages that are marked broken?
