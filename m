From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Overlay/overriding improvement plan
Date: Tue, 29 Sep 2020 13:48:56 +0000
Message-ID: <99100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99100
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nixpkgs overlays/overrides are way too hard to get right. Here's a seemingly innocent example:
```nix
self: super: {
  python2Packages = super.python2Packages.override (old: {
    overrides = pself: psuper: {
      myPythonPkg = pself.callPackage ./pkg.nix {};
    };
  });
}
```
But it has problems:
- `pkgs.pythonPackages` and `pkgs.python2.pkgs` won't contain the package, even though it should point to `pkgs.python2Packages`
- Multiple such overlays will override each other, only applying the latest one.

Here's a Haskell example:
```nix
self: super: {
  haskellPackages = super.haskellPackages.extend (hself: hsuper: {
    myHaskellPkg = hself.callPackage ./pkg.nix {};
  });
}
```
But it has problems:
- `.extend` doesn't properly work with `.override`, which other overlays might use, see https://github.com/NixOS/nixpkgs/issues/26561
- Again, `pkgs.haskell.packages.ghc883` won't contain the new package
- The amount of overlays that get evaluated with `.extend` is *quadratic*. Every new `.extend` access evaluates all previous overlays again.

And this is just two package sets. There's also:
- The `pkgs.linuxPackages` set, which uses `lib.makeExtensible` for allowing overrides with `.extend`, but not with `.override`
- The `lib.makeScope` mechanism, which creates a new scope that can be extended with `.overrideScope'`, which works very much the same as `.extend`. Don't use `.overrideScope` though, that has its arguments flipped around.
- The nixpkgs function `pkgs.appendOverlays` which works very much the same as `pkgs.extend`, except for multiple overlays
- `pkgs.perlPackages` doesn't support overriding with scoped overlays at all. You need to use `super.perlPackages.<pkg>` to refer to a previous perl package, or `self.perlPackages.<pkg>` for final ones
- Pretty much every package set uses its own way to provide overrides (and some don't allow that at all), and it's impossible to know how it should be used by looking at the source code
- How derivations themselves get overridden, there's both `.override`, `.overrideAttrs` and `.overrideDerivation`, and it's hard to know which one is right
- Overriding derivations can be misleading. People try to use `.overrideAttrs (old: { version = "1.2"; })` and wonder why it doesn't override the version
- Knowing when to use `self` and `super` is very tricky. And sometimes very intuitive. In fact, using `self` to avoid infinite recursion can sometimes even introduce inconsistencies.

**It's just a big mess!**

---

This issue should serve as a place to track this problem and how it can be improved. I myself have thought about this a bunch, and will soon elaborate my idea to fix all these problems in a subsequent comment.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/99100
