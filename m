From: "brprice" <brprice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `nixos-rebuild build-vm-with-bootloader` does not share the host's nix store properly
Date: Sat, 26 Jun 2021 15:45:01 +0000
Message-ID: <128216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128216
X-GitHub-Login: brprice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
VMs created by `nixos-rebuild build-vm` and `nixos-rebuild build-vm-with-bootloader` both share `/nix/store` with their host (via an overlayfs), but only `build-vm` properly populates the vm's nix db. This leads to needless downloading of packages when doing a `nix shell nixpkgs#coreutils`, for instance.

The underlying reason for this is that `build-vm` registers the closure of the vm in its nix db: `nix-store --dump-db` will show lots of output; however, `build-vm-with-bootloader` does not: `nix-store --dump-db` will be blank. This leads nix to ignore everything in `/nix/.ro-store`, and re-download into `/nix/.rw-store/store` as needed.

**To Reproduce**
Steps to reproduce the behavior:
1. (Optionally create a suitable configuration.nix. I am using the flake https://gist.github.com/brprice/c3a4e16db5660587fd325659b0143588)
2. `nixos-rebuild build-vm --flake <path/to/flake>#bare` (if you are using the linked flake; adjust if not)
3. the output tells you how to run the vm, do so, and inside note that `nix-store --dump-db` gives lots of output (this is the good case)
4. `rm vmhost.qcow2`
5. (Unfortunately, the vm-with-bootloader does not print out where the result lives, and prior to https://github.com/NixOS/nixpkgs/pull/123720, a result symlink is not created, so we will have to find the output manually. The `-v` in the next command is vital for that) `nixos-rebuild build-vm-with-bootloader -v --flake <path/to/flake>#bare`
6. [skip this if a result symlink is created] The penultimate line of output should look like `building '/nix/store/kpr3f65i050ia9qqd6cd3bzir6jw0qwk-run-nixos-vm.drv'...`; run `nix-store -q --outputs <that /nix/store/....drv>` to find the script to run the vm.
7. run the vm just created and inside note that `nix-store --dump-db` gives no output (this is the bad case)

**Expected behavior**
That the two vms should behave the same for this test. In particular, that the vm-with-bootloader should have a bunch of paths registered in its nix db.

**Notify maintainers**
Last to touch `/nixos/modules/virtualisation/qemu-vm.nix`: @worldofpeace; The last people who touched relevant lines: @dezgeg, @edolstra, @eonpatapon

**Metadata**
```
$ nix run nixpkgs#nix-info
system: "x86_64-linux", multi-user?: yes, version: nix-env (Nix) 2.4pre20210601_5985b8b, channels(root): "nixos-20.09.2290.647cc06986c", channels(ben): "", nixpkgs: /nix/var/nix/profiles/per-user/root/channels/nixos
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/128216
