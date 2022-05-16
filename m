From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?tartan:_does_not_build_with_llvmPackages_=E2=89=A5_10?=
Date: Mon, 16 May 2022 19:12:23 +0000
Message-ID: <173302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173302
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-build -A tartan` on Linux

### Build log
```
llvm-config found: YES (/nix/store/nx5azfkswyqg5j5ynciwkcld9nm5b8g2-llvm-11.1.0-dev/bin/llvm-config) 11.1.0
Run-time dependency LLVM found: YES 11.1.0

meson.build:28:4: ERROR: C++ header 'clang/AST/Expr.h' not usable
```

### Additional context
- I can build it if I replace `llvmPackages` with an older branch (e.g. 9): `nix-build -E 'let pkgs = import ./. {}; in pkgs.tartan.override { llvmPackages = pkgs.llvmPackages_9; }'`

- The build system [tries to find the header in `libllvm`](https://gitlab.freedesktop.org/tartan/tartan/-/blob/master/meson.build#L28), which is weird, when the header is from libclang. But again, it works with older `llvmPackages`.

- Meson uses `llvm-config` program to find the dependency: https://github.com/mesonbuild/meson/blob/459970b55ffe28c0fc8ef03b41c0c8fbb6ae0139/mesonbuild/dependencies/dev.py#L202

- Looking at changes between `llvmPackages.libllvm_{9,10}.dev`, I do not see anything suspicious. Nor is there any meaningful difference between the output of `llvm-config --cflags`.

### Metadata

At ea69f79829972187ecf6c1eaede4ce7a15d81736

---
GitHub: https://github.com/NixOS/nixpkgs/issues/173302
