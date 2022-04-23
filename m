From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate deduplication to reduce storage and transfer
Date: Sat, 23 Apr 2022 09:16:40 +0000
Message-ID: <89380.c1107439356@nixpkgs.nixlore.dev>
In-Reply-To: <89380@nixpkgs.nixlore.dev>
References: <89380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89380#issuecomment-1107439356
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Small update with some collected info:

New related projects:

* `nix-casync` is another project going into this direction (@flokli):
  * https://github.com/flokli/nix-casync
  * https://discourse.nixos.org/t/nix-casync-a-more-efficient-way-to-store-and-substitute-nix-store-paths/16539
  * https://alternativebit.fr/posts/nixos/future-of-nix-substitution/
* `desync`, an alternative implementation of `casync` with higher performance:
  * https://github.com/folbricht/desync

These projects so far only help with reducing transfers, not with making the nix store stored on your disk smaller.

For that, there is another interesting prospect:

* FUSE
  * might be slow, but important things like `mmap` are [supported](https://www.kernel.org/doc/html/latest/filesystems/fuse-io.html)
  * cannot be used to boot off, so starting the machine would have to start with something that's not FUSE based
* `reflinks`
  * Some file systems, especially COW (Copy On Write) based ones, support user chunk-based deduplication directly via reflinks. This allows you to assemble a new file by pointing to existing data chunks.
  * The `copy_file_range()` syscall can make enable reflink support even through mapper file systems like FUSE or networked file system, delegating copying and reflinking to the backend.
  * Some articles on it:
    * Phoronix: [Proposed Reflink Support Would Provide Big Space Savings For Wine](https://www.phoronix.com
/scan.php?page=news_item&px=Reflink-For-Wine-Patches)
    * ctrl.blog: [Which file systems support file cloning](https://www.ctrl.blog/entry/file-cloning.html) explains `cp --reflink` support
    * Phoronix: [`copy_file_range` articles](https://www.phoronix.com/scan.php?page=search&q=copy_file_range)
  * Currently relevant Linux **file systems with reflink support** [are](https://unix.stackexchange.com/questions/631237/in-linux-which-filesystems-support-reflinks):
    * **XFS**
    * **Btrfs**
  * Relevant file systems that **lack reflink support** and likely will never get it are:
    * **ext4**
  * Relevant file systems whose **design supports reflinking** but don't have exposed support are:
    * **ZFS**
      * https://github.com/openzfs/zfs/issues/405
      * https://github.com/openzfs/zfs/issues/13349
