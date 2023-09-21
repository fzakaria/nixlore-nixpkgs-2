From: "izelnakri" <izelnakri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: BUG: cpu.amd.updateMicrocode has reference to bsdtar without requiring it
Date: Thu, 21 Sep 2023 03:00:35 +0000
Message-ID: <256429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256429
X-GitHub-Login: izelnakri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I was building/cross compiling a new amd nixOS image today and the following config causes my image build to fail:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/microcode/amd.nix#L22

When this phase runs, there is no guarantee currently that `bsdtar` binary exists on the system during build/compilation.


### Steps To Reproduce
1. git clone https://github.com/izelnakri/home-manager
2. cd home-manager
3. nix build .#images.pi4-nas

### Expected behavior
Image should be built successfully

### Screenshots
```bash
04:50:05 izelnakri ~/.config/home-manager -> main nix build .#images.pi4-nas
warning: Git tree '/home/izelnakri/.config/home-manager' is dirty
error: builder for '/nix/store/2jraclpca4864ad0s92hkdprwdq5mps8-amd-ucode-aarch64-unknown-linux-gnu-20230809.drv' failed with exit code 127;
       last 10 log lines:
       > source root is .
       > patching sources
       > updateAutotoolsGnuConfigScriptsPhase
       > updateAutotoolsGnuConfigScriptsPhase
       > configuring
       > no configure script, doing nothing
       > building
       > installing
       > /nix/store/wfpj7ia2bzs7ppjgr1p3xbz2mpjf26xc-stdenv-linux/setup: line 1598: bsdtar: command not found
       > /nix/store/wfpj7ia2bzs7ppjgr1p3xbz2mpjf26xc-stdenv-linux/setup: line 1598: bsdtar: command not found
       For full logs, run 'nix-store -l /nix/store/2jraclpca4864ad0s92hkdprwdq5mps8-amd-ucode-aarch64-unknown-linux-gnu-20230809.drv'.
error: building '/nix/store/2jraclpca4864ad0s92hkdprwdq5mps8-amd-ucode-aarch64-unknown-linux-gnu-20230809.drv' failed
error: 1 dependencies of derivation '/nix/store/s6xyln8xsllvm6ac0lbzk2cwinqqnkxa-initrd-linux-aarch64-unknown-linux-gnu-6.5.3.drv' failed to build
error: building '/nix/store/s6xyln8xsllvm6ac0lbzk2cwinqqnkxa-initrd-linux-aarch64-unknown-linux-gnu-6.5.3.drv' failed
error (ignored): error: cannot unlink '/tmp/nix-build-linux-aarch64-unknown-linux-gnu-6.5.3.drv-2/linux-6.5.3/drivers/gpu/drm/amd/display/dc/clk_mgr': Directory not empty
error: 1 dependencies of derivation '/nix/store/m6zsn96cv09sbwrh65lkk1c8lg0dsmzc-nixos-system-pi4-nas-23.11.20230917.970a59b.drv' failed to build
error: building '/nix/store/m6zsn96cv09sbwrh65lkk1c8lg0dsmzc-nixos-system-pi4-nas-23.11.20230917.970a59b.drv' failed
error: 1 dependencies of derivation '/nix/store/dil50y21vv8kp0nacda4ymg55anaai3r-ext4-fs.img-aarch64-unknown-linux-gnu.drv' failed to build
error: building '/nix/store/dil50y21vv8kp0nacda4ymg55anaai3r-ext4-fs.img-aarch64-unknown-linux-gnu.drv' failed
error: 1 dependencies of derivation '/nix/store/s5yrwnr1a6pxygjj556cl2xif2764din-nixos-sd-image-23.11.20230917.970a59b-aarch64-linux.img-aarch64-unknown-linux-gnu.drv' failed to build
error: 1 dependencies of derivation '/nix/store/s5yrwnr1a6pxygjj556cl2xif2764din-nixos-sd-image-23.11.20230917.970a59b-aarch64-linux.img-aarch64-unknown-linux-gnu.drv' failed to build
```

### Notify maintainers

@tpwrules @Stunkymonkey
 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/bysc0bn22cdwy1wzrn0n3rdid07d9cla-nix-info
copying path '/nix/store/bysc0bn22cdwy1wzrn0n3rdid07d9cla-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.3-arch1-1, Arch Linux, noversion, rolling`
 - multi-user?: `yes`

 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/256429
