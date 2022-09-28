From: "danielbarter" <danielbarter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cross compiling with clang and GNU C++ standard library is broken
Date: Wed, 28 Sep 2022 23:41:02 +0000
Message-ID: <193430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193430
X-GitHub-Login: danielbarter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

```
${pkgs.pkgsCross.aarch64-multiplatform.llvmPackages_latest.stdenv.cc}/nix_support/libcxx-cxxflags
```
is empty. It should contain flags which tell clang where the corresponding headers in the `gcc` package are. I think this is an issue with `gccForLibs` not being passed into the `cc-wrapper` derivation, but I don't know enough about how `pkgsCross` works to diagnose further.

### Steps To Reproduce
Steps to reproduce the behavior:
1. build `pkgs.pkgsCross.aarch64-multiplatform.llvmPackages_latest.stdenv.cc` and look in `nix-support`.

### Expected behavior

`nix-support/libcxx-cxxflags` should contain arguments which tell clang where the headers are

---
GitHub: https://github.com/NixOS/nixpkgs/issues/193430
