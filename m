From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: overridden haskellPackages.callPackage passes a haskellPackages that doesn't contain the added packages
Date: Sat, 28 Aug 2021 13:12:00 +0000
Message-ID: <135046.c907624687@nixpkgs.nixlore.dev>
In-Reply-To: <135046@nixpkgs.nixlore.dev>
References: <135046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135046#issuecomment-907624687
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I thought that passing haskellPackages instead of all the individual derivations would be more robust.

`callPackage` will enforce a consistent scope already. Also you don't need to explicitly add `ghc` if you use the `mkDerivation` provided by `haskellPackages`.

Another thing is that it's not wise to assume that your haskell package set is called `haskellPackages` since that is just the default set (granted the one you're most likely to be using). Therefore I think it is probably not a good idea to add a workaround for your issue: It would be quite weird if `haskell.packages.ghc901.callPackages ({ haskellPackages }: haskellPackages)` did return `haskell.packages.ghc901` itself, as it isn't called that.

> Is there any documentation I missed for this?

Not really, package set scoping is a bit underdocumented I'd say:

* Explains `callPackage` in general: <https://nixos.org/guides/nix-pills/callpackage-design-pattern.html>
* The basic idea is explained here: <https://github.com/NixOS/nixpkgs/blob/2250e82c70df0cdfaa2bf4fa56b90035c4a5a929/lib/customisation.nix#L199-L218>; However `haskellPackages` uses a [different implementation](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/haskell-modules/make-package-set.nix) from this.
