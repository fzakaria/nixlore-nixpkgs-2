From: "dariof4" <dariof4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Lisp-module's build-asdf-system's flags attribute is ignored.
Date: Mon, 22 May 2023 18:00:56 +0000
Message-ID: <233465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233465
X-GitHub-Login: dariof4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The flags attribute of build-asdf-system overriden by an empty list even when it is set.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set the flags attribute in a derivation that uses build-asdf-system
2. `nix eval` the flags attribute of the derivation
3. The attribute is set to an empty list

### Expected behavior
The flags attribute is equal to what was set in the derivation.

### Additional context
Here's a random example of a derivation with a flags attribute where `nix eval flags` returns an empty list:
```
{ pkgs ? import <nixpkgs> { } }:

pkgs.sbcl.buildASDFSystem {
  pname = "tuple";
  version = "b74bd067d";
  flags = [ "some" "random" "flags" ];
  src = pkgs.fetchzip {
    url = "https://fossil.galkowski.xyz/tuple/tarball/b74bd067d4533ac0/tuple.tar.gz";
    sha256 = "0dk356vkv6kwwcmc3j08x7143549m94rd66rpkzq8zkb31cg2va8";
  };

}
```
I'm trying to update the nyxt package to 3.0.0, but it's failing with a `Heap exhausted during garbage collection`, so I'd need to run with a larger dynamic memory size using the `--dynamic-space-size` flag, but when I try to set the flags attribute it gets overriden by an empty list.
It seems like the problem is in `nix-cl.nix`, specifically in this piece of code (and probably the others like it that do `body // spec`):
```
  commonLispPackagesFor = spec:
    let
      build-asdf-system' = body: build-asdf-system (body // spec);
    in pkgs.callPackage ./packages.nix {
      inherit spec quicklispPackagesFor;
      build-asdf-system = build-asdf-system';
    };
```
it seems like the flags attribute in `body` gets overriden by the one set in `spec`, since swapping them around fixes the issue (though it may undesired effects, I'm not sure).
### Notify maintainers

@raskin @lukego @nagy @uthar @hraban

### Metadata
Not relevant.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/233465
