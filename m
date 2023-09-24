From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NVMe Issues on recent kernels.
Date: Sun, 24 Sep 2023 23:56:22 +0000
Message-ID: <257159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257159
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

/dev/nvme0 becomes unavailable and causes / to unmount leading to an unresponsive system.

Smartctl output
```
sudo smartctl -a /dev/nvme0
smartctl 7.3 2022-02-28 r5338 [x86_64-linux-6.5.5] (local build)
Copyright (C) 2002-22, Bruce Allen, Christian Franke, www.smartmontools.org

=== START OF INFORMATION SECTION ===
Model Number:                       Force MP600
Serial Number:                      [REDACTED]
Firmware Version:                   EGFM11.0
PCI Vendor/Subsystem ID:            0x1987
IEEE OUI Identifier:                0x6479a7
Total NVM Capacity:                 2,000,398,934,016 [2.00 TB]
Unallocated NVM Capacity:           0
Controller ID:                      1
NVMe Version:                       1.3
Number of Namespaces:               1
Namespace 1 Size/Capacity:          2,000,398,934,016 [2.00 TB]
Namespace 1 Formatted LBA Size:     512
Namespace 1 IEEE EUI-64:            6479a7 2161894542
Local Time is:                      Sun Sep 24 17:44:05 2023 CST
Firmware Updates (0x12):            1 Slot, no Reset required
Optional Admin Commands (0x0017):   Security Format Frmw_DL Self_Test
Optional NVM Commands (0x005d):     Comp DS_Mngmt Wr_Zero Sav/Sel_Feat Timestmp
Log Page Attributes (0x08):         Telmtry_Lg
Maximum Data Transfer Size:         512 Pages
Warning  Comp. Temp. Threshold:     70 Celsius
Critical Comp. Temp. Threshold:     90 Celsius

Supported Power States
St Op     Max   Active     Idle   RL RT WL WT  Ent_Lat  Ex_Lat
 0 +    10.73W       -        -    0  0  0  0        0       0
 1 +     7.69W       -        -    1  1  1  1        0       0
 2 +     6.18W       -        -    2  2  2  2        0       0
 3 -   0.0490W       -        -    3  3  3  3     2000    2000
 4 -   0.0018W       -        -    4  4  4  4    25000   25000

Supported LBA Sizes (NSID 0x1)
Id Fmt  Data  Metadt  Rel_Perf
 0 +     512       0         2
 1 -    4096       0         1

=== START OF SMART DATA SECTION ===
SMART overall-health self-assessment test result: PASSED

SMART/Health Information (NVMe Log 0x02)
Critical Warning:                   0x00
Temperature:                        55 Celsius
Available Spare:                    100%
Available Spare Threshold:          5%
Percentage Used:                    16%
Data Units Read:                    339,743,326 [173 TB]
Data Units Written:                 439,068,487 [224 TB]
Host Read Commands:                 11,765,950,011
Host Write Commands:                6,832,718,155
Controller Busy Time:               17,515
Power Cycles:                       2,923
Power On Hours:                     18,937
Unsafe Shutdowns:                   435
Media and Data Integrity Errors:    0
Error Information Log Entries:      2,690
Warning  Comp. Temperature Time:    59
Critical Comp. Temperature Time:    0

Error Information (NVMe Log 0x01, 16 of 63 entries)
Num   ErrCount  SQId   CmdId  Status  PELoc          LBA  NSID    VS
  0       2690     0  0x0008  0x4004  0x028            0     0     -
```
### Steps To Reproduce

NVMe + 6.5 kernel (either on main branch, staging-next branch, or staging-next + gnome branch)

### Expected behavior
Not like this UnU

### Screenshots

Error messages before rebooting
![IMG20230924173611](https://github.com/NixOS/nixpkgs/assets/303897/23c11adc-9acb-4cb0-8782-70883f86c52b)

![IMG20230924173707](https://github.com/NixOS/nixpkgs/assets/303897/78668b26-eed7-4bed-a591-7ff81536ac63)

### Additional context

Related to #253418

Related to https://bbs.archlinux.org/viewtopic.php?id=288316
Related to https://discussion.fedoraproject.org/t/laptop-does-not-show-luks-password-prompt-as-nvme-fails-with-kernel-6-4-11-kernel-6-4-12/88622
Related to https://lore.kernel.org/lkml/30b69186-5a6e-4f53-b24c-2221926fc3b4@sapience.com/T/
Related to https://bugzilla.redhat.com/show_bug.cgi?id=2232838

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.5, NixOS, 23.11 (Tapir), 23.11.git.49bb21b4a2e5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"nixos, nixos-small"`
 - channels(fabian): `"home-manager, nixos-19.03-19.03, nixos-19.09-19.09, nixos-20.03-20.03, nixos-20.09-20.09, nixos-21.05-21.05, nixos-21.11-21.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
hw-probe: https://linux-hardware.org/?probe=007bb33fbf

---
GitHub: https://github.com/NixOS/nixpkgs/issues/257159
