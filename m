From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: clang-tidy no longer include in llvm 13
Date: Wed, 24 Nov 2021 21:43:57 +0000
Message-ID: <147302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147302
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

```
$ nix-shell -p clang-tools --run 'clang-tidy --help'
/nix/store/8v1mjgjahw321256p3ndl8mpk2gmnlx6-clang-tools-13.0.0/bin/clang-tidy: line 27: /nix/store/avxqsg0jzw64m6imirvwyif2mjr5dl1m-clang-13.0.0/bin/clang-tidy: No such file or directory
```

While llvmPackages_12.clang-unwrapped still has clang-tidy, llvmPackages_13 no longer has it.
I assume we have to switch our build system to be llvm components: https://github.com/archlinux/svntogit-packages/blob/packages/clang/trunk/PKGBUILD

Rather than changing to the clang directory and build tools from there.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/147302
