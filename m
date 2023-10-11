From: "Hubro" <Hubro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NVMe Issues on recent kernels.
Date: Wed, 11 Oct 2023 19:14:05 +0000
Message-ID: <257159.c1758367592@nixpkgs.nixlore.dev>
In-Reply-To: <257159@nixpkgs.nixlore.dev>
References: <257159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257159#issuecomment-1758367592
X-GitHub-Login: Hubro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still happens to me on 6.5.6.
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.6, NixOS, 23.05 (Stoat), 23.05.4112.5a237aecb572`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - channels(root): `"home-manager-23.05.tar.gz, nixos-23.05, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
![Error](https://github.com/NixOS/nixpkgs/assets/597206/297d6e97-6a96-4c27-a745-38a5959735a0)

Symptoms are the same as reported by @fabianhjr, root filesystem is remounted as read-only, applications crash and system becomes unresponsive. PC must be forcefully shut down with the power button. This happens at least daily, and almost always while I'm away from the PC for a while, which makes the message "Does your device have a faulty power saving mode enabled?" sound like it's probably onto something.

---

`$ nix-shell -p smartmontools --run "sudo smartctl -a /dev/nvme0"`
```
nix-shell -p smartmontools --run "sudo smartctl -a /dev/nvme0"
smartctl 7.3 2022-02-28 r5338 [x86_64-linux-6.5.6] (local build)
Copyright (C) 2002-22, Bruce Allen, Christian Franke, www.smartmontools.org

=== START OF INFORMATION SECTION ===
Model Number:                       INTEL SSDPEKKW256G7
Serial Number:                      BTPY64540C11256D
Firmware Version:                   PSF100C
PCI Vendor/Subsystem ID:            0x8086
IEEE OUI Identifier:                0x5cd2e4
Controller ID:                      1
NVMe Version:                       1.2
Number of Namespaces:               1
Namespace 1 Size/Capacity:          256,060,514,304 [256 GB]
Namespace 1 Formatted LBA Size:     512
Local Time is:                      Wed Oct 11 21:10:46 2023 CEST
Firmware Updates (0x12):            1 Slot, no Reset required
Optional Admin Commands (0x0006):   Format Frmw_DL
Optional NVM Commands (0x001e):     Wr_Unc DS_Mngmt Wr_Zero Sav/Sel_Feat
Log Page Attributes (0x03):         S/H_per_NS Cmd_Eff_Lg
Maximum Data Transfer Size:         32 Pages
Warning  Comp. Temp. Threshold:     70 Celsius
Critical Comp. Temp. Threshold:     80 Celsius

Supported Power States
St Op     Max   Active     Idle   RL RT WL WT  Ent_Lat  Ex_Lat
 0 +     9.00W       -        -    0  0  0  0        5       5
 1 +     4.60W       -        -    1  1  1  1       30      30
 2 +     3.80W       -        -    2  2  2  2       30      30
 3 -   0.0700W       -        -    3  3  3  3    10000     300
 4 -   0.0050W       -        -    4  4  4  4     2000   10000

Supported LBA Sizes (NSID 0x1)
Id Fmt  Data  Metadt  Rel_Perf
 0 +     512       0         0

=== START OF SMART DATA SECTION ===
SMART overall-health self-assessment test result: PASSED

SMART/Health Information (NVMe Log 0x02)
Critical Warning:                   0x00
Temperature:                        33 Celsius
Available Spare:                    100%
Available Spare Threshold:          10%
Percentage Used:                    3%
Data Units Read:                    51,873,813 [26.5 TB]
Data Units Written:                 16,447,878 [8.42 TB]
Host Read Commands:                 997,282,540
Host Write Commands:                351,517,300
Controller Busy Time:               2,492
Power Cycles:                       296
Power On Hours:                     9,876
Unsafe Shutdowns:                   60
Media and Data Integrity Errors:    0
Error Information Log Entries:      0
Warning  Comp. Temperature Time:    1103
Critical Comp. Temperature Time:    0

Error Information (NVMe Log 0x01, 16 of 64 entries)
No Errors Logged
```
