From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] tclPackages: init (draft)
Date: Fri, 02 Jun 2023 15:59:56 +0000
Message-ID: <235614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235614
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Motivated by this being requested [on Discourse](https://discourse.nixos.org/t/a-tcl-package-set/28071) by @nat-418, this is a draft of how TCL packages could be handled.

Supported is:
- A `tclPackages` attribute containing the packages for the default tcl version, these attributes are built by Hydra and findable from `nix search` and co.
- `tcl.pkgs`, `tcl-8_5.pkgs`, `tcl-8_6.pkgs` containing package sets for the respective tcl version
- A tcl package scope, with a `callPackage` always passing the correct version of `tcl`, `tclPackages`, `mkTclDerivation` and all tcl packages attributes themselves.
- Ability to extend these package sets using `.overrideScope' (self: super: { ... })`
- Ability to extend every package set at once using `config.tclPackagesExtensions = [ (self: super: { ... }) ]`
- A directory `pkgs/development/tcl-modules` to group together tcl packages

@nat-418: I have no intention of pushing this PR over the finish line, but feel free to use the commits from this PR as a base for your own PR. At least some tests and documentation is still needed before this could be mergeable.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/235614
base-commit: 067dcbbb4bc8df5ab61a48be7a83d8ddcdd4ca90
