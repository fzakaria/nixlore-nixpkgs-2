From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libunwind: fails to bootstrap with musl
Date: Mon, 26 Dec 2022 13:28:06 +0000
Message-ID: <207830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207830
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am probably phrasing this poorly, but when trying to bootstrap an LLVM package set with `musl`, `libunwind` fails to build (see below for details).

This used to work with older versions of nixpkgs, eg. rev 942da65b07023a3a7c5f8a6c58e40781d0f1e748 builds fine.
Sadly, the build is broken in typisal nixpkgs ways like `infinite recursion` errors and the like that are (probably) unrelated but make this issue hard and time-consuming to bisect with brute force, so my hope is that someone more knowledgeable will be able to pinpoint this quicket.

### Steps To Reproduce
Steps to reproduce the behavior:
```
nix-build -E 'with import ./. {overlays = [(final: prev: { llvmPackages = prev.llvmPackages_14; })]; }; pkgs.pkgsMusl.pkgsLLVM.libunwind'
```

### Build log
```
Make Error at src/CMakeLists.txt:99 (message):
  Compiler doesn't support generation of unwind tables if exception support
  is disabled.  Building libunwind DSO with runtime dependency on C++ ABI
  library is not supported.
```

For the full build log, see https://gist.github.com/kampka/e4c0e1e3797647ed0061d4f392197e15

### Notify maintainers
@primeos  @lovek323 @7c6f434c @dtzWill @Ericson2314 @sternenseemann 

( picked the list from #171047 , hope thats OK)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/207830
