From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ntfs3g: add darwin build
Date: Sun, 21 Mar 2021 17:39:34 +0000
Message-ID: <117132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117132
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Provide darwin package for ntfs-3g.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Confirmed that filesystem creation, mounts, reads, and writes work on both macOS and NixOS.
```console
❯ touch ntfs.img
❯ nix run nixpkgs.coreutils -c truncate --size=10M ntfs.img
❯ result/bin/mkntfs --force --fast --label nixpkgs ntfs.img
ntfs.img is not a block device.
mkntfs forced anyway.
The sector size was not specified for ntfs.img and it could not be obtained automatically.  It has been set to 512 bytes.
The partition start sector was not specified for ntfs.img and it could not be obtained automatically.  It has been set to 0.
The number of sectors per track was not specified for ntfs.img and it could not be obtained automatically.  It has been set to 0.
The number of heads was not specified for ntfs.img and it could not be obtained automatically.  It has been set to 0.
Cluster size has been automatically set to 4096 bytes.
To boot from a device, Windows needs the 'partition start sector', the 'sectors per track' and the 'number of heads' to be set.
Windows will not be able to boot from this device.
Creating NTFS volume structures.
mkntfs completed successfully. Have a nice day.
❯ result/bin/ntfsfix --no-action ntfs.img
Mounting volume... OK
Processing of $MFT and $MFTMirr completed successfully.
Checking the alternate boot sector... OK
NTFS volume version is 3.1.
NTFS partition ntfs.img was processed successfully.
❯ result/bin/ntfslabel ntfs.img
nixpkgs
❯ mkdir mnt
❯ result/bin/mount.ntfs ntfs.img mnt
❯ cd mnt
❯ echo hi > hi.txt
❯ cat hi.txt
hi
❯ cd ..
❯ umount mnt
❯ file ntfs.img
ntfs.img: DOS/MBR boot sector, code offset 0x52+2, OEM-ID "NTFS    ", sectors/cluster 8, Media descriptor 0xf8, sectors/track 0, dos < 4.0 BootSector (0x80), FAT (1Y bit by descriptor); NTFS, sectors 20479, $MFT start cluster 4, $MFTMirror start cluster 1279, bytes/RecordSegment 2^(-1*246), clusters/index block 1, serial number 02f9b8743065cc656
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/117132
base-commit: fcbf2d289603b7b891bdc5cebf6b2b9beeda9c20
