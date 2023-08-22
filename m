From: "mabra" <mabra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: mitigate data loss issues when resuming from hibernate
Date: Tue, 22 Aug 2023 22:07:23 +0000
Message-ID: <208037.c1688992593@nixpkgs.nixlore.dev>
In-Reply-To: <208037@nixpkgs.nixlore.dev>
References: <208037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208037#issuecomment-1688992593
X-GitHub-Login: mabra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This is a reason for me, to stop all further to-linux-migration now - a precondition was snap-shot-able filesystem. A BIG PITA.
> 
> Apologies for that, but I don't advise to go for ZFS for such things. It's mostly a server filesystem, not really a laptop/desktop one.
> 
> Consider Btrfs or XFS, or bcachefs if you are not afraid of experimental.

Until my disasters with Linux, I understood it as the heart of stability and for my day work, experimental is never an option - for such things, I use separate hardware.
BTRFS is a one man show, which needed "some connection" (in a so called "free" world) to come into the kernel and I read enough comparisons to newer use it.
The raid(5) hole may effect XFS and it does not include a storage manager - my whole work is done in KVMs and LXC-containers add some services to this (dns, cache, servers). Nothing of this will be as simple as with ZFS. It is the best, which can linux give at all (in opposite to all the nightmare, I have since my 18 month on linux).
And, would I be able to restore a complex workstation with "one click" - this is the second most reason I came to ZFS, otherwise, I could have stayed with windows and NTFS, which worked stabil for me for longer then 10 years. The wikipedia (which may or may ynot the best reference) about snapshots in XFS:
"XFS does not yet[25] provide direct support for snapshots, as it currently expects the snapshot process to be implemented by the volume manager."
BTW, at increasing energycost these days, I am even hibernating my samba sever, which uses ZFS on root, because it offers other services too.
I have had one really big storage crash on my workstation and the speculation was about NVME with too less cache-ram - but this was speculation only, while the kernel does not reserve the amount of cache, the disks require ..... In my case, two different NVMEs failed at the same moment and led to the biggest storage crash in my 40 years IT. After reboot, both were completely error free ....
Linux appears to me more and more as construction sets on steroids.
