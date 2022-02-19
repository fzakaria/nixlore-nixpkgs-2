From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: btrfs: Transaction aborted (error -28) and fs forced readonly
Date: Sat, 19 Feb 2022 14:18:12 +0000
Message-ID: <160398.c1046027514@nixpkgs.nixlore.dev>
In-Reply-To: <160398@nixpkgs.nixlore.dev>
References: <160398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160398#issuecomment-1046027514
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[2146501.030987] BTRFS: error (device sda1) in btrfs_finish_ordered_io:2736: errno=-28 No space left
[2146501.031090] BTRFS info (device sda1): forced readonly
```
btrfs can become read only if you have no unallocated space available and you need to write metadata. This is an upstream "feature" and not really nixos specific. See https://btrfs.wiki.kernel.org/index.php/FAQ#Help.21_I_ran_out_of_disk_space.21 for advice. The fine people on #btrfs on libera.chat may also help you.

I can try to give a few hints, but no guarantees, your computer may take fire :)
1. your fs is read only, so time to make backups
2. btrfs fi us -T /mnt tells you how much of used and allocated data and metadata you have. You are in the situation where there is <1G of unallocated, and about 0 allocated but unused metadata. The goal is to arrive in a situation where there is >1G of unallocated space.
3. (this is where I'm fuzzy about the details) To modify the fs again, either just reboot, or you need to add (temporary) space. To add temporary space, `btrfs device add /dev/foo`. To remove it when you know that even removing the device there would still be unallocated space, `btrfs device remove /dev/foo`. If your disk is full, do that with a usb drive. (it's a bit risky though).
4. If data is also in the situation where there is 0 unused but allocated space, remove large files. The wiki recommends truncating instead of removing as it does not need extra metadata. If you do metadata intensive operations like btrfs sub remove the fs may go ro again.
5. When there is several GB of unused but allocated metadata run `btrfs balance -dusage=XXX start /mnt` with XXX=5 then increasing this value (it's a percentage) until there are several GB of unallocated space.

Feel free to continue posting on this thread but I'm closing the issue as it is not nixos specific.
