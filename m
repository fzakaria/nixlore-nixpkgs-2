From: "FrostKiwi" <FrostKiwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Delayed failure with minimal config following official docs: /boot/efi: mount(2) system call failed: No space left on device
Date: Tue, 07 Feb 2023 06:42:09 +0000
Message-ID: <214871.c1420273227@nixpkgs.nixlore.dev>
In-Reply-To: <214871@nixpkgs.nixlore.dev>
References: <214871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214871#issuecomment-1420273227
X-GitHub-Login: FrostKiwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes... I am not sure, but this might indeed be an issue.

It's a bit early to judge, but I think that was it! 🥳 Careful celebration, server seems to be in remission. I not only `chattr +i`, but deleted it also, so ZFS would recreate it with proper permissions, as they were changed to remove write permissions as per documentation. It was recreated automatically by ZFS as assumed.

The main early onset symptom seems gone! Each time I would `nixos-rebuild switch`, the final step would get longer and longer, until things errored out with the disk full message. `nixos-rebuild switch` would start being only being seconds long, but would progressively take longer and longer, at some point with `acccounts-daemon.service` failing to restart, before the no space left message appeared after another invocation. Now `nixos-rebuild switch` returns within seconds each time. So I have a good feeling this will survive.

> That would have been enough to make the system boot.

As such, the step is completely unnecessary, whether it caused my issues or not, because as per documentation, `zpool export -a` is *already* performed, which should satisfy your export step. I altered the docs and created a pull request: https://github.com/openzfs/openzfs-docs/pull/381. Would love to know whether or not you think this alternation checks out.

> fwupdmgr get-updates

Complete server is very fresh OOTB, so it returned with no updates.
```console
Devices with no available firmware updates:
 • MG07ACA14TE
 • MG07ACA14TE
 • MG07ACA14TE
 • MG07ACA14TE
 • SSD 980 PRO 1TB
 • SSD 980 PRO 1TB
No updatable devices
```
> BTW, I would also check whether the motherboard has any BIOS updates, just in case.

I specifically updated everything before deploying that Supermicro H12SSL. The Motherboard bios, BMC firmware the whole shebang.

> smartctl -t long

