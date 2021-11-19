From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: clang-tools is broken (again)
Date: Fri, 19 Nov 2021 19:15:54 +0000
Message-ID: <146659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146659
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The wrapper script created by clang-tools is broken again. Previous issue: https://github.com/NixOS/nixpkgs/issues/128909.

### Steps To Reproduce
```
$ cd nixpkgs
$ git checkout 7fad01d9d5a3f82081c00fb57918d64145dc904c  # nixpkgs-unstable @ 2021-11-17
$ nix-build -A clang-tools && ./result/bin/clangd
/nix/store/pkc8gzxdxp71b0x8940kgjc1h2m4qzd0-clang-tools-13.0.0
./result/bin/clangd: line 27: /nix/store/1f8vwdir1p2z48ppqm6zcm29y73r2q1x-clang-13.0.0/bin/clangd: No such file or directory
```

### Expected behavior
clang-tools should be built correctly so that it (`clangd`, `clang-tidy` etc.) can be started/used.

### Additional context
I briefly looked at the llvmPackages v12 and v13 Nix expressions (`$EDITOR pkgs/development/compilers/llvm/1{2,3}/clang/default.nix`) since the last clang-tools fix was in the v12 package. There are enough changes that I'm unable to mentally cherry-pick the fix for v12 onto v13. I'm not sure why/when v13 diverged enough from v12 to break the package.

### Notify maintainers
@aherrmann

---
GitHub: https://github.com/NixOS/nixpkgs/issues/146659
