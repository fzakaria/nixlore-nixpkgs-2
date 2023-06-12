From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] [RFC 140] Simple package paths, part 1b: Enabling the directory structure
Date: Mon, 12 Jun 2023 22:18:43 +0000
Message-ID: <237439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237439
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> **Note**
> This was reviewed by and merged on 2023-09-05 15:30 CEST with the [Nixpkgs Architecture Team](https://nixos.org/community/teams/nixpkgs-architecture.html) and others that joined the call!

### Context

This is the [first part](https://github.com/NixOS/rfcs/blob/master/rfcs/0140-simple-package-paths.md#pr-1-the-directory-structure) of the implementation of the accepted [RFC 140](https://github.com/NixOS/rfcs/pull/140), the introduction of the new directory structure. Note that this was split up into Part 1a (https://github.com/NixOS/nixpkgs/pull/250885) and Part 1b (this PR). The second part will be done afterwards, it's draft can be found here: https://github.com/NixOS/nixpkgs/pull/211832. This is hopefully only the first of many quality-of-life improvements to Nixpkgs by the [Nixpkgs Architecture Team](https://nixos.org/community/teams/nixpkgs-architecture.html).

### Overview

This RFC introduces the new `pkgs/by-name` directory, which makes it possible to add a new top-level package by just declaring it in `pkgs/by-name/${prefix}/${name}/package.nix`, where `name` is the attribute name the package should be exposed as, and `prefix` is the lowercased two-letter prefix of the attribute name. This means that for a lot of packages there's no more need to find an appropriate location for the file in the loosely categorized `pkgs/` hierarchy, and no more editing of the `all-packages.nix` file!

#### Restrictions
Note however that only a subset of packages may be using this new directory structure for now, extending this is future work for the Nixpkgs Architecture Team. In particular these requirements have to be met for an attribute to be defined in `pkgs/by-name`:
- It's at the top level, not allowed are packages from package sets like `pkgs.python3Packages.requests`.
- It's a derivation, not allowed are non-derivations like `pkgs.fetchFromGitHub`.
- It's defined using `callPackage`, not allowed are packages defined using functions like `python3Packages.buildPythonApplication`.

### Things done

- [x] Implement the automatic calling of packages in the `pkgs/by-name` directory and move `pkgs.hello` to it
  - [x] Working
  - [x] Optimised
  - [x] Tested
  - [x] Clean and documented code
- [x] Implement CI checks enforcing the structure and semantics of the `pkgs/by-name` directory 
  - [x] Working, you can run `nix-build -A tests.byName.nixpkgs`
  - [x] Is getting run by CI (see the checks in this PR)
    - [x] Invalid `pkgs/by-name` breaks CI ([example](https://github.com/NixOS/nixpkgs/actions/runs/6042323036/job/16397177271?pr=237439))
  - [x] Tested, you can run `nix-build -A tests.byName.tests`
  - [x] Clean and documented code
- [x] Update the contributor documentation for the `pkgs/by-name` directory and recommend using it for new packages
- [x] Add myself to relevant code owners entries

---
GitHub: https://github.com/NixOS/nixpkgs/pull/237439
base-commit: f67a4c3f12a72f474a4349f6255f4a0b24b805ff
