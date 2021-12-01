From: "sbourdeauducq" <sbourdeauducq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: llvm-config is unusable with static libraries and cross compilation
Date: Wed, 01 Dec 2021 10:28:15 +0000
Message-ID: <148117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148117
X-GitHub-Login: sbourdeauducq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When cross-compiling LLVM, the produced llvm-config-native breaks when attempting to use it for the static libraries. The error messages are:

```
llvm-config: error: missing: /nix/store/bn4y633qrdc6972q6bdalvbawx8mv40p-llvm-aarch64-unknown-linux-gnu-12.0.1-dev/lib64/libLLVMDemangle.a
llvm-config: error: missing: /nix/store/bn4y633qrdc6972q6bdalvbawx8mv40p-llvm-aarch64-unknown-linux-gnu-12.0.1-dev/lib64/libLLVMSupport.a
...
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. ``nix-build -A pkgsCross.aarch64-multiplatform.llvm_12.dev``
2. ``./result-dev/bin/llvm-config-native --link-static --libs``

Tested on current nixpkgs master (43ed12450ef5f6d6388ad5164a9f874a5e3b2f62)

### Expected behavior
Paths to the correct LLVM libraries are printed.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/148117
