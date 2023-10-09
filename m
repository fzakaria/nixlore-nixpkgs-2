From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskellPackages: correctly distinguish build and host llvmPackages
Date: Mon, 09 Oct 2023 21:03:06 +0000
Message-ID: <260072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260072
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We in principle need `llvmPackages` inside `haskellPackages` in build and host variant:

* host for when haskell packages want to link against an LLVM version matching GHC's
* build for using LLVM tools, e.g. via `-fllvm`

Currently this is not the case, we just pass through `llvmPackages` from GHC which is currently equal to `pkgsBuildTarget.llvmPackages` **relative to GHC**:

```
nix-repl> pkgsCross.aarch64-multiplatform.haskellPackages.llvmPackages.libllvm
«derivation /nix/store/ldnjj9g0fcybbssx8c41xbxspcm019mr-llvm-12.0.1.drv»

nix-repl> pkgsCross.aarch64-multiplatform.llvmPackages.libllvm                 
«derivation /nix/store/bg2jricfw9rg5b11vai6vws8npgmpwxm-llvm-aarch64-unknown-linux-gnu-11.1.0.drv»
```

cc @Ericson2314

---
GitHub: https://github.com/NixOS/nixpkgs/issues/260072
