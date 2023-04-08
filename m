From: "NiklasGollenstede" <NiklasGollenstede@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: mitigate data loss issues when resuming from hibernate
Date: Sat, 08 Apr 2023 19:38:15 +0000
Message-ID: <208037.c1500963231@nixpkgs.nixlore.dev>
In-Reply-To: <208037@nixpkgs.nixlore.dev>
References: <208037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208037#issuecomment-1500963231
X-GitHub-Login: NiklasGollenstede
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two interesting points!

@MasterCATZ: Does it really happen every time? Then maybe we could craft a reproducible test case from your setup.
Also, if restarting restores the corruption, it sounds like it's not on-disk. Did you ever try scrubbing instead? (Though that _may_ persist the corruption ...)

@Sandro: I would think the timing of the import and mount vs the resume is what matters, not so much how/why they are mounted (but maybe I'm wrong). With your non-legacy mountpoints, do you let ZFS mount on import, or do you use `canmount=noauto` and `fileSystems.*.options = [ "zfsutil" ]` (to still have them mounted via fstab / systemd)?

In either case it would be interesting to know whether `/`, `/nix/store` or any other (implicitly) `neededForBoot` locations are ZFS mounts.

Apr 8, 2023 15:52:59 Sandro ***@***.***>:

> 
> every-time I Suspend to RAM / Hibernate the ZFS pools gets marked as Corrupted and have no choice but to restart the PC as it is forced into offline mode
> 
> I am not using legacy mountpoints and do not have such problems because zfs mounts the partitions to the right places by itself and not the script.
> 
> —
> Reply to this email directly, view it on GitHub[https://github.com/NixOS/nixpkgs/pull/208037#issuecomment-1500919470], or unsubscribe[https://github.com/notifications/unsubscribe-auth/ACQQFXZ7DPZVAG5Z3N66PQLXAGCVVANCNFSM6AAAAAATKY63OQ].
> You are receiving this because you were mentioned.[Tracking image][https://github.com/notifications/beacon/ACQQFX7EES6IULZTXBWRY7LXAGCVVA5CNFSM6AAAAAATKY63OSWGG33NNVSW45C7OR4XAZNMJFZXG5LFINXW23LFNZ2KUY3PNVWWK3TUL5UWJTSZOY3K4.gif]
>
