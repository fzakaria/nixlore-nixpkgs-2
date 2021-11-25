From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: clangStdenv can't produce c++ binaries on x86_64-linux
Date: Thu, 25 Nov 2021 08:27:08 +0000
Message-ID: <147342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147342
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that `clangStdenv` is unable to produce c++ binaries. The reason being that there's a mismatch between compiler and binutils.

```
nix-repl> llvmPackages_10.bintools.bintools
«derivation /nix/store/bjp4rhvbr06xnfsy61kqxla3hsxdjmvb-llvm-binutils-10.0.1.drv»

nix-repl> llvmPackages_10.stdenv.cc.bintools.bintools
«derivation /nix/store/jl9gi8jxn2bdqvwcjibrjrh2yfwnq3cp-binutils-2.35.2.drv»
```

this is terrible because the gcc binutils wrapper will add things like `-lgcc` to LD_FLAGS which makes linking impossible as there isn't a corresponding library available.

probably related: #142901

---
GitHub: https://github.com/NixOS/nixpkgs/issues/147342
