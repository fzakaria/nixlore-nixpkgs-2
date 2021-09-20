From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Allow sharing of store paths between multiple initramfs variants
Date: Mon, 20 Sep 2021 11:08:29 +0000
Message-ID: <138631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138631
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The current initramfs builder creates a compressed archive with all paths of the initramfs in it. If anything changes, it creates a new archive with mostly duplicates + the actual changes.

This is an issue because the initramfs needs to live in a place that the bootloader can read which is often on a separate, small partition (at least for me). 
It has happened many times that I have run out of space on this partition and I don't think I'm alone in this.

I have two ideas on how we could improve here:

### A second nix store

It is possible to create secondary Nix stores and manage them using the regular tools with some flags and caveats. The secondary Nix store would benefit from sharing common paths and even hardlink optimisation. It'd have to be a UNIX fs though since FAT don't support the required executable flags or symlinks (though perhaps it could be mounted with umask=555 using rootflags?).  
What you'd lose is archive compression but btrfs supports compression, so that's an option. It's not as efficient due to being built into the FS but it should still be pretty good and massively be outweighed by the savings of shared paths.

Just maintaining a separate nix-store on /boot could simplify the activation script a lot.

### Compressed images per-path

The most straight forward solution in theory; simply make one archive for each path and then make a union of them to form the initramfs Nix store.

In practice however, I don't know how well the kernel supports such use cases, if at all. Perhaps a two-staged approach could be taken with super-minimal non-shared initramfs that unpacks the rest.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/138631
