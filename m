From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hostapd: possible regression in the NixOS module
Date: Wed, 19 Jul 2023 16:30:54 +0000
Message-ID: <244376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244376
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Trying to migrate to the new hostapd module, but so far failing to start hostapd in the minimal configuration. I haven't looked into this properly, but I felt like reporting already before it gets overwhelming 🙃

### Steps To Reproduce
```
    services.hostapd.enable = true;
    services.hostapd.radios.${iface} = {
      wifi4.enable = false;
      wifi5.enable = false;
      settings.ieee80211n = true; # otherwise enabled by wifi4.enable
      networks.${iface} = {
        ssid = "SomeAP";
        authentication.saePasswords = [
          { password = "abcdefghjklmn"; }
        ];
      };
    };

```
Optionally, enable hostapd debug messages:
```
      minimalPkgs = inputs.nixpkgs.legacyPackages.${system};
      nixpkgsPatches = [
      ];
      nixpkgsPostPatch = ''
        substituteInPlace nixos/modules/services/networking/hostapd.nix \
          --replace \
          'ExecStart = "''${cfg.package}/bin/hostapd ''${concatStringsSep " " runtimeConfigFiles}"' \
          'ExecStart = "''${cfg.package}/bin/hostapd ''${concatStringsSep " " runtimeConfigFiles} -dd"'
      '';
      noPatches = nixpkgsPatches == [ ] && nixpkgsPostPatch == "";

      patchedNixpkgs = if noPatches then inputs.nixpkgs else
      (minimalPkgs.applyPatches {
        name = "nixpkgs-patched";
        src = inputs.nixpkgs;
        patches = nixpkgsPatches;
        postPatch = nixpkgsPostPatch;
      });

      nixosSystem = import "${patchedNixpkgs}/nixos/lib/eval-config.nix";
```
### Expected behavior

Hostapd up & running

### Observed behaviour

