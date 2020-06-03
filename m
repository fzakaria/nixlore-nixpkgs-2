From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Investigate deduplication to reduce storage and transfer
Date: Wed, 03 Jun 2020 00:54:49 +0000
Message-ID: <89380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89380
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A fundamental issue with the way nix works is that updating a package with many dependencies will result in a mass rebuild, with subsequent cache.nixos.org storage cost, and for the users, mass download of many GB of packages.

This makes NixOS's data storage and transport requirements for updates much higher than for "mutable" Linux distributions (e.g. Debian) that can just ship a fix for an individual package. For example, a security fix to `openssl.so` might take 1 MB download on Debian, and 10 GB download on my NixOS system.

Block-based **deduplication** is a technique to split data into chunks, and to store chunks that appear in multiple files only once. Often, [rolling hashes](https://en.wikipedia.org/wiki/Rolling_hash) are used for thus purpose; this is also how data transfer is avoided in `rsync`.

The ZFS file system has a deduplication feature, but in [Zfs dedup on /nix/store – Is it worth it?](https://www.reddit.com/r/NixOS/comments/e3t3q5/zfs_dedup_on_nixstore_is_it_worth_it/) it was stated that it is not very effective for the nix store.

However, there are other programs that do deduplication, such as [`bup`](https://bup.github.io/), [Borg](https://borgbackup.readthedocs.io/en/stable/), [Attic](https://attic-backup.org/), which seem to work pretty well in my first experiments (see next post).

This issue is to record measurements of effectiveness of deduplication for nix, and perhaps lead towards the implementation of deduplication to solve the fundamental issue.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/89380
