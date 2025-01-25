From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 5 support
Date: Sat, 25 Jan 2025 22:41:25 +0000
Message-ID: <260754.c2614122573@nixpkgs.nixlore.dev>
In-Reply-To: <260754@nixpkgs.nixlore.dev>
References: <260754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260754#issuecomment-2614122573
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Woot woot!  Thanks to the comment above: https://github.com/NixOS/nixpkgs/issues/260754#issuecomment-2501839916

Thanks @gk5885 

I originally tried to compile this flake on my amd64 machine, but after >12 hours I gave up.  It took ~4 hours to build on a pi5 with nvme running Raspberry Pi OS with nix on it. - This makes no sense to me.  Why does the compiler care what architecture it is running on?  It shouldn't need emulation.  Does anyone understand this please?


It works!  This is running from the SD

```
[das@myrpi5:~]$ cat /etc/lsb-release
DISTRIB_CODENAME=vicuna
DISTRIB_DESCRIPTION="NixOS 24.11 (Vicuna)"
DISTRIB_ID=nixos
DISTRIB_RELEASE="24.11"
LSB_VERSION="24.11 (Vicuna)"

[das@myrpi5:~]$ uname -a
Linux myrpi5 6.6.51 #1-NixOS SMP Tue Jan  1 00:00:00 UTC 1980 aarch64 GNU/Linux

[das@myrpi5:~]$ cat /proc/cpuinfo
processor       : 0
BogoMIPS        : 108.00
Features        : fp asimd evtstrm aes pmull sha1 sha2 crc32 atomics fphp asimdhp cpuid asimdrdm lrcpc dcpop asimddp
CPU implementer : 0x41
CPU architecture: 8
CPU variant     : 0x4
CPU part        : 0xd0b
CPU revision    : 1

processor       : 1
BogoMIPS        : 108.00
Features        : fp asimd evtstrm aes pmull sha1 sha2 crc32 atomics fphp asimdhp cpuid asimdrdm lrcpc dcpop asimddp
CPU implementer : 0x41
CPU architecture: 8
CPU variant     : 0x4
CPU part        : 0xd0b
CPU revision    : 1

processor       : 2
BogoMIPS        : 108.00
Features        : fp asimd evtstrm aes pmull sha1 sha2 crc32 atomics fphp asimdhp cpuid asimdrdm lrcpc dcpop asimddp
CPU implementer : 0x41
CPU architecture: 8
CPU variant     : 0x4
CPU part        : 0xd0b
CPU revision    : 1

processor       : 3
BogoMIPS        : 108.00
Features        : fp asimd evtstrm aes pmull sha1 sha2 crc32 atomics fphp asimdhp cpuid asimdrdm lrcpc dcpop asimddp
CPU implementer : 0x41
CPU architecture: 8
CPU variant     : 0x4
CPU part        : 0xd0b
CPU revision    : 1

Revision        : d04170
Serial          : 36b877a2197adec6
Model           : Raspberry Pi 5 Model B Rev 1.0

[das@myrpi5:~]$ df -H
Filesystem                   Size  Used Avail Use% Mounted on
devtmpfs                     421M     0  421M   0% /dev
tmpfs                        4.3G     0  4.3G   0% /dev/shm
tmpfs                        2.2G   19M  2.1G   1% /run
/dev/disk/by-label/NIXOS_SD  126G  3.7G  117G   4% /
tmpfs                        1.1M     0  1.1M   0% /run/credentials/systemd-journald.service
tmpfs                        1.1M     0  1.1M   0% /run/credentials/systemd-sysctl.service
tmpfs                        1.1M     0  1.1M   0% /run/credentials/systemd-tmpfiles-setup-dev-early.service
tmpfs                        1.1M     0  1.1M   0% /run/credentials/systemd-tmpfiles-setup-dev.service
tmpfs                        4.3G  2.0M  4.3G   1% /run/wrappers
tmpfs                        1.1M     0  1.1M   0% /run/credentials/systemd-vconsole-setup.service
/dev/mmcblk0p1               134M   71M   64M  53% /boot/firmware
tmpfs                        1.1M     0  1.1M   0% /run/credentials/systemd-tmpfiles-setup.service
tmpfs                        1.1M     0  1.1M   0% /run/credentials/getty@tty1.service
tmpfs                        1.1M     0  1.1M   0% /run/credentials/serial-getty@ttyAMA10.service
tmpfs                        842M   17k  842M   1% /run/user/1000

[das@myrpi5:~]$ lsblk
NAME        MAJ:MIN RM   SIZE RO TYPE MOUNTPOINTS
mmcblk0     179:0    0 119.1G  0 disk
├─mmcblk0p1 179:1    0   128M  0 part /boot/firmware
└─mmcblk0p2 179:2    0   119G  0 part /nix/store
                                      /
nvme0n1     259:0    0 931.5G  0 disk
└─nvme0n1p1 259:1    0 931.5G  0 part
```

Updated the wiki with a link to this ticket
https://wiki.nixos.org/w/index.php?title=NixOS_on_ARM%2FRaspberry_Pi_5&wvprov=sticky-header#Build_NixOS_to_run_on_Raspberry_Pi_5
