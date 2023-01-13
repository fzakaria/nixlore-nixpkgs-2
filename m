From: "puetzk" <puetzk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] borgbackup: cherry-pick patch to fix tests
Date: Fri, 13 Jan 2023 00:26:41 +0000
Message-ID: <210455.c1381149612@nixpkgs.nixlore.dev>
In-Reply-To: <210455@nixpkgs.nixlore.dev>
References: <210455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210455#issuecomment-1381149612
X-GitHub-Login: puetzk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just for fun stories/cautionary tale, my first attempts at testing this (on btrfs) failed quite catastrophically (it took out my rootfs):

```
    [ 1295.632888] BTRFS critical (device dm-0): corrupt leaf: root=18446744073709551610 block=1118990745600 slot=24, bad key order, prev (482556 96 900) current (482556 96 900)
    [ 1295.632899] BTRFS info (device dm-0): leaf 1118990745600 gen 34041 total ptrs 151 free space 5338 owner 18446744073709551610
    ...
    [ 1295.632925]  item 23 key (482556 96 900) itemoff 15617 itemsize 39
    [ 1295.632926]  item 24 key (482556 96 900) itemoff 15578 itemsize 39
    (note duplicate key)
    ...
    [ 1295.633076] BTRFS error (device dm-0): block=1118990745600 write time tree block corruption detected
    [ 1295.636608] BTRFS: error (device dm-0: state AL) in free_log_tree:3284: errno=-5 IO failure
    [ 1295.636613] BTRFS info (device dm-0: state EAL): forced readonly
    [ 1295.636736] BTRFS warning (device dm-0: state EAL): Skipping commit of aborted transaction.
    [ 1295.636740] BTRFS: error (device dm-0: state EAL) in cleanup_transaction:1958: errno=-5 IO failure
```
and after that / wasn't even mountable because the logfile replay at reboot had the same bad transaction in it.

This turns out to be  an already found and fix-in-progress regression in linux 6.1:
    https://lore.kernel.org/linux-btrfs/d4f0758b-d11c-aee8-43df-885233a14a80@prnet.org/T/#t
    https://lore.kernel.org/linux-btrfs/77dae535c4c9f50a714d386414d620ba8510f00d.1673361215.git.fdmanana@suse.com/
  
Luckily `btrfs rescue zero-log` could wipe that pending transaction out, and (having been caught by this assert) it had not actually hit disk. So things are mountable and working again. Rolling back to a 6.0 kernel passed tests with no issues. But it was nearly a very good thing I was trying out nixos and had just gotten as far as setting up borgbackup (1.3.2, from 22.11) Which should have at least made for a relatively painless rebuild-the-world... I hope :worried:
