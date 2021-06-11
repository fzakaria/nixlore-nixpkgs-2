From: "sableseyler" <sableseyler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: LLVM: Invalid value for `LLVM_INSTALL_PREFIX` due to incorrect number of `get_filename_component` lines in `LLVMConfig.cmake`
Date: Fri, 11 Jun 2021 10:21:04 +0000
Message-ID: <126583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126583
X-GitHub-Login: sableseyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Since the LLVM split into multiple outputs, `${llvmPackages.llvm.dev}/lib/cmake/llvm/LLVMConfig.cmake` is being produced with too many `get_filename_component` lines at the top. This results in ascending a level of the path too many times, producing a value of `/` or `/nix` in `LLVM_INSTALL_PREFIX`, instead of the correct value of `/nix/store/somehash-llvm-etc`. This has significant consequences for static-linked builds of other things (such as Terra, which is a professional concern of mine).

**To Reproduce**
Steps to reproduce the behavior:
1. Build `llvmPackages_<n>.llvm.dev` (I did `llvmPackages_10.llvm.dev`, as that's what I'm using for Terra) in any commit from 7869d165451 on.
2. Open `/lib/cmake/llvm/LLVMConfig.cmake` within that, and observe that you have six or seven `get_filename_component` lines instead of the correct four.
3. Optionally build something that uses the value of `LLVM_INSTALL_PREFIX` and stuff a print into it, noting that it outputs as `/` or `/nix`.

**Expected behavior**
- `/lib/cmake/llvm/LLVMConfig.cmake` should contain exactly four `get_filename_component` lines near the top of the file.
- `LLVM_INSTALL_PREFIX` should resolve to the derivation's output directory (`/nix/store/whatever`).

**Notify maintainers**
@lovek323 @7c6f434c @dtzWill @thefloweringash

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.37, NixOS, 21.11pre294109.fbfb79400a0 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.12`
 - channels(root): `"nixos-21.11pre294109.fbfb79400a0, nixos-20.09-20.09.4306.1a40a7254ea"`
 - channels(seylerius): `"home-manager, nixos-20.09-20.09.4306.1a40a7254ea, nixpkgs-master, nur"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - llvmPackages
  - llvmPackages_10.llvm
  - llvmPackages.llvm
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/126583
