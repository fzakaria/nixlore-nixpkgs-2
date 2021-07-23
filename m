From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No disk space in 21.05 VirtualBox OVA
Date: Fri, 23 Jul 2021 23:28:53 +0000
Message-ID: <131128.c885960603@nixpkgs.nixlore.dev>
In-Reply-To: <131128@nixpkgs.nixlore.dev>
References: <131128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131128#issuecomment-885960603
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[demo@nixos:~]$ lsblk
NAME   MAJ:MIN RM  SIZE RO TYPE MOUNTPOINT
sda      8:0    0  7.6G  0 disk 
└─sda1   8:1    0  7.6G  0 part /
```
```
[demo@nixos:~]$ lsblk -f
NAME   FSTYPE FSVER LABEL UUID                                 FSAVAIL FSUSE% MOUNTPOINT
sda                                                                           
└─sda1 ext4   1.0   nixos fa9ad914-b472-4c48-a740-9f3c974a9156    3.2M    95% /
```
```
[demo@nixos:~]$ lsblk --output-all --json
{
   "blockdevices": [
      {"name":"sda", "kname":"sda", "path":"/dev/sda", "maj:min":"8:0", "fsavail":null, "fssize":null, "fstype":null, "fsused":null, "fsuse%":null, "fsver":null, "mountpoint":null, "label":null, "uuid":null, "ptuuid":"c6777034", "pttype":"dos", "parttype":null, "parttypename":null, "partlabel":null, "partuuid":null, "partflags":null, "ra":128, "ro":false, "rm":false, "hotplug":false, "model":"VBOX_HARDDISK", "serial":"VB00773ac4-abcf21de", "size":"7.6G", "state":"running", "owner":"root", "group":"disk", "mode":"brw-rw----", "alignment":0, "min-io":512, "opt-io":0, "phy-sec":512, "log-sec":512, "rota":true, "sched":"mq-deadline", "rq-size":64, "type":"disk", "disc-aln":0, "disc-gran":"0B", "disc-max":"0B", "disc-zero":false, "wsame":"0B", "wwn":null, "rand":true, "pkname":null, "hctl":"0:0:0:0", "tran":"sata", "subsystems":"block:scsi:pci", "rev":"1.0 ", "vendor":"ATA     ", "zoned":"none", "dax":false,
         "children": [
            {"name":"sda1", "kname":"sda1", "path":"/dev/sda1", "maj:min":"8:1", "fsavail":"3.2M", "fssize":"7.3G", "fstype":"ext4", "fsused":"6.9G", "fsuse%":"95%", "fsver":"1.0", "mountpoint":"/", "label":"nixos", "uuid":"fa9ad914-b472-4c48-a740-9f3c974a9156", "ptuuid":"c6777034", "pttype":"dos", "parttype":"0x83", "parttypename":"Linux", "partlabel":null, "partuuid":"c6777034-01", "partflags":null, "ra":128, "ro":false, "rm":false, "hotplug":false, "model":null, "serial":null, "size":"7.6G", "state":null, "owner":"root", "group":"disk", "mode":"brw-rw----", "alignment":0, "min-io":512, "opt-io":0, "phy-sec":512, "log-sec":512, "rota":true, "sched":"mq-deadline", "rq-size":64, "type":"part", "disc-aln":0, "disc-gran":"0B", "disc-max":"0B", "disc-zero":false, "wsame":"0B", "wwn":null, "rand":true, "pkname":"sda", "hctl":null, "tran":null, "subsystems":"block:scsi:pci", "rev":null, "vendor":null, "zoned":"none", "dax":false}
         ]
      }
   ]
}
```
```
[demo@nixos:~]$ cat /etc/fstab 
# This is a generated file.  Do not edit!
#
# To make changes, edit the fileSystems and swapDevices NixOS options
# in your /etc/nixos/configuration.nix file.

# Filesystems.
/dev/disk/by-label/nixos / ext4 x-nixos.autoresize 0 1


# Swap devices.
/var/swap none swap defaults
```