Issued those commands, returned the next morning and copied the results of `smartctl -a` and `smartctl -x` (both commands identical outputs). Seems perfectly clean:
smartctl -a of NVME SSD1
```console
smartctl 7.3 2022-02-28 r5338 [x86_64-linux-6.1.9] (local build)
Copyright (C) 2002-22, Bruce Allen, Christian Franke, www.smartmontools.org

=== START OF INFORMATION SECTION ===
Model Number:                       Samsung SSD 980 PRO 1TB
Serial Number:                      S5GXNX0T<redacted>
Firmware Version:                   5B2QGXA7
PCI Vendor/Subsystem ID:            0x144d
IEEE OUI Identifier:                0x002538
Total NVM Capacity:                 1,000,204,886,016 [1.00 TB]
Unallocated NVM Capacity:           0
Controller ID:                      6
NVMe Version:                       1.3
Number of Namespaces:               1
Namespace 1 Size/Capacity:          1,000,204,886,016 [1.00 TB]
Namespace 1 Utilization:            17,607,667,712 [17.6 GB]
Namespace 1 Formatted LBA Size:     512
Namespace 1 IEEE EUI-64:            002538 b921be1d9e
Local Time is:                      Tue Feb  7 02:15:52 2023 CET
Firmware Updates (0x16):            3 Slots, no Reset required
Optional Admin Commands (0x0017):   Security Format Frmw_DL Self_Test
Optional NVM Commands (0x0057):     Comp Wr_Unc DS_Mngmt Sav/Sel_Feat Timestmp
Log Page Attributes (0x0f):         S/H_per_NS Cmd_Eff_Lg Ext_Get_Lg Telmtry_Lg
Maximum Data Transfer Size:         128 Pages
Warning  Comp. Temp. Threshold:     82 Celsius
Critical Comp. Temp. Threshold:     85 Celsius

Supported Power States
St Op     Max   Active     Idle   RL RT WL WT  Ent_Lat  Ex_Lat
 0 +     8.49W       -        -    0  0  0  0        0       0
 1 +     4.48W       -        -    1  1  1  1        0     200
 2 +     3.18W       -        -    2  2  2  2        0    1000
 3 -   0.0400W       -        -    3  3  3  3     2000    1200
 4 -   0.0050W       -        -    4  4  4  4      500    9500

Supported LBA Sizes (NSID 0x1)
Id Fmt  Data  Metadt  Rel_Perf
 0 +     512       0         0

=== START OF SMART DATA SECTION ===
SMART overall-health self-assessment test result: PASSED

SMART/Health Information (NVMe Log 0x02)
Critical Warning:                   0x00
Temperature:                        30 Celsius
Available Spare:                    100%
Available Spare Threshold:          10%
Percentage Used:                    0%
Data Units Read:                    13,986 [7.16 GB]
Data Units Written:                 2,565,130 [1.31 TB]
Host Read Commands:                 530,336
Host Write Commands:                28,001,809
Controller Busy Time:               264
Power Cycles:                       30
Power On Hours:                     15
Unsafe Shutdowns:                   16
Media and Data Integrity Errors:    0
Error Information Log Entries:      0
Warning  Comp. Temperature Time:    0
Critical Comp. Temperature Time:    0
Temperature Sensor 1:               30 Celsius
Temperature Sensor 2:               38 Celsius

Error Information (NVMe Log 0x01, 16 of 64 entries)
No Errors Logged
```
smartctl -a of NVME SSD2
```console
smartctl 7.3 2022-02-28 r5338 [x86_64-linux-6.1.9] (local build)
Copyright (C) 2002-22, Bruce Allen, Christian Franke, www.smartmontools.org

=== START OF INFORMATION SECTION ===
Model Number:                       Samsung SSD 980 PRO 1TB
Serial Number:                      S5GXN<redacted>
Firmware Version:                   5B2QGXA7
PCI Vendor/Subsystem ID:            0x144d
IEEE OUI Identifier:                0x002538
Total NVM Capacity:                 1,000,204,886,016 [1.00 TB]
Unallocated NVM Capacity:           0
Controller ID:                      6
NVMe Version:                       1.3
Number of Namespaces:               1
Namespace 1 Size/Capacity:          1,000,204,886,016 [1.00 TB]
Namespace 1 Utilization:            17,564,291,072 [17.5 GB]
Namespace 1 Formatted LBA Size:     512
Namespace 1 IEEE EUI-64:            002538 b921be1d9f
Local Time is:                      Tue Feb  7 02:16:55 2023 CET
Firmware Updates (0x16):            3 Slots, no Reset required
Optional Admin Commands (0x0017):   Security Format Frmw_DL Self_Test
Optional NVM Commands (0x0057):     Comp Wr_Unc DS_Mngmt Sav/Sel_Feat Timestmp
Log Page Attributes (0x0f):         S/H_per_NS Cmd_Eff_Lg Ext_Get_Lg Telmtry_Lg
Maximum Data Transfer Size:         128 Pages
Warning  Comp. Temp. Threshold:     82 Celsius
Critical Comp. Temp. Threshold:     85 Celsius

Supported Power States
St Op     Max   Active     Idle   RL RT WL WT  Ent_Lat  Ex_Lat
 0 +     8.49W       -        -    0  0  0  0        0       0
 1 +     4.48W       -        -    1  1  1  1        0     200
 2 +     3.18W       -        -    2  2  2  2        0    1000
 3 -   0.0400W       -        -    3  3  3  3     2000    1200
 4 -   0.0050W       -        -    4  4  4  4      500    9500

Supported LBA Sizes (NSID 0x1)
Id Fmt  Data  Metadt  Rel_Perf
 0 +     512       0         0

=== START OF SMART DATA SECTION ===
SMART overall-health self-assessment test result: PASSED

SMART/Health Information (NVMe Log 0x02)
Critical Warning:                   0x00
Temperature:                        30 Celsius
Available Spare:                    100%
Available Spare Threshold:          10%
Percentage Used:                    0%
Data Units Read:                    13,138 [6.72 GB]
Data Units Written:                 2,565,051 [1.31 TB]
Host Read Commands:                 541,733
Host Write Commands:                28,036,790
Controller Busy Time:               262
Power Cycles:                       30
Power On Hours:                     15
Unsafe Shutdowns:                   16
Media and Data Integrity Errors:    0
Error Information Log Entries:      0
Warning  Comp. Temperature Time:    0
Critical Comp. Temperature Time:    0
Temperature Sensor 1:               30 Celsius
Temperature Sensor 2:               37 Celsius

Error Information (NVMe Log 0x01, 16 of 64 entries)
No Errors Logged
```
