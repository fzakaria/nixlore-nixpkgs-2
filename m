From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: overridden haskellPackages.callPackage passes a haskellPackages that doesn't contain the added packages
Date: Tue, 24 Aug 2021 20:46:10 +0000
Message-ID: <135046.c904962205@nixpkgs.nixlore.dev>
In-Reply-To: <135046@nixpkgs.nixlore.dev>
References: <135046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135046#issuecomment-904962205
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This happens because `pkgs.haskellPackage.callPackage` also inherits the upper scope from `pkgs`, so `haskellPackages` will return whatever `pkgs.haskellPackages` is. Thus using an overlay to do the override will make this behave like you expect:
```nix
let
  pkgs = import <nixpkgs> {
    overlays = [
      (self: super: {
        haskellPackages = super.haskellPackages.override {
          overrides = self: super: { myPackage = self.servant; };
        };
      })
    ];
  };
in pkgs.haskellPackages.callPackage ({ haskellPackages }: haskellPackages.myPackage) { }
```
Note that I would not recommend to use `callPackage` in this way: It is specifically designed to pass individual derivations which it uses to attach extra data to passed derivations (which for example means you get working cross compilation almost for free). This does not work if you are passing entire package sets, so I'd discourage it in normal cases.

Given `callPackage`s semantics this is a maybe surprising, but expected behavior. Because it only affects fringe (ab)use of `callPackage`, I'm personally hesitant to add extra special cased code to prevent users from shooting themselves in the foot in this way.

What are you using this for exactly? Possibly just adding an `haskellPackages = self;` attribute to `haskellPackages` could be an effictive workaround, but I'm not a 100% sold yet.
