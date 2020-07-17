From: "thomastjeffery" <thomastjeffery@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: There isn't a clear canonical way to refer to a specific package version.
Date: Fri, 17 Jul 2020 04:58:45 +0000
Message-ID: <93327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93327
X-GitHub-Login: thomastjeffery
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Context

The overwhelming majority of packages in the Nix ecosystem did not come from the Nix ecosystem. As such, the projects these packages are made to provide tend to use incompatible organization philosophies like version numbering.

Even so, users expect Nix to provide multiple instances of packages that are delineated by version number.

## Nix Design

In Nix, a package is described in two places:

1. The derivation: Somewhere in `nixpkgs/pkgs` is a `default.nix` that describes where to get the source, how to build it, and what files to keep.

2. The global attribute path: The package name is defined in `pkgs/top-level/all-packages.nix`. The name evaluates a nix expression using the derivation defined in `nixpkgs/pkgs/somewhere/package-name/default.nix`.

It is assumed that a derivation will be built from the latest source available. To update a package, the derivation is edited to build from a newer source version, tested, and the changes to the derivation are added to a git PR to be merged with `nixpkgs/master`.

It isn't uncommon for a derivation to depend on a different version of a package than what is provided by its `default.nix`. For example, many C/C++ programs do not build with the latest GCC.

When different versions of the same *project* are provided, they each need a unique derivation file and attribute path name.

It is recommended [in the manual](https://nixos.org/nixpkgs/manual/#sec-versioning) that extra package versions are created as separate derivations alongside the default derivation, and the version name is appended to the package name:

> If there is only one version of a package, its Nix expression should be named e2fsprogs/default.nix. If there are multiple versions, this should be reflected in the filename, e.g. e2fsprogs/1.41.8.nix and e2fsprogs/1.41.9.nix. The version in the filename should leave out unnecessary detail.

> All versions of a package must be included in all-packages.nix to make sure that they evaluate correctly.

For example, there currently exist the attribute paths `gcc6`, `gcc7`, `gcc8`, `gcc9`, and `gcc10` alongside `gcc`, which provides `gcc 9.2.0`.

## Nix Usage

When installing a package, a user will generally refer to its attribute path name, as defined in `all-packages.nix`.

When a user updates their system with `nixos-rebuild --upgrade [switch|boot]` or `nix-env -u [packagename|*]`, nix gets whatever derivations are defined in the latest `nixpkgs` commit.

> NOTE: This is made a little more complicated by channels. Just remember that channels refer to git branch names.

# Problem

It is fairly common for a user to want to use a different package version than the default one provided in their nix channel. In order to use it, the user must *find* it.

There are three ways this can be accomplished:

1. If there is already a derivation provided by the user's channel, the user need only find its attribute path name. This has gotten easier with `nix search`, but isn't always reliable. Usually, packages follow the naming convention of appending the version to the package name, but this is not always the case.

2. If there is *not* a derivation provided in the user's channel, the user must find a hash that points to the desired derivation version, and use pinning to refer to the package by hash.
The hash can be found using [this third-party tool](https://lazamar.co.uk/nix-versions/), and used as described [here.](https://github.com/NixOS/nixpkgs/issues/9682#issuecomment-658424656)

3. If there is not a derivation that provides the desired package version, the user much *create their own*. Suddenly, a user who just wanted to use a simple and elegant package manager needs to learn how to write a nix derivation, or at least how (and where) to modify an existing one and use that.
This is usually done by checking out `nixpkgs/master`, and either altering the existing derivation (or a copy) to one that builds the desired package version.
This method is described [in the manual here.](https://nixos.org/nixpkgs/manual/#chap-quick-start)

None of these options is obvious, clear, canonical, and easy to use.

Discussion has been happening on this topic for about five years (off and on) here: #9682

---
GitHub: https://github.com/NixOS/nixpkgs/issues/93327
