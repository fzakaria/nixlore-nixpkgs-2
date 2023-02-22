From: "SchrodingerZhu" <SchrodingerZhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documentation: how to setup a LLVM development environment
Date: Wed, 22 Feb 2023 18:07:12 +0000
Message-ID: <217724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217724
X-GitHub-Login: SchrodingerZhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

I found it is not trivial to setup a usable LLVM development environment.

I hope something like the following should work:

```
environment.systemPackages = with pkgs; [
     llvmPackages_latest.clangUseLLVM
     llvmPackages_latest.llvm
     llvmPackages_latest.openmp
     llvmPackages_latest.lld
     llvmPackages_latest.bintools
     llvmPackages_latest.libcxx
     llvmPackages_latest.libcxxabi
     llvmPackages_latest.compiler-rt
     llvmPackages_latest.libunwind
];
```
But this does not give the dev headers like:

```
/nix/store/mg7dmdj9nbijkys9ink0qi6gl5cpshk6-openmp-14.0.6-dev
```
Only when I enter the `nix shell` would the `*-dev` being populated. 

How to correctly setup the development environment?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/217724
