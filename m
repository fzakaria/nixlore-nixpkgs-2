From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Infinite recursion in targetPackages.stdenv for LLVM cross targets
Date: Sun, 07 Mar 2021 18:19:39 +0000
Message-ID: <115348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115348
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Cannot peer into `targetPackages.stdenv` when cross-compiling from a GCC build platfrom to an LLVM platform. 
Or I'm doing something wrong.

**To Reproduce**
```
let
  system = builtins.currentSystem;
  pkgs = import ./. {
    localSystem = {
      inherit system;
      useLLVM = false;
    };
    crossSystem = {
      inherit system;
      useLLVM = true;
    };
  };
in pkgs.targetPackages.stdenv.cc
```

**Additional context**
Would be nice to inspect targetPackages.stdenv to build a compiler wrapper for Nim - #115195

**Notify maintainers**
@Ericson2314

**Metadata**
 - system: `"aarch64-linux"`
 - host os: `Linux 5.7.19, NixOS, 21.03.20210126.79e5761 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20201201_5a6ddb3`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/115348
