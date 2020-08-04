From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/iso-image: make squashfs compression easily configurable
Date: Tue, 04 Aug 2020 13:47:36 +0000
Message-ID: <94660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94660
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

(Re)building the ISO image currently takes ~7min on a modern system, mostly due to `squashfs` compression of the store.
Using `zstd` at level 6 instead of `xz` drops this to ~1 minute (at the cost of a somewhat increased size obviously). This is quite relevant, e.g. if you find yourself repeatedly building `iso` images with small changes. 

While in theory the compression is already configurable in `nixos/lib/make-squashfs.nix`, `iso-image.nix` does not pass this option through in a friendly manner. Change this, so people who prefer fast build times over size can just set:
`isoImage.squashfsCompression = "zstd -Xcompression-level 6"`

This is not my personal motivation, but some people may also choose e.g. `zstd` for faster decompression.

###### Things done

Checked that the iso image still builds with these changes as well as with `zstd`compression set as hinted above.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/94660
base-commit: edd9e3e610318d6330f0d33451af767fbc6122fe
