From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ZFS enabled in nixos/modules/profiles/base.nix breaks linuxPackages_latest
Date: Wed, 31 Aug 2022 21:44:53 +0000
Message-ID: <189184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189184
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Having ZFS in https://github.com/NixOS/nixpkgs/blob/3f339f3cf44d090e2cc624f89df81fdb29810a0a/nixos/modules/profiles/base.nix#L54 is problematic as it breaks with `linuxPackages_latest` when ZFS isn't compatible with the latest kernel version.

This profile is pulled in by the SD card builders & netboot, leaving users that want to build SD images with the latest kernel with a broken build and no obvious recourse how to resolve the issue.

### Expected behavior
A working build no matter the kernel version.

### Notify maintainers
cc @grahamc (who added ZFS to this profile)
cc zfs maintainers @hmenke @jcumming @jonringer @wizeman @globin
cc mobile nixos maintainer / resident aarch64 person @samueldr 

### Additional resources
NixOS wiki article pointing users to these files: https://nixos.wiki/wiki/NixOS_on_ARM#Installation
There are also plenty of examples on Github, this is just a random sample: https://github.com/OptimisticShaggy/docker/blob/main/Nix%20OS/pi3/sd-img.nix

---
GitHub: https://github.com/NixOS/nixpkgs/issues/189184
