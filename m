From: "digtail" <digtail@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Collecting information on `boot.initrd.secrets` with `generic-extlinux-compatible`
Date: Fri, 04 Aug 2023 16:59:15 +0000
Message-ID: <247145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247145
X-GitHub-Login: digtail
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

https://github.com/NixOS/nixpkgs/pull/240358 adds support for `boot.initrd.secrets` to the uboot rasbperry pi loader and the `generic-extlinux-compatible` loader. `boot.initrd.secrets` works by creating a second cpio archive with all secrets during system activation and then concatenating it to the initramfs cpio archive. This is a feature of cpio, but there may be extlinux boot loaders that don't work with this. For that reason the pull request does not enable `boot.initrd.secrets` for the `generic-extlinux-compatible` loader by default. This can be manually enabled by setting `boot.loader.supportsInitrdSecrets` to true. This issue serves as a place for people to share their findings with this.

## What information to share

You are here because you want to report on your experience with initrd secrets and generic-extlinux-compatible. Please make one comment per hardware/board and update it. Please include this information:
* name of the hardware/board, ideally a product number and if applicable exact version
*  run `nix-shell -p nix-info --run "nix-info -m"` and paste the result
* logs of the boot process (can be obtained with `journalctl -k`)
* what configuration you are running, possibly a link to a commit in your nixfiles
* other information you think is useful

Thank you for your help!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/247145
