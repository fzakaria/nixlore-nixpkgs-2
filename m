From: "shadowrylander" <shadowrylander@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: stage 2 init script (...) not found
Date: Mon, 10 Aug 2020 19:12:47 +0000
Message-ID: <95105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95105
X-GitHub-Login: shadowrylander
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Unable to boot encrypted ZFS root using [`jakeday`](https://github.com/jakeday/linux-surface) / [`linux-surface`](https://github.com/linux-surface/linux-surface) kernel, via module by [`anthe`](https://github.com/anthe/nixos-surface).

**To Reproduce**
Steps to reproduce the behavior:
1. Import `surface.nix`
2. Add kernel patch `export_kernel_fpu_functions_4_14` or `export_kernel_fpu_functions_5_3`
3. Add `config.boot.extraModulePackages = with config.boot.kernelPackages; [ zfs ];`

**Expected behavior**
Expected encrypted ZFS root to boot as normal.

**Additional context**

Last Command: `mounting [hostname]/root on /...`

Fails With: `stage 2 init script (...) not found`

Last Error: `An error occurred in stage 1 of the boot process, which must mount the root filesystem on '/mnt-root' and then start stage 2`

Note that the `stage 2` script does in fact exist in the nix store.

In addition, encrypted ZFS roots work on all non-Surface systems.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/95105
