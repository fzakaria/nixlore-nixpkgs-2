From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Recursive overlays
Date: Tue, 25 Jul 2023 17:36:56 +0000
Message-ID: <245417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245417
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Is your feature request related to a problem? Please describe.**
Some packages are nested, e.g. `vimPlugins`, `mpvScripts`. Overlaying custom packages to these sets is a bit annoying, because you need to manually extend them.

**Describe the solution you'd like**
These package sets are already marked as such (with `recurseIntoAttr`), so it would be nice if they can be automatically merged recursively.

This way, you can just index your custom packages like this:

`pkgs.nix`
```nix
{ pkgs ? (import <nixpkgs>) { } }: {
  some = package;
  more = packages;
  mpvScripts = pkgs.lib.recurseIntoAttr {
    foo = pkgs.callPackage ./bar.nix { }
  };
}
```
And now you can just drop it straight into your overlays:

`configuration.nix`
```nix
nixpkgs.overlays = [ 
  final: prev: import ./pkgs.nix
];
```
**Describe alternatives you've considered**
For now, if you want to extend the packages inside these sets, you need to treat it specially with `.extend`:
```nix
_: prev: {
  vimPlugins = prev.vimPlugins.extend (_: _: {
    foo = bar;
  });
}
```
or for plain attribute sets, with `//`:
```nix
_: prev: {
  mpvScripts = prev.mpvScripts // {
    foo = bar;
  });
}
```
**Additional context**
Add any other context or screenshots about the feature request here.

**Priorities**

Add :+1: to [issues you find important](https://github.com/NixOS/nix/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/245417
