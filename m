From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [unstable] standard kernel 5.10.81 fails to boot with zstd checksum error
Date: Sun, 28 Nov 2021 20:37:04 +0000
Message-ID: <147767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147767
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I ran `nixos-rebuild` and updated to nixpkgs db22325869a05e376dbab1c31ea7664dd5fcf860, which caused the kernel to panic at the next boot with a zstd decompression error. I'm unsure how to properly exclude any side effect or file system related corruption. Currently running `btrfs scrub` on the main filesystem and `fsck` on the unmounted `/boot`. Checked the nix kernel-related nix store directories with `nix verify` which returned no error.

### Steps To Reproduce
Unknown

### Expected behavior
The kernel should boot properly

### Additional context
- I use GRUB2

```console
[root@orca:~]# sha256sum /boot/kernels/*
b366528ffd92e2c25eba6d033328f124e5be918d02b3d9b820fbaa8fd8732246  /boot/kernels/5k1vsxfavzk22ci4izj36lyjw6nbc8sl-linux-5.10.76-bzImage
419f1cc79a656ce3f296f943d3dba389675b8474b649f8796373939f840bdb56  /boot/kernels/p2dzhr4ccq892s8n7zmfniwk199kps4f-initrd-linux-5.10.76-initrd
e1911fecccccdecb2bfb2c4cf0632c25d07565ec42cc62b8aa7eb20b54273d82  /boot/kernels/qnlxrcdkk0w848dsbbd7bkgx6099gfy1-linux-5.10.81-bzImage
fadab659a1e6c71b3baebc12d73d3c88b99ecfd5d0a2e6d8145bc0361528c454  /boot/kernels/ra1ckikanh82zp6kfn8hb4yg2r3qil0w-initrd-linux-5.10.81-initrd
```

### Notify maintainers
@TredwellGit @ma27 @nequissimus @alyssais

### Metadata

(old system)
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.76, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5pre20211108_7a71621`
 - nixpkgs: `/etc/nix-flake-channels/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - linuxPackages.kernel
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/147767
