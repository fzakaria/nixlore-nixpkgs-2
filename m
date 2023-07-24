From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Wrong ELF interpreter for cross-compiled PowerPC 64 big-endian
Date: Mon, 24 Jul 2023 09:38:13 +0000
Message-ID: <245162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245162
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I have tried upgrading some of my work projects to nixpkgs 23.05, but have encountered some issues with my PowerPC 64-bit big-endian cross-compiled binaries: they specify `/usr/lib/ld.so.1` as their program interpreter.

I have bisected nixpkgs, and found the first bad commit to be 238a6053c43f7ac2e3dcc3d3c7f29f1e0c0be589 by @Artturin from PR #175649, but I'm not entirely sure where something went wrong. I'll be trying to reproduce the issue on some other systems.

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix build 'nixpkgs#pkgsCross.ppc64.hello'`
2. `readelf -e ./result/bin/hello`
3. or, try to `qemu-ppc64 ./result/bin/hello`

### Expected behavior

The ELF interpreter is the one from the GLIBC the derivation depends on.

### Notify maintainers

@Artturin

---
GitHub: https://github.com/NixOS/nixpkgs/issues/245162
