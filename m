From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/11] qemu-vm: remove bootDisk, refactor using make-disk-image with better EFI support
Date: Tue, 29 Nov 2022 18:30:37 +0000
Message-ID: <203641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203641
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Description of changes

This PR does multiple things :

###### make-disk-image refactoring in QEMU test infrastructure

As per https://github.com/NixOS/nixpkgs/issues/23052 — QEMU test infrastructure do not use ad-hoc code to build the boot disk image but reuse make-disk-image which was improved to support use-cases.

Doing this consolidates make-disk-image as one place to do these changes, it seems like the boot disk production code was doing old stuff with GRUB 0.97, I'm uncertain whether that should be cleaned up.

###### UEFI firmware infrastructure

As part of https://github.com/NixOS/nixpkgs/pull/187887 ; this uses consolidated UEFI firmware and variables and expose their variables to end users.

It also adds SecureBoot and System Management Mode enforcement support in the test infrastructure and the make-disk-image function.

EFIVARS can be modified as part of the disk image build process, enabling people to build a disk image with specific authenticated UEFI variables, e.g. SecureBoot keys.

###### Documentation

This PR adds documentation on what are the breaking changes in regard to the disk layout (storeImage is used only if needed at all.)

TODO/notes:

- [x] Cleanup UEFI firmware infrastructure: done in
- [x] Cleanup the /dev/vdb2 stuff in QEMU code.
- [x] Some tests such as installer depends on bootDevice being vdb or second drive.
- [x] GRUB version 1 may have some subtleties.
- [x] Assert touchEFIVars only if partition table type is hybrid or efi.
- [x] Use a better error message for assert.
- [x] Refactor in make-disk-image the EFI firmware infrastructure using https://github.com/NixOS/nixpkgs/pull/187887.
- [x] Simple tests:
- [x] Legacy boot without any EFI stuff should still work.
- [x] EFI/Hybrid boot without touching EFI vars should still work.
- [x] EFI/Hybrid boot with touching EFI vars should still work AND we should be able to write/read in EFIVARS.
- [x] Reproducibility of system image, wrt to fixed GUIDs in partition table.
- [x] Documentation:
    - [x] How to test this kind of changes? What to look for?
    - [x] Where are the breaking changes? Everything that relies on /dev/vdb2 is now incorrect.
    - [x] Compatibility layer? Deprecation notice?
    - [x] Prevent users to shoot their foot: increase the number of assertions & warnings accordingly in the module
- [ ] For a future PR
    - [ ] Over {systemd-boot, GRUB1, GRUB2} cartesian product for SecureBoot test.
    - [ ] makeEc2Test is useful to initialize using an image, it would be good to extract it as a lower level primitive to start test off an already existing disk image, maybe put it directly into makeTest machinery or makeTestFromImage

---
GitHub: https://github.com/NixOS/nixpkgs/pull/203641
base-commit: 0a457d1ec8ecde516a45db2f25ad07a4c673ecdf
