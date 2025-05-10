From: "nothingnesses" <nothingnesses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: iwd needs restart after suspending
Date: Sat, 10 May 2025 16:04:18 +0000
Message-ID: <186274.c2868993853@nixpkgs.nixlore.dev>
In-Reply-To: <186274@nixpkgs.nixlore.dev>
References: <186274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186274#issuecomment-2868993853
X-GitHub-Login: nothingnesses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xaverdh Disabling NetworkManager didn't work.

### Truncated `dmesg` outputs after re-enabling NetworkManager, with most irrelevant lines removed

```
[    0.358201] NET: Registered PF_INET protocol family
[    0.358302] IP idents hash table entries: 262144 (order: 9, 2097152 bytes, linear)
[    0.360443] tcp_listen_portaddr_hash hash table entries: 16384 (order: 6, 262144 bytes, linear)
[    0.360463] Table-perturb hash table entries: 65536 (order: 6, 262144 bytes, linear)
[    0.360539] TCP established hash table entries: 262144 (order: 9, 2097152 bytes, linear)
[    0.360701] TCP bind hash table entries: 65536 (order: 9, 2097152 bytes, linear)
[    0.360760] TCP: Hash tables configured (established 262144 bind 65536)
[    0.360840] MPTCP token hash table entries: 32768 (order: 7, 786432 bytes, linear)
[    0.360880] UDP hash table entries: 16384 (order: 7, 524288 bytes, linear)
[    0.360919] UDP-Lite hash table entries: 16384 (order: 7, 524288 bytes, linear)
[    0.360974] NET: Registered PF_UNIX/PF_LOCAL protocol family
[    0.360981] NET: Registered PF_XDP protocol family
[    0.387159] NET: Registered PF_INET6 protocol family
[    0.393816] Segment Routing with IPv6
[    0.393827] In-situ OAM (IOAM) with IPv6
[    2.714132] mt7921e 0000:01:00.0: enabling device (0000 -> 0002)
[    2.719460] mt7921e 0000:01:00.0: ASIC revision: 79220010
[    2.795334] mt7921e 0000:01:00.0: HW/SW Version: 0x8a108a10, Build Time: 20241106163228a
[    2.810402] mt7921e 0000:01:00.0: WM Firmware Version: ____000000, Build Time: 20241106163310
[    3.842806] Bluetooth: Core ver 2.22
[    3.842821] NET: Registered PF_BLUETOOTH protocol family
[    3.842822] Bluetooth: HCI device and connection manager initialized
[    3.842825] Bluetooth: HCI socket layer initialized
[    3.842827] Bluetooth: L2CAP socket layer initialized
[    3.842829] Bluetooth: SCO socket layer initialized
[    3.866255] Bluetooth: hci0: HW/SW Version: 0x008a008a, Build Time: 20241106163512
[    4.005296] Bluetooth: hci0: Device setup in 138417 usecs
[    4.005307] Bluetooth: hci0: HCI Enhanced Setup Synchronous Connection command is advertised, but not supported.
[    4.195240] NET: Registered PF_ALG protocol family
[    7.988439] wlan0: authenticate with d4:24:dd:12:ed:76
[    8.489665] wlan0: send auth to d4:24:dd:12:ed:76 (try 1/3)
[    8.492730] wlan0: aborting authentication with d4:24:dd:12:ed:76 by local choice (Reason: 3=DEAUTH_LEAVING)
[   13.107450] NET: Registered PF_QIPCRTR protocol family
[   26.792551] wlan0: authenticate with d4:24:dd:12:ed:76
[   26.827619] wlan0: send auth to d4:24:dd:12:ed:76 (try 1/3)
[   26.830473] wlan0: authenticated
[   26.831449] wlan0: associate with d4:24:dd:12:ed:76 (try 1/3)
[   26.848460] wlan0: RX AssocResp from d4:24:dd:12:ed:76 (capab=0x1011 status=0 aid=18)
[   26.877542] wlan0: associated
[   26.877596] wlan0: Limiting TX power to 30 (30 - 0) dBm as advertised by d4:24:dd:12:ed:76
[   27.168299] NET: Registered PF_PACKET protocol family
[  121.651280] wlan0: deauthenticating from d4:24:dd:12:ed:76 by local choice (Reason: 3=DEAUTH_LEAVING)
[  122.143314] PM: suspend entry (s2idle)
[  122.146516] Filesystems sync: 0.003 seconds
[  122.148852] Freezing user space processes
[  122.150326] Freezing user space processes completed (elapsed 0.001 seconds)
[  122.150330] OOM killer disabled.
[  122.150332] Freezing remaining freezable tasks
[  122.151426] Freezing remaining freezable tasks completed (elapsed 0.001 seconds)
[  122.151428] printk: Suspending console(s) (use no_console_suspend to debug)
[  122.446399] pcieport 0000:00:08.3: quirk: disabling D3cold for suspend
[  122.447493] ACPI: EC: interrupt blocked
[  126.191827] ACPI: EC: interrupt unblocked
[  126.537356] [drm] PCIE GART of 512M enabled (table at 0x000000801FD00000).
[  126.537454] amdgpu 0000:c1:00.0: amdgpu: SMU is resuming...
[  126.541227] amdgpu 0000:c1:00.0: amdgpu: SMU is resumed successfully!
[  126.551539] nvme nvme0: 15/0/0 default/read/poll queues
[  126.800037] [drm] VCN decode and encode initialized successfully(under DPG Mode).
[  126.800225] amdgpu 0000:c1:00.0: [drm:jpeg_v4_0_hw_init [amdgpu]] JPEG decode initialized successfully.
[  126.800536] amdgpu 0000:c1:00.0: amdgpu: ring gfx_0.0.0 uses VM inv eng 0 on hub 0
[  126.800539] amdgpu 0000:c1:00.0: amdgpu: ring comp_1.0.0 uses VM inv eng 1 on hub 0
[  126.800541] amdgpu 0000:c1:00.0: amdgpu: ring comp_1.1.0 uses VM inv eng 4 on hub 0
[  126.800543] amdgpu 0000:c1:00.0: amdgpu: ring comp_1.2.0 uses VM inv eng 6 on hub 0
[  126.800544] amdgpu 0000:c1:00.0: amdgpu: ring comp_1.3.0 uses VM inv eng 7 on hub 0
[  126.800546] amdgpu 0000:c1:00.0: amdgpu: ring comp_1.0.1 uses VM inv eng 8 on hub 0
[  126.800547] amdgpu 0000:c1:00.0: amdgpu: ring comp_1.1.1 uses VM inv eng 9 on hub 0
[  126.800548] amdgpu 0000:c1:00.0: amdgpu: ring comp_1.2.1 uses VM inv eng 10 on hub 0
[  126.800550] amdgpu 0000:c1:00.0: amdgpu: ring comp_1.3.1 uses VM inv eng 11 on hub 0
[  126.800551] amdgpu 0000:c1:00.0: amdgpu: ring sdma0 uses VM inv eng 12 on hub 0
[  126.800552] amdgpu 0000:c1:00.0: amdgpu: ring vcn_unified_0 uses VM inv eng 0 on hub 8
[  126.800554] amdgpu 0000:c1:00.0: amdgpu: ring jpeg_dec uses VM inv eng 1 on hub 8
[  126.800555] amdgpu 0000:c1:00.0: amdgpu: ring mes_kiq_3.1.0 uses VM inv eng 13 on hub 0
[  126.806079] [drm] ring gfx_32791.1.1 was added
[  126.806832] [drm] ring compute_32791.2.2 was added
[  126.807537] [drm] ring sdma_32791.3.3 was added
[  126.807572] [drm] ring gfx_32791.1.1 ib test pass
[  126.807609] [drm] ring compute_32791.2.2 ib test pass
[  126.807720] [drm] ring sdma_32791.3.3 ib test pass
[  127.062440] OOM killer enabled.
[  127.062442] Restarting tasks ... done.
[  127.064690] random: crng reseeded on system resumption
[  127.066406] PM: suspend exit
[  127.626362] wlan0: authenticate with d4:24:dd:12:ed:76
[  127.660446] wlan0: send auth to d4:24:dd:12:ed:76 (try 1/3)
[  127.660577] wlan0: aborting authentication with d4:24:dd:12:ed:76 by local choice (Reason: 3=DEAUTH_LEAVING)
[  601.540699] wlan0: authenticate with d4:24:dd:12:ed:76
[  601.575225] wlan0: send auth to d4:24:dd:12:ed:76 (try 1/3)
[  601.597646] wlan0: send auth to d4:24:dd:12:ed:76 (try 2/3)
[  601.613490] wlan0: send auth to d4:24:dd:12:ed:76 (try 3/3)
[  601.626831] wlan0: authenticated
[  601.627561] wlan0: associate with d4:24:dd:12:ed:76 (try 1/3)
[  601.643985] wlan0: RX AssocResp from d4:24:dd:12:ed:76 (capab=0x1011 status=0 aid=31)
[  601.673059] wlan0: associated
[  601.746459] wlan0: Limiting TX power to 30 (30 - 0) dBm as advertised by d4:24:dd:12:ed:76
[  963.341424] wlan0: deauthenticating from d4:24:dd:12:ed:76 by local choice (Reason: 3=DEAUTH_LEAVING)
[  963.694912] PM: suspend entry (s2idle)
[  963.696939] Filesystems sync: 0.002 seconds
[  963.698350] Freezing user space processes
[  963.699620] Freezing user space processes completed (elapsed 0.001 seconds)
[  963.699622] OOM killer disabled.
[  963.699623] Freezing remaining freezable tasks
[  963.700678] Freezing remaining freezable tasks completed (elapsed 0.001 seconds)
[  963.700683] printk: Suspending console(s) (use no_console_suspend to debug)
[  964.629252] ACPI: EC: interrupt blocked
[  967.112642] ACPI: EC: interrupt unblocked
[  967.462984] [drm] PCIE GART of 512M enabled (table at 0x000000801FD00000).
[  967.463049] amdgpu 0000:c1:00.0: amdgpu: SMU is resuming...
[  967.466850] amdgpu 0000:c1:00.0: amdgpu: SMU is resumed successfully!
[  967.477164] nvme nvme0: 15/0/0 default/read/poll queues
[  967.701628] [drm] VCN decode and encode initialized successfully(under DPG Mode).
[  967.701846] amdgpu 0000:c1:00.0: [drm:jpeg_v4_0_hw_init [amdgpu]] JPEG decode initialized successfully.
[  967.702146] amdgpu 0000:c1:00.0: amdgpu: ring gfx_0.0.0 uses VM inv eng 0 on hub 0
[  967.702149] amdgpu 0000:c1:00.0: amdgpu: ring comp_1.0.0 uses VM inv eng 1 on hub 0
[  967.702151] amdgpu 0000:c1:00.0: amdgpu: ring comp_1.1.0 uses VM inv eng 4 on hub 0
[  967.702152] amdgpu 0000:c1:00.0: amdgpu: ring comp_1.2.0 uses VM inv eng 6 on hub 0
[  967.702154] amdgpu 0000:c1:00.0: amdgpu: ring comp_1.3.0 uses VM inv eng 7 on hub 0
[  967.702155] amdgpu 0000:c1:00.0: amdgpu: ring comp_1.0.1 uses VM inv eng 8 on hub 0
[  967.702156] amdgpu 0000:c1:00.0: amdgpu: ring comp_1.1.1 uses VM inv eng 9 on hub 0
[  967.702157] amdgpu 0000:c1:00.0: amdgpu: ring comp_1.2.1 uses VM inv eng 10 on hub 0
[  967.702159] amdgpu 0000:c1:00.0: amdgpu: ring comp_1.3.1 uses VM inv eng 11 on hub 0
[  967.702160] amdgpu 0000:c1:00.0: amdgpu: ring sdma0 uses VM inv eng 12 on hub 0
[  967.702161] amdgpu 0000:c1:00.0: amdgpu: ring vcn_unified_0 uses VM inv eng 0 on hub 8
[  967.702163] amdgpu 0000:c1:00.0: amdgpu: ring jpeg_dec uses VM inv eng 1 on hub 8
[  967.702164] amdgpu 0000:c1:00.0: amdgpu: ring mes_kiq_3.1.0 uses VM inv eng 13 on hub 0
[  967.707821] [drm] ring gfx_32796.1.1 was added
[  967.708570] [drm] ring compute_32796.2.2 was added
[  967.709283] [drm] ring sdma_32796.3.3 was added
[  967.709318] [drm] ring gfx_32796.1.1 ib test pass
[  967.709355] [drm] ring compute_32796.2.2 ib test pass
[  967.709466] [drm] ring sdma_32796.3.3 ib test pass
[  967.964341] OOM killer enabled.
[  967.964344] Restarting tasks ... done.
[  967.966758] random: crng reseeded on system resumption
[  967.969363] PM: suspend exit
[  971.275456] wlan0: authenticate with d4:24:dd:12:ed:76
[  971.310838] wlan0: send auth to d4:24:dd:12:ed:76 (try 1/3)
[  971.314736] wlan0: authenticated
[  971.314949] wlan0: associate with d4:24:dd:12:ed:76 (try 1/3)
[  971.326885] wlan0: aborting association with d4:24:dd:12:ed:76 by local choice (Reason: 3=DEAUTH_LEAVING)
[ 1186.843753] wlan0: authenticate with d4:24:dd:12:ed:76
[ 1186.877925] wlan0: send auth to d4:24:dd:12:ed:76 (try 1/3)
[ 1186.878690] wlan0: aborting authentication with d4:24:dd:12:ed:76 by local choice (Reason: 3=DEAUTH_LEAVING)
[ 1193.280046] wlan0: authenticate with d4:24:dd:12:ed:76
[ 1193.314825] wlan0: send auth to d4:24:dd:12:ed:76 (try 1/3)
[ 1193.318617] wlan0: authenticated
[ 1193.318892] wlan0: associate with d4:24:dd:12:ed:76 (try 1/3)
[ 1193.333966] wlan0: RX AssocResp from d4:24:dd:12:ed:76 (capab=0x1011 status=0 aid=16)
[ 1193.363339] wlan0: associated
[ 1193.434767] wlan0: Limiting TX power to 30 (30 - 0) dBm as advertised by d4:24:dd:12:ed:76
```

At ~601, I manually connected to the Wi-fi (since the Wi-Fi doesn't automatically connect after booting with iwd). At ~963, I suspended the system and then woke it, which caused the Wi-Fi to stop working. At ~1186, the WiFi spontaneously stopped working.
