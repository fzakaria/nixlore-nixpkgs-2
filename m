From: "yangm97" <yangm97@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zfs: less footguns
Date: Sun, 13 Dec 2026 14:36:54 +0000
Message-ID: <495581.c7674218300@nixpkgs.nixlore.dev>
In-Reply-To: <495581@nixpkgs.nixlore.dev>
References: <495581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495581#issuecomment-7674218300
X-GitHub-Login: yangm97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adamcstephens that's nice but still wouldn't address the more pressing issue of making machines unbootable by default should they experience a sudden power loss (i.e. a desktop), which doesn't align with the behavior observed in ZFS "native" platforms.

I've been "selling" nixOS to family and friends as the most robust Linux distribution for running ZFS on root for more than 5 years now, because it surpasses even Proxmox and Ubuntu when the rubber meets the road (I saw some nixOS contributors calling our init script "hodgepudgey" but in my personal experience that has been miles ahead the competition). 

One of the very "normal" things I would do while demoing was running some "dangerous" command such as a nixos-rebuild and yanking the power cord, then show that not only does the machine boot fine but the system is also in a consistent state and no data was lost or corrupted (try doing that with apt and ext :laughing: ).

I understand that hibernation paired with ordering issues and force imports will cause corruption, but as other people pointed out, all you need for that is a check which prevents both from being enabled at the same time.

Besides, from what I could tell, the BSD/Solaris/whatever import_root routine skips more sanity checks than the userspace `zpool import -f` would, I guess even Sun developers agreed that a booted system was a better deal than a stuck one. (Though to be fair, this special path does appear to avoid writes in a way that `import -f` without `-o readonly=on` wouldn't, but it is nowhere near as destructive as the big `-F`)
