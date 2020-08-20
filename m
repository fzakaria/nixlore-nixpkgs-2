From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate deduplication to reduce storage and transfer
Date: Thu, 20 Aug 2020 13:22:54 +0000
Message-ID: <89380.c677661721@nixpkgs.nixlore.dev>
In-Reply-To: <89380@nixpkgs.nixlore.dev>
References: <89380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89380#issuecomment-677661721
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The ZFS file system has a deduplication feature, but in [Zfs dedup on /nix/store – Is it worth it?](https://www.reddit.com/r/NixOS/comments/e3t3q5/zfs_dedup_on_nixstore_is_it_worth_it/) it was stated that it is not very effective for the nix store.

For my memory, I now know why it doesn't work well with ZFS: It uses _static_ chunking, which works well if you make a copy of a file and flip a few bits on it, but not if you make shift-style changes (e.g. inserting some bytes in the middle that shift all subsequent bytes to the right), and those are exactly the changes that occur if some functions are added/removed from `.o` files or binaries. _Content-defined chunking_ schemes like `bup` can handle shifts. See https://serverfault.com/questions/302584/how-does-zfs-block-level-deduplication-fit-with-variable-block-size/317651#317651

In https://en.wikipedia.org/wiki/Rabin_fingerprint it also has a reference to _Muthitacharoen, Chen, Mazières: "A Low-bandwidth Network File System": (LBFS, from 2001), which is this deduplication approach implemented  as an alternative to caching NFS mounts (but the implementation is abandoned now).