Cf. the log:
```
Jul 19 19:10:19 some-host systemd[1]: Starting IEEE 802.11 Host Access-Point Daemon...
Jul 19 19:10:19 some-host systemd[1]: Started IEEE 802.11 Host Access-Point Daemon.
Jul 19 19:10:19 some-host hostapd[133354]: random: getrandom() support available
Jul 19 19:10:19 some-host hostapd[133354]: Configuration file: /run/hostapd/wlp0s20f0u1u2.hostapd.conf
Jul 19 19:10:19 some-host hostapd[133354]: ctrl_interface_group=1 (from group name 'wheel')
Jul 19 19:10:19 some-host hostapd[133354]: nl80211: Supported cipher 00-0f-ac:1
Jul 19 19:10:19 some-host hostapd[133354]: nl80211: Supported cipher 00-0f-ac:5
Jul 19 19:10:19 some-host hostapd[133354]: nl80211: Supported cipher 00-0f-ac:2
Jul 19 19:10:19 some-host hostapd[133354]: nl80211: Supported cipher 00-0f-ac:4
Jul 19 19:10:19 some-host hostapd[133354]: nl80211: Supported cipher 00-0f-ac:6
Jul 19 19:10:19 some-host hostapd[133354]: nl80211: Supported vendor command: vendor_id=0x1a11 subcmd=4106
Jul 19 19:10:19 some-host hostapd[133354]: nl80211: Supported vendor command: vendor_id=0x1a11 subcmd=4107
Jul 19 19:10:19 some-host hostapd[133354]: nl80211: key_mgmt=0xd0f enc=0x10f auth=0x7 flags=0xa0058c0 rrm_flags=0x0 probe_resp_offloads=0x0 max_stations=0 max_remain_on_chan=5000 max_scan_ssids=9
Jul 19 19:10:19 some-host hostapd[133354]: nl80211: interface wlp0s20f0u1u2 in phy phy0
Jul 19 19:10:19 some-host hostapd[133354]: nl80211: Set mode ifindex 2 iftype 3 (AP)
Jul 19 19:10:19 some-host hostapd[133354]: nl80211: Setup AP(wlp0s20f0u1u2) - device_ap_sme=1 use_monitor=0
Jul 19 19:10:19 some-host hostapd[133354]: nl80211: Subscribe to mgmt frames with AP handle 0x2447d30 (device SME)
Jul 19 19:10:19 some-host hostapd[133354]: nl80211: Register frame type=0xd0 (WLAN_FC_STYPE_ACTION) nl_handle=0x2447d30 match=04 multicast=0
Jul 19 19:10:19 some-host hostapd[133354]: nl80211: Register frame type=0xd0 (WLAN_FC_STYPE_ACTION) nl_handle=0x2447d30 match=0501 multicast=0
Jul 19 19:10:19 some-host hostapd[133354]: nl80211: Register frame type=0xd0 (WLAN_FC_STYPE_ACTION) nl_handle=0x2447d30 match=0503 multicast=0
Jul 19 19:10:19 some-host hostapd[133354]: nl80211: Register frame type=0xd0 (WLAN_FC_STYPE_ACTION) nl_handle=0x2447d30 match=0504 multicast=0
Jul 19 19:10:19 some-host hostapd[133354]: nl80211: Register frame type=0xd0 (WLAN_FC_STYPE_ACTION) nl_handle=0x2447d30 match=06 multicast=0
Jul 19 19:10:19 some-host hostapd[133354]: nl80211: Register frame type=0xd0 (WLAN_FC_STYPE_ACTION) nl_handle=0x2447d30 match=08 multicast=0
Jul 19 19:10:19 some-host hostapd[133354]: nl80211: Register frame type=0xd0 (WLAN_FC_STYPE_ACTION) nl_handle=0x2447d30 match=09 multicast=0
Jul 19 19:10:19 some-host hostapd[133354]: nl80211: Register frame type=0xd0 (WLAN_FC_STYPE_ACTION) nl_handle=0x2447d30 match=0a multicast=0
Jul 19 19:10:19 some-host hostapd[133354]: nl80211: Register frame type=0xd0 (WLAN_FC_STYPE_ACTION) nl_handle=0x2447d30 match=11 multicast=0
Jul 19 19:10:19 some-host hostapd[133354]: nl80211: Register frame type=0xd0 (WLAN_FC_STYPE_ACTION) nl_handle=0x2447d30 match=12 multicast=0
Jul 19 19:10:19 some-host hostapd[133354]: nl80211: Register frame type=0xd0 (WLAN_FC_STYPE_ACTION) nl_handle=0x2447d30 match=7f multicast=0
Jul 19 19:10:19 some-host hostapd[133354]: nl80211: Register frame type=0xb0 (WLAN_FC_STYPE_AUTH) nl_handle=0x2447d30 match= multicast=0
Jul 19 19:10:19 some-host hostapd[133354]: nl80211: Enable Probe Request reporting nl_preq=0x2443580
Jul 19 19:10:19 some-host hostapd[133354]: nl80211: Register frame type=0x40 (WLAN_FC_STYPE_PROBE_REQ) nl_handle=0x2443580 match= multicast=0
Jul 19 19:10:19 some-host hostapd[133354]: rfkill: initial event: idx=0 type=1 op=0 soft=0 hard=0
Jul 19 19:10:19 some-host hostapd[133354]: nl80211: deinit ifname=wlp0s20f0u1u2 disabled_11b_rates=0
Jul 19 19:10:19 some-host hostapd[133354]: nl80211: Disable Probe Request reporting nl_preq=0x888888888accbd09
Jul 19 19:10:19 some-host hostapd[133354]: nl80211: Remove monitor interface: refcount=0
Jul 19 19:10:19 some-host hostapd[133354]: nl80211: Remove beacon (ifindex=2)
Jul 19 19:10:19 some-host hostapd[133354]: netlink: Operstate: ifindex=2 linkmode=0 (kernel-control), operstate=6 (IF_OPER_UP)
Jul 19 19:10:19 some-host hostapd[133354]: nl80211: Set mode ifindex 2 iftype 2 (STATION)
Jul 19 19:10:19 some-host hostapd[133354]: nl80211: Teardown AP(wlp0s20f0u1u2) - device_ap_sme=1 use_monitor=0
Jul 19 19:10:19 some-host hostapd[133354]: nl80211: Unsubscribe mgmt frames handle 0x888888888accf5b9 (AP teardown (dev SME))
Jul 19 19:10:19 some-host hostapd[133354]: nl80211 driver initialization failed.
Jul 19 19:10:19 some-host hostapd[133354]: hostapd_interface_deinit_free(0x243f7b0)
Jul 19 19:10:19 some-host hostapd[133354]: hostapd_interface_deinit_free: num_bss=1 conf->num_bss=1
Jul 19 19:10:19 some-host hostapd[133354]: hostapd_interface_deinit(0x243f7b0)
Jul 19 19:10:19 some-host hostapd[133354]: wlp0s20f0u1u2: interface state UNINITIALIZED->DISABLED
Jul 19 19:10:19 some-host hostapd[133354]: hostapd_bss_deinit: deinit bss wlp0s20f0u1u2
Jul 19 19:10:19 some-host hostapd[133354]: wlp0s20f0u1u2: AP-DISABLED
Jul 19 19:10:19 some-host hostapd[133354]: hostapd_cleanup(hapd=0x2440be0 (wlp0s20f0u1u2))
Jul 19 19:10:19 some-host hostapd[133354]: wlp0s20f0u1u2: CTRL-EVENT-TERMINATING
Jul 19 19:10:19 some-host hostapd[133354]: hostapd_free_hapd_data: Interface wlp0s20f0u1u2 wasn't started
Jul 19 19:10:19 some-host hostapd[133354]: hostapd_interface_deinit_free: driver=(nil) drv_priv=(nil) -> hapd_deinit
Jul 19 19:10:19 some-host hostapd[133354]: hostapd_interface_free(0x243f7b0)
Jul 19 19:10:19 some-host hostapd[133354]: hostapd_interface_free: free hapd 0x2440be0
Jul 19 19:10:19 some-host hostapd[133354]: hostapd_cleanup_iface(0x243f7b0)
Jul 19 19:10:19 some-host hostapd[133354]: hostapd_cleanup_iface_partial(0x243f7b0)
Jul 19 19:10:19 some-host hostapd[133354]: hostapd_cleanup_iface: free iface=0x243f7b0
Jul 19 19:10:19 some-host systemd[1]: hostapd.service: Main process exited, code=exited, status=1/FAILURE
Jul 19 19:10:19 some-host systemd[1]: hostapd.service: Failed with result 'exit-code'.
Jul 19 19:10:19 some-host systemd[1]: hostapd.service: Scheduled restart job, restart counter is at 5.
Jul 19 19:10:19 some-host systemd[1]: Stopped IEEE 802.11 Host Access-Point Daemon.
Jul 19 19:10:19 some-host systemd[1]: hostapd.service: Start request repeated too quickly.
Jul 19 19:10:19 some-host systemd[1]: hostapd.service: Failed with result 'exit-code'.
Jul 19 19:10:19 some-host systemd[1]: Failed to start IEEE 802.11 Host Access-Point Daemon.
```
Or without debug messages:
```
Jul 19 18:51:46 some-host systemd[1]: Starting IEEE 802.11 Host Access-Point Daemon...
Jul 19 18:51:46 some-host systemd[1]: Started IEEE 802.11 Host Access-Point Daemon.
Jul 19 18:51:46 some-host hostapd[58317]: nl80211: deinit ifname=wlp0s20f0u1u2 disabled_11b_rates=0
Jul 19 18:51:46 some-host hostapd[58317]: nl80211 driver initialization failed.
Jul 19 18:51:46 some-host hostapd[58317]: wlp0s20f0u1u2: interface state UNINITIALIZED->DISABLED
Jul 19 18:51:46 some-host hostapd[58317]: wlp0s20f0u1u2: AP-DISABLED
Jul 19 18:51:46 some-host hostapd[58317]: wlp0s20f0u1u2: CTRL-EVENT-TERMINATING
Jul 19 18:51:46 some-host hostapd[58317]: hostapd_free_hapd_data: Interface wlp0s20f0u1u2 wasn't started
Jul 19 18:51:46 some-host systemd[1]: hostapd.service: Main process exited, code=exited, status=1/FAILURE
Jul 19 18:51:46 some-host systemd[1]: hostapd.service: Failed with result 'exit-code'.
Jul 19 18:51:46 some-host systemd[1]: hostapd.service: Scheduled restart job, restart counter is at 1.
```
### Additional context

