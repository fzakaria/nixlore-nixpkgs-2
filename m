From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: grub: debug output is unreproducible
Date: Mon, 14 Nov 2022 08:28:22 +0000
Message-ID: <201143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201143
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building the debug output of this package twice does not produce the bit-by-bit identical result each time. Fixing bit-by-bit reproducibility has various advantages, such as avoiding hard-to-reproduce bugs, making content-addressed storage more effective and reducing rebuilds in such systems. You can read more about this at https://reproducible-builds.org/ .

This case is particularly interesting because it is part of our milestone to build the complete build closure of nixos.iso_minimal.x86_64-linux reproducibly. It might also be worth looking into why a debug output is part of the build closure.

### Steps To Reproduce

`nix-build '<nixpkgs>' -A grub.debug` doesn't seem to work, so not sure how to reproduce this.

### Additional context

https://arnout.engelen.eu/nixos-iso-minimal-r13y/diff/b0e0fd3c3fc95dffbd3cfdf995fecb9f8c923b32146c1b2ac49f86f17c4d08ac-5337ba472efc43a651343b3d716371759cce92de9d07f4526e10d03be7e14672.html

---
GitHub: https://github.com/NixOS/nixpkgs/issues/201143
