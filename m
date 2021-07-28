From: "hexagonal-sun" <hexagonal-sun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Darwin Application Launcher creation expression
Date: Wed, 28 Jul 2021 21:49:04 +0000
Message-ID: <131891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131891
X-GitHub-Login: hexagonal-sun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Motivation for this change
Most applications in `nixpkgs` seem to lack nice application launchers for Darwin users.  This is an attempt to create a nix expression that facilitates easy Darwin application launcher (DAL) creation.  Hopefully this  will encourage `nixpkgs` contributes to create more DALs.

Still things to do, so marked as draft for now to gain some initial feedback.

##### Prior Art

This is mainly based upon two pieces of work: [the `make-desktopitem` nix expression](https://github.com/NixOS/nixpkgs/tree/master/pkgs/build-support/make-desktopitem) and [MacPorts' `pkg` module](https://github.com/macports/macports-ports/blob/master/_resources/port1.0/group/app-1.0.tcl).

###### Things done / todo

- [x] Package up `makeicns` that allows creation of Apple `icns` files from other image files.
- [x] Create a basic application launcher expression
- [x] Test with a simple package (I've used `element-desktop`).
- [x] Use `makeicns` in the `make-darwin-application` expression to create icons from other files. The precedent seems to be that applications themselves need to run any programs for icon conversion; therefore leave that task to each package. 
- [x] Ensure that `make-darwin-application` only executes on Darwin systems. Since this expression produces a list of commands, they can be optionally added by packages with: `lib.optionalString stdenv.isDarwin darwinAppCmds`, see example usage.
- [x] Add example usage.  This PR includes example usage for adding a Darwin launcher to the `element-desktop` package.
- [ ] Address any comments/feedback.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/131891
base-commit: 18c9cc40903731f16b3b27e2b972fe3d64be2d38
