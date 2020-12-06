From: "jevankovich" <jevankovich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/11] sd-image-*: Use F2FS instead of ext4 for root FS
Date: Sun, 06 Dec 2020 01:04:39 +0000
Message-ID: <106031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106031
X-GitHub-Login: jevankovich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
F2FS has better behavior on SD cards and can improve performance and endurance over ext4. Closes #42242

###### Things done

- Added a partition expansion option to filesystems that expands the extent of the partition during stage-1, alongside filesystem resizing. This is needed because an F2FS partition cannot be resized after mounting it r/w.
- Added a `make-f2fs-fs.nix` module.
- Changed all `sd-image-*` modules to use F2FS.
  - This involved reverting the `/boot/firmware`/`/boot` split. `/boot` is now on FAT since u-boot doesn't support F2FS
  - The size of the `/boot` partition was increased to 256 MB (248, really, so the end of the partition is at the 256 MB boundary of the image)

###### Things to note:

- This change uses `sload.f2fs` to populate the root FS which seems to be a lot slower than the equivalent for ext4. Expect image builds to take about 5 minutes longer than before.
  - It's possible there's a better option here. Unsure
- Likewise, resizing an F2FS parition is fairly slow, so the first boot where the root partition gets resized can take a while. I'm not sure if this is dependent on SD card size or if it's related to the number of blocks that are allocated.
  - If it's related to # of blocks allocated, maybe it would make sense to enable file compression at the FS level for these images.
- F2FS partitions cannot be shrunk, so users who have more complex partitioning needs may not want this change.
  - It may be possible to add an option to the partition expanding feature that expands to all but the top N Bytes of the disk. It's always possible to expand more later if desired.

The images can be downloaded here, built on top of nixos-unstable:
- [Generic aarch64 image](https://f000.backblazeb2.com/file/nixos-f2fs/nixos-sd-image-21.03pre-aarch64.img.zst)
- [Raspberry pi 4 image](https://f000.backblazeb2.com/file/nixos-f2fs/nixos-sd-image-21.03pre-raspberrypi4.img.zst)
- Generic armv7l image (Currently building)
- Raspberry pi 0/1 image (Currently building)

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/106031
base-commit: 1f054acade96320bc9c336501c69570a216a6676
