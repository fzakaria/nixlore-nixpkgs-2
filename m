From: "guibou" <guibou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perf: Remove the quadratic behavior in haskellPackages.ghcWithPackages
Date: Tue, 04 Oct 2022 15:03:45 +0000
Message-ID: <194391.c1267147758@nixpkgs.nixlore.dev>
In-Reply-To: <194391@nixpkgs.nixlore.dev>
References: <194391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194391#issuecomment-1267147758
X-GitHub-Login: guibou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests should now pass (at least they pass locally).

As suggested by @FRidh, I replaced the `lib.closePropagation` by the new implementation (with a conditional based on the existence of `builtins.genericClosure`).

Looks like the behavior should be highly similar, except for the ordering of the results. There are not much usage of this function:

```
nixos/modules/services/audio/mopidy.nix:    paths = closePropagation cfg.extensionPackages;
pkgs/applications/editors/eclipse/default.nix:            filter (x: x ? isEclipsePlugin) (closePropagation plugins);
pkgs/development/compilers/yosys/default.nix:      paths = lib.closePropagation plugins;
pkgs/development/haskell-modules/hoogle.nix:  docPackages = lib.closePropagation
pkgs/development/haskell-modules/with-packages-wrapper.nix:  paths         = lib.filter (x: x ? isHaskellLibrary) (lib.closePropagation packages);
pkgs/development/idris-modules/with-packages.nix:let paths = lib.closePropagation packages;
pkgs/development/tools/misc/hydra/unstable.nix:    paths = with perlPackages; lib.closePropagation
pkgs/top-level/perl-packages.nix:  makeFullPerlPath = deps: makePerlPath (lib.misc.closePropagation deps);
```

A quick look makes me think that we may be safe to do this change on the complete nixpkgs. However it may trigger a massive rebuild, so perhaps it should be merged to another branch. What do you think?
