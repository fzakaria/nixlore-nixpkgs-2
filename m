From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZFS autoexpand doesn't work
Date: Sat, 12 Dec 2020 17:20:33 +0000
Message-ID: <106745.c743786636@nixpkgs.nixlore.dev>
In-Reply-To: <106745@nixpkgs.nixlore.dev>
References: <106745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106745#issuecomment-743786636
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure... Note this is some output I saw on AWS with the EBS volume expanding underneath it:

```
KERNEL[18075.519734] change   /devices/vbd-51824/block/xvdh (block)
ACTION=change
DEVPATH=/devices/vbd-51824/block/xvdh
SUBSYSTEM=block
RESIZE=1
DEVNAME=/dev/xvdh
DEVTYPE=disk
SEQNUM=19165
MAJOR=202
MINOR=112

UDEV  [18075.550784] change   /devices/vbd-51824/block/xvdh (block)
ACTION=change
DEVPATH=/devices/vbd-51824/block/xvdh
SUBSYSTEM=block
RESIZE=1
DEVNAME=/dev/xvdh
DEVTYPE=disk
SEQNUM=19165
USEC_INITIALIZED=17961957234
PATH=/nix/store/v6mbbji6ziwz0mvrmcgsgwkn2ad1ii0j-udev-path/bin:/nix/store/v6mbbji6ziwz0mvrmcgsgwkn2ad1ii0j-udev-path/sbin
ID_PART_TABLE_UUID=b3d6e0b4-4929-9441-b3ee-bf205409dc2e
ID_PART_TABLE_TYPE=gpt
.ID_FS_TYPE_NEW=
ID_FS_TYPE=
MAJOR=202
MINOR=112
DEVLINKS=/dev/sdh
TAGS=:systemd:




Dec 10 00:34:53 ip-172-31-17-148.us-east-2.compute.internal kernel: Setting capacity to 23068672
Dec 10 00:34:53 ip-172-31-17-148.us-east-2.compute.internal kernel: xvdh: detected capacity change from 10737418240 to 11811160064
```

but afaik it never expanded until I manually ran online -e.