Output of `iw phy phy0 info`:
```
Wiphy phy0
	wiphy index: 0
	max # scan SSIDs: 9
	max scan IEs length: 2304 bytes
	max # sched scan SSIDs: 0
	max # match sets: 0
	Retry short limit: 7
	Retry long limit: 4
	Coverage class: 0 (up to 0m)
	Supported Ciphers:
		* WEP40 (00-0f-ac:1)
		* WEP104 (00-0f-ac:5)
		* TKIP (00-0f-ac:2)
		* CCMP-128 (00-0f-ac:4)
		* CMAC (00-0f-ac:6)
	Available Antennas: TX 0 RX 0
	Supported interface modes:
		 * IBSS
		 * managed
		 * AP
		 * monitor
		 * P2P-client
		 * P2P-GO
	Band 1:
		Capabilities: 0x1863
			RX LDPC
			HT20/HT40
			Static SM Power Save
			RX HT20 SGI
			RX HT40 SGI
			No RX STBC
			Max AMSDU length: 7935 bytes
			DSSS/CCK HT40
		Maximum RX AMPDU length 65535 bytes (exponent: 0x003)
		Minimum RX AMPDU time spacing: 16 usec (0x07)
		HT Max RX data rate: 450 Mbps
		HT TX/RX MCS rate indexes supported: 0-23
		Bitrates (non-HT):
			* 1.0 Mbps
			* 2.0 Mbps
			* 5.5 Mbps
			* 11.0 Mbps
			* 6.0 Mbps
			* 9.0 Mbps
			* 12.0 Mbps
			* 18.0 Mbps
			* 24.0 Mbps
			* 36.0 Mbps
			* 48.0 Mbps
			* 54.0 Mbps
		Frequencies:
			* 2412 MHz [1] (20.0 dBm)
			* 2417 MHz [2] (20.0 dBm)
			* 2422 MHz [3] (20.0 dBm)
			* 2427 MHz [4] (20.0 dBm)
			* 2432 MHz [5] (20.0 dBm)
			* 2437 MHz [6] (20.0 dBm)
			* 2442 MHz [7] (20.0 dBm)
			* 2447 MHz [8] (20.0 dBm)
			* 2452 MHz [9] (20.0 dBm)
			* 2457 MHz [10] (20.0 dBm)
			* 2462 MHz [11] (20.0 dBm)
			* 2467 MHz [12] (20.0 dBm) (no IR)
			* 2472 MHz [13] (20.0 dBm) (no IR)
			* 2484 MHz [14] (disabled)
	Band 2:
		Capabilities: 0x1863
			RX LDPC
			HT20/HT40
			Static SM Power Save
			RX HT20 SGI
			RX HT40 SGI
			No RX STBC
			Max AMSDU length: 7935 bytes
			DSSS/CCK HT40
		Maximum RX AMPDU length 65535 bytes (exponent: 0x003)
		Minimum RX AMPDU time spacing: 16 usec (0x07)
		HT Max RX data rate: 450 Mbps
		HT TX/RX MCS rate indexes supported: 0-23
		VHT Capabilities (0x03c051b2):
			Max MPDU length: 11454
			Supported Channel Width: neither 160 nor 80+80
			RX LDPC
			short GI (80 MHz)
			TX STBC
			SU Beamformee
			+HTC-VHT
		VHT RX MCS set:
			1 streams: MCS 0-9
			2 streams: MCS 0-9
			3 streams: MCS 0-9
			4 streams: not supported
			5 streams: not supported
			6 streams: not supported
			7 streams: not supported
			8 streams: not supported
		VHT RX highest supported: 1300 Mbps
		VHT TX MCS set:
			1 streams: MCS 0-9
			2 streams: MCS 0-9
			3 streams: MCS 0-9
			4 streams: not supported
			5 streams: not supported
			6 streams: not supported
			7 streams: not supported
			8 streams: not supported
		VHT TX highest supported: 1300 Mbps
		VHT extended NSS: not supported
		Bitrates (non-HT):
			* 6.0 Mbps
			* 9.0 Mbps
			* 12.0 Mbps
			* 18.0 Mbps
			* 24.0 Mbps
			* 36.0 Mbps
			* 48.0 Mbps
			* 54.0 Mbps
		Frequencies:
			* 5180 MHz [36] (30.0 dBm)
			* 5200 MHz [40] (30.0 dBm)
			* 5220 MHz [44] (30.0 dBm)
			* 5240 MHz [48] (30.0 dBm)
			* 5260 MHz [52] (30.0 dBm) (no IR, radar detection)
			* 5280 MHz [56] (30.0 dBm) (no IR, radar detection)
			* 5300 MHz [60] (30.0 dBm) (no IR, radar detection)
			* 5320 MHz [64] (30.0 dBm) (no IR, radar detection)
			* 5500 MHz [100] (30.0 dBm) (no IR, radar detection)
			* 5520 MHz [104] (30.0 dBm) (no IR, radar detection)
			* 5540 MHz [108] (30.0 dBm) (no IR, radar detection)
			* 5560 MHz [112] (30.0 dBm) (no IR, radar detection)
			* 5580 MHz [116] (30.0 dBm) (no IR, radar detection)
			* 5600 MHz [120] (30.0 dBm) (no IR, radar detection)
			* 5620 MHz [124] (30.0 dBm) (no IR, radar detection)
			* 5640 MHz [128] (30.0 dBm) (no IR, radar detection)
			* 5660 MHz [132] (30.0 dBm) (no IR, radar detection)
			* 5680 MHz [136] (30.0 dBm) (no IR, radar detection)
			* 5700 MHz [140] (30.0 dBm) (no IR, radar detection)
			* 5720 MHz [144] (disabled)
			* 5745 MHz [149] (disabled)
			* 5765 MHz [153] (disabled)
			* 5785 MHz [157] (disabled)
			* 5805 MHz [161] (disabled)
			* 5825 MHz [165] (disabled)
			* 5845 MHz [169] (disabled)
			* 5865 MHz [173] (disabled)
			* 5885 MHz [177] (disabled)
	Supported commands:
		 * new_interface
		 * set_interface
		 * new_key
		 * start_ap
		 * new_station
		 * set_bss
		 * join_ibss
		 * set_pmksa
		 * del_pmksa
		 * flush_pmksa
		 * remain_on_channel
		 * frame
		 * set_channel
		 * connect
		 * disconnect
	WoWLAN support:
		 * wake up on anything (device continues operating normally)
	software interface modes (can always be added):
		 * monitor
	interface combinations are not supported
	Device supports SAE with AUTHENTICATE command
	Device supports scan flush.
	max # scan plans: 1
	max scan plan interval: -1
	max scan plan iterations: 0
	Supported TX frame types:
		 * IBSS: 0x00 0x10 0x20 0x30 0x40 0x50 0x60 0x70 0x80 0x90 0xa0 0xb0 0xc0 0xd0 0xe0 0xf0
		 * managed: 0x00 0x10 0x20 0x30 0x40 0x50 0x60 0x70 0x80 0x90 0xa0 0xb0 0xc0 0xd0 0xe0 0xf0
		 * AP: 0x00 0x10 0x20 0x30 0x40 0x50 0x60 0x70 0x80 0x90 0xa0 0xb0 0xc0 0xd0 0xe0 0xf0
		 * AP/VLAN: 0x00 0x10 0x20 0x30 0x40 0x50 0x60 0x70 0x80 0x90 0xa0 0xb0 0xc0 0xd0 0xe0 0xf0
		 * P2P-client: 0x00 0x10 0x20 0x30 0x40 0x50 0x60 0x70 0x80 0x90 0xa0 0xb0 0xc0 0xd0 0xe0 0xf0
		 * P2P-GO: 0x00 0x10 0x20 0x30 0x40 0x50 0x60 0x70 0x80 0x90 0xa0 0xb0 0xc0 0xd0 0xe0 0xf0
	Supported RX frame types:
		 * IBSS: 0xd0
		 * managed: 0x40 0xb0 0xd0
		 * AP: 0x00 0x20 0x40 0xa0 0xb0 0xc0 0xd0
		 * AP/VLAN: 0x00 0x20 0x40 0xa0 0xb0 0xc0 0xd0
		 * P2P-client: 0x40 0xd0
		 * P2P-GO: 0x00 0x20 0x40 0xa0 0xb0 0xc0 0xd0
	Supported extended features:

```
The device is `Bus ... Device ...: ID ... TP-Link Archer T9UH v1 [Realtek RTL8814AU]`

### Notify maintainers

https://github.com/NixOS/nixpkgs/pull/222536

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.38, NixOS, 23.11 (Tapir), 23.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.16.1`
 - nixpkgs: `/etc/nixpkgs/channels/nixpkgs`
❯ nix flake metadata
├───nixpkgs: github:NixOS/nixpkgs/f2406198ea0e4e37d4380d0e20336c575b8f8ef9
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/244376
