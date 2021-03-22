From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] e2fsprogs: fix darwin build
Date: Mon, 22 Mar 2021 18:51:57 +0000
Message-ID: <117266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117266
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Fix darwin build for e2fsprogs.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [X] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
```console
❯ result-bin/bin/uuidgen
d42991fc-9978-4cf2-9089-debb685b21a5
❯ nix run nixpkgs.coreutils -c truncate --size=10M ext4.img
❯ result-bin/bin/mkfs.ext4 -L nixpkgs ext4.img
mke2fs 1.45.6 (20-Mar-2020)
Creating filesystem with 10240 1k blocks and 2560 inodes
Filesystem UUID: 30a79b4d-e2a7-483a-9b73-8f514142f846
Superblock backups stored on blocks:
	8193

Allocating group tables: done
Writing inode tables: done
Creating journal (1024 blocks): done
Writing superblocks and filesystem accounting information: done

❯ file ext4.img
ext4.img: Linux rev 1.0 ext4 filesystem data, UUID=30a79b4d-e2a7-483a-9b73-8f514142f846, volume name "nixpkgs" (extents) (64bit) (large files) (huge files)
❯ result-bin/bin/e2label ext4.img
nixpkgs
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/117266
base-commit: 780fa5556a686076196e66aea0df62be0254f44d
