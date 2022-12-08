From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] prometheus-smartctl-exporter: unstable-2020-11-14 -> 0.9.1
Date: Thu, 08 Dec 2022 11:15:54 +0000
Message-ID: <205123.c1342556582@nixpkgs.nixlore.dev>
In-Reply-To: <205123@nixpkgs.nixlore.dev>
References: <205123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205123#issuecomment-1342556582
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even after changing the group of the bare NVMe devices to disk, the exporter does not have permission to check the automatically discovered devices.

```
crw------- 1 root disk 247, 0 12. Nov 16:13 /dev/nvme0
crw------- 1 root disk 247, 1 12. Nov 16:13 /dev/nvme1
```

```
smartctl_exporter[1879799]: [Warning] S.M.A.R.T. output reading error: exit status 2
smartctl_exporter[1879799]: [Warning] The device error log contains records of errors.
smartctl_exporter[1879799]: [Error] Smartctl open device: /dev/nvme0 failed: Permission denied
smartctl_exporter[1879799]: [Error] smartctl returned bad data for device /dev/nvme0
````

```
❯ stat /dev/nvme?
  File: /dev/nvme0
  Size: 0         	Blocks: 0          IO Block: 4096   character special file
Device: 0,5	Inode: 113         Links: 1     Device type: 247,0
Access: (0600/crw-------)  Uid: (    0/    root)   Gid: (    6/    disk)
Access: 2022-11-12 16:13:50.412085133 +0100
Modify: 2022-11-12 16:13:50.412085133 +0100
Change: 2022-12-08 12:11:37.188926011 +0100
 Birth: -
```

Even though that should be covered by `DeviceAllow=char-nvme`:

```
❯ cat /proc/devices | grep 247
247 nvme
```

Not a regression, so not a blocker.
