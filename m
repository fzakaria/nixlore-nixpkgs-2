From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fetchgit: inherit allowedRequisites in mkDerivation
Date: Sat, 11 Jun 2022 19:40:44 +0000
Message-ID: <177326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177326
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For an example use case, see https://github.com/NixOS/nixpkgs/pull/171223

###### Motivation

When maintainers override stages of `fetchgit` (e.g. `postPatch`) it is very easy for them to accidentally leak the outpath-hash of their current `stdenv` into `fetchgit`'s output, and therefore into the value they paste into `sha256`.

This is a problem, because the resulting expression will break whenever any change is made to `stdenv` or when anybody attempts to build the expression on a different platform than the one used by the original maintainer.

It is sometimes difficult to communicate to package maintainers why their expression is problematic.  Having `allowedRequisites` passed through makes it easier to do this: "look, when I set `allowedRequisites=[]` your package breaks; are you sure you meant to hardcode the hash of today's `x86_64-linux.stdenv` into your expression?"  Without this PR I have to change `fetchgit` in order to show them the problem, which makes it more likely that they will blow me off with "yeah, well, you screwed around with `fetchgit`'s internals; of course that broke things!"

###### Description of changes

Let's offer maintainers the option to check that they aren't making this mistake, by passing through `allowedRequisites`.

The default value is `null`: no checking, all/any requisites are allowed.

###### Broader issues

Almost as much of a problem is the fact that CI **does not catch** these problems.  The `fetchgit` is run only once, then its output goes into cachix, and all future builds (hydra, CI, ofborg) pull from cachix.

This is part of a larger problem with nixpkgs infra: there are parts of cachix which cannot be reproduced easily if they are lost. Once something goes into cachix, we never ever again reverify the procedure by which it was placed into cachix.  As a nixpkgser who regularly builds with `--option trusted-public-keys "" --option substituters ""` and `stdenv` overlays I seem to be one of the few who is aware of the scale of the problem.  Or maybe I'm just a crank. :wink:  Probably a bit of both.

###### Follow-up PRs

It might be worth a PR in staging which changes the default to `[]` (i.e. no requisites are allowed unless explicitly overridden) plus a backward-compatibility treewide to locally reverts i to `allowedRequisites=null` in any packages which currently need it.  This would ensure that more cases of this problem don't wind up in nixpkgs unless maintainers deliberately override the check (which will attract the attention of reviewers and hopefully result in a comment justifying the exception).

I volunteer run the `nix-build --option substituters "" release.nix` from an empty `/nix/store` in order to find all packages needing an exception in the treewide.

###### Things done

- Built on platform(s)
  - [X] x86_64-linux
  - [x] aarch64-linux
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/177326
base-commit: c397df20d15bb76ff92baa78855740fd7fb51936
