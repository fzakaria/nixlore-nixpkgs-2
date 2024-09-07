From: "MasterCATZ" <MasterCATZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: mitigate data loss issues when resuming from hibernate
Date: Sat, 07 Sep 2024 00:20:41 +0000
Message-ID: <208037.c2334962536@nixpkgs.nixlore.dev>
In-Reply-To: <208037@nixpkgs.nixlore.dev>
References: <208037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208037#issuecomment-2334962536
X-GitHub-Login: MasterCATZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> Two interesting points! @MasterCATZ: Does it really happen every time? Then maybe we could craft a reproducible test case from your setup. Also, if restarting restores the corruption, it sounds like it's not on-disk. Did you ever try scrubbing instead? (Though that _may_ persist the corruption ...) @sandro: I would think the timing of the import and mount vs the resume is what matters, not so much how/why they are mounted (but maybe I'm wrong). With your non-legacy mountpoints, do you let ZFS mount on import, or do you use `canmount=noauto` and `fileSystems.*.options = [ "zfsutil" ]` (to still have them mounted via fstab / systemd)? In either case it would be interesting to know whether `/`, `/nix/store` or any other (implicitly) `neededForBoot` locations are ZFS mounts. Apr 8, 2023 15:52:59 Sandro ***@***.***>:
> […](#)
> every-time I Suspend to RAM / Hibernate the ZFS pools gets marked as Corrupted and have no choice but to restart the PC as it is forced into offline mode I am not using legacy mountpoints and do not have such problems because zfs mounts the partitions to the right places by itself and not the script. — Reply to this email directly, view it on GitHub[[#208037 (comment)](https://github.com/NixOS/nixpkgs/pull/208037#issuecomment-1500919470)], or unsubscribe[https://github.com/notifications/unsubscribe-auth/ACQQFXZ7DPZVAG5Z3N66PQLXAGCVVANCNFSM6AAAAAATKY63OQ]. You are receiving this because you were mentioned.[Tracking image][https://github.com/notifications/beacon/ACQQFX7EES6IULZTXBWRY7LXAGCVVA5CNFSM6AAAAAATKY63OSWGG33NNVSW45C7OR4XAZNMJFZXG5LFINXW23LFNZ2KUY3PNVWWK3TUL5UWJTSZOY3K4.gif]

sorry I never noticed this message ,

lately I have not noticed ZFS complaining when resuming , 
zfs-2.2.99-281_g07e95b467
zfs-kmod-2.2.99-529_g23a489a41
6.9.12-060912-generic 
but I have also been trying my hardest to make sure I export all zfs pools before I suspend 

my ZFS pools spans across multiple disk-shelves using multi-path devices using 3 way mirrors 

if their is still a need to test I am happy to not export and give suspend a few loops 

actually I am spinning up my steam library shelf now , does not matter if that gets nuked  


Pre suspend 
```
io@aio:~$ sudo zpool status
  pool: ZFS15k
 state: ONLINE
config:

	NAME           STATE     READ WRITE CKSUM
	ZFS15k         ONLINE       0     0     0
	  raidz3-0     ONLINE       0     0     0
	    ZFS15kB1   ONLINE       0     0     0
	    ZFS15kB2   ONLINE       0     0     0
	    ZFS15kB3   ONLINE       0     0     0
	    ZFS15kB4   ONLINE       0     0     0
	    ZFS15kB5   ONLINE       0     0     0
	    ZFS15kB6   ONLINE       0     0     0
	    ZFS15kB7   ONLINE       0     0     0
	    ZFS15kB8   ONLINE       0     0     0
	    ZFS15kB9   ONLINE       0     0     0
	    ZFS15kB10  ONLINE       0     0     0
	    ZFS15kB11  ONLINE       0     0     0
	    ZFS15kB12  ONLINE       0     0     0
	    ZFS15kB13  ONLINE       0     0     0
	    ZFS15kB14  ONLINE       0     0     0
	    ZFS15kB15  ONLINE       0     0     0
	    ZFS15kB16  ONLINE       0     0     0
	    ZFS15kB17  ONLINE       0     0     0
	    ZFS15kB18  ONLINE       0     0     0
	    ZFS15kB19  ONLINE       0     0     0
	    ZFS15kB20  ONLINE       0     0     0
	    ZFS15kB21  ONLINE       0     0     0
	    ZFS15kB22  ONLINE       0     0     0
	    ZFS15kB23  ONLINE       0     0     0

errors: No known data errors

  pool: ZFS3WAY
 state: ONLINE
status: Some supported and requested features are not enabled on the pool.
	The pool can still be used, but some features are unavailable.
action: Enable all features using 'zpool upgrade'. Once this is done,
	the pool may no longer be accessible by software that does not support
	the features. See zpool-features(7) for details.
  scan: resilvered 230M in 00:35:36 with 0 errors on Sun Jun  2 14:03:44 2024
config:

	NAME                                 STATE     READ WRITE CKSUM
	ZFS3WAY                              ONLINE       0     0     0
	  mirror-0                           ONLINE       0     0     0
	    dm-uuid-mpath-35000cca234e2d3ca  ONLINE       0     0     0
	    dm-uuid-mpath-350014ee0038627b0  ONLINE       0     0     0
	    dm-uuid-mpath-35000cca234e04c25  ONLINE       0     0     0
	  mirror-1                           ONLINE       0     0     0
	    dm-uuid-mpath-350014ee6032154c1  ONLINE       0     0     0
	    dm-uuid-mpath-350014ee65876e250  ONLINE       0     0     0
	    dm-uuid-mpath-35000cca234e0f391  ONLINE       0     0     0
	  mirror-2                           ONLINE       0     0     0
	    dm-uuid-mpath-35000cca234e04df1  ONLINE       0     0     0
	    dm-uuid-mpath-35000cca234df6934  ONLINE       0     0     0
	    dm-uuid-mpath-35000cca234e496af  ONLINE       0     0     0
	  mirror-3                           ONLINE       0     0     0
	    dm-uuid-mpath-350014ee603229c06  ONLINE       0     0     0
	    dm-uuid-mpath-35000c500501d05fa  ONLINE       0     0     0
	    dm-uuid-mpath-350014ee6adcbfbfb  ONLINE       0     0     0
	  mirror-4                           ONLINE       0     0     0
	    dm-uuid-mpath-350014ee65876d4dd  ONLINE       0     0     0
	    dm-uuid-mpath-350014ee658766abf  ONLINE       0     0     0
	    dm-uuid-mpath-35000cca234e04b50  ONLINE       0     0     0

errors: No known data errors
```

I can confirm it still happens but only to the drives that have been spun down that are internally in the PC
zfs array that was on the shelf that remained powered on is still ok (and I was writing / reading to it during suspend )

I did a suspend test with ZFS15k that has my 15,000 rpm drives that store steam Libary during a game update 
its pool was unaffected because they are external drives that remained power on

how ever ZFS3WAY which is what I store my documents on that are internally connected to the PC's power supply was forced offline and faulted and this was not even having data being written / read to it 

happy to apply any patches / do zfs update build 


![Screenshot from 2024-09-07 10-30-01](https://github.com/user-attachments/assets/4fdec631-3489-473c-8bba-8e9e8909e650)

log file 
[journellog7-8.txt](https://github.com/user-attachments/files/16913876/journellog7-8.txt)

I can do another test and power off the disk-shelf to see how that affects the resume , 
it does normally take about 3 mins before all drives finish spinning up however 

*edit*

so suspending then powering off the shelves , then powering them on and waiting ~ 5 mins for al the drives to spin up then activating pc ZFS is ok 

suspending turning off the shelf then turning it back on and activating pc before they have all stabilized zfs fails 

so zfs is wanting to use them before they have actually re-started back up
