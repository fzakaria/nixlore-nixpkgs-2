From: "rignet-bicteg" <rignet-bicteg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: macOS pyqt5 llvmPackages_5 stdenv
Date: Mon, 29 Nov 2021 08:05:59 +0000
Message-ID: <147817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147817
X-GitHub-Login: rignet-bicteg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I want to install the `python-lsp-server` on macOS Monterey aarch64. I get a

```
error: Package ‘compiler-rt-5.0.2’ in /nix/store/jimk6g4348kvfsvd9q4sh37dpxdpgjzw-nixpkgs-22.05pre334335.9c191ebcdfe/nixpkgs/pkgs/development/compilers/llvm/5/compiler-rt/default.nix:92 is marked as broken, refusing to evaluate.
```

The `qt5` dependency is used during the checkPhase. When I dig in deeper and change the `llvmPackages_5` of `qt5.12` to `llvmPackages_11` I get the following error:

```
Project ERROR: Cannot run compiler 'clang++'. Output:
===================
clang version 11.1.0
Target: aarch64-apple-darwin
Thread model: posix
InstalledDir: /nix/store/3zy8k5xl5s9cmcghgd90c05dga0j5h6a-clang-11.1.0/bin
clang-11: warning: no such sysroot directory: '-single_module' [-Wmissing-sysroot]
clang-11: warning: no such sysroot directory: '-single_module' [-Wmissing-sysroot]
 "/nix/store/3zy8k5xl5s9cmcghgd90c05dga0j5h6a-clang-11.1.0/bin/clang-11" -cc1 -triple x86_64-apple-macosx11.0.0 -Wundef-prefix=TARGET_
error: unknown target CPU 'armv8.3-a+crypto+sha2+aes+crc+fp16+lse+simd+ras+rdm+rcpc'
note: valid target CPU values are: nocona, core2, penryn, bonnell, atom, silvermont, slm, goldmont, goldmont-plus, tremont, nehalem, c
===================
Maybe you forgot to setup the environment?
```

At which point I don't know how to proceed.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-env -iA nixpkgs.python3Packages.python-lsp-server`

### Expected behavior
Installation should work

### Notify maintainers
python-lsp-server @fab
qt5-12 @ttuegel  

### Metadata
```
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.1.0, macOS 12.0.1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - channels(asdf): `""`
 - channels(root): `"nixpkgs-22.05pre334335.9c191ebcdfe"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: python3Packages.python-lsp-server qtsvg 
# a list of nixos modules affected by the problem
module: qt5-12
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/147817
