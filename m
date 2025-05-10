From: "nothingnesses" <nothingnesses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: iwd needs restart after suspending
Date: Sat, 10 May 2025 13:14:24 +0000
Message-ID: <186274.c2868842790@nixpkgs.nixlore.dev>
In-Reply-To: <186274@nixpkgs.nixlore.dev>
References: <186274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186274#issuecomment-2868842790
X-GitHub-Login: nothingnesses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> do you have the exact same symptoms as nomeata (with the interface file vanishing)? Otherwise could you post the output of `journalctl -u iwd`? The network specific part of your nixos config would also be of interest.

@xaverdh The device just disconnects, but doesn't disappear.

### `iwctl` output before suspend
```
$ iwctl station list
                            Devices in Station Mode
--------------------------------------------------------------------------------
  Name                  State            Scanning
--------------------------------------------------------------------------------
  wlan0                 connected
```
### `iwctl` output after suspend
```
iwctl station list
                            Devices in Station Mode
--------------------------------------------------------------------------------
  Name                  State            Scanning
--------------------------------------------------------------------------------
  wlan0                 disconnected
```
### `journalctl` output
```
$ journalctl --no-pager -u iwd | grep "May 10"
May 10 13:50:00 framework-16 systemd[1]: Starting Wireless service...
May 10 13:50:00 framework-16 iwd[1314]: Wireless daemon version 3.0
May 10 13:50:00 framework-16 iwd[1314]: Loaded configuration from /etc/iwd/main.conf
May 10 13:50:00 framework-16 systemd[1]: Started Wireless service.
May 10 13:50:00 framework-16 iwd[1314]: station: Network configuration is disabled.
May 10 13:50:00 framework-16 iwd[1314]: [General].UseDefaultInterface is deprecated, please use [DriverQuirks].DefaultInterface instead
May 10 13:50:00 framework-16 iwd[1314]: Wiphy: 0, Name: phy0
May 10 13:50:00 framework-16 iwd[1314]:         Permanent Address: fc:b0:de:17:f9:05
May 10 13:50:00 framework-16 iwd[1314]:         2.4GHz Band:
May 10 13:50:00 framework-16 iwd[1314]:                 Bitrates (non-HT):
May 10 13:50:00 framework-16 iwd[1314]:                          1.0 Mbps
May 10 13:50:00 framework-16 iwd[1314]:                          2.0 Mbps
May 10 13:50:00 framework-16 iwd[1314]:                          5.5 Mbps
May 10 13:50:00 framework-16 iwd[1314]:                         11.0 Mbps
May 10 13:50:00 framework-16 iwd[1314]:                          6.0 Mbps
May 10 13:50:00 framework-16 iwd[1314]:                          9.0 Mbps
May 10 13:50:00 framework-16 iwd[1314]:                         12.0 Mbps
May 10 13:50:00 framework-16 iwd[1314]:                         18.0 Mbps
May 10 13:50:00 framework-16 iwd[1314]:                         24.0 Mbps
May 10 13:50:00 framework-16 iwd[1314]:                         36.0 Mbps
May 10 13:50:00 framework-16 iwd[1314]:                         48.0 Mbps
May 10 13:50:00 framework-16 iwd[1314]:                         54.0 Mbps
May 10 13:50:00 framework-16 iwd[1314]:                 HT Capabilities:
May 10 13:50:00 framework-16 iwd[1314]:                         HT40
May 10 13:50:00 framework-16 iwd[1314]:                         Short GI for 20Mhz
May 10 13:50:00 framework-16 iwd[1314]:                         Short GI for 40Mhz
May 10 13:50:00 framework-16 iwd[1314]:                 HT RX MCS indexes:
May 10 13:50:00 framework-16 iwd[1314]:                         0-15
May 10 13:50:00 framework-16 iwd[1314]:                 HE Capabilities
May 10 13:50:00 framework-16 iwd[1314]:                         Interface Types: ap
May 10 13:50:00 framework-16 iwd[1314]:                         Max HE RX <= 80MHz MCS: 0-11 for NSS: 2
May 10 13:50:00 framework-16 iwd[1314]:                         Max HE TX <= 80MHz MCS: 0-11 for NSS: 2
May 10 13:50:00 framework-16 iwd[1314]:                         Interface Types: station
May 10 13:50:00 framework-16 iwd[1314]:                         Max HE RX <= 80MHz MCS: 0-11 for NSS: 2
May 10 13:50:00 framework-16 iwd[1314]:                         Max HE TX <= 80MHz MCS: 0-11 for NSS: 2
May 10 13:50:00 framework-16 iwd[1314]:         5GHz Band:
May 10 13:50:00 framework-16 iwd[1314]:                 Bitrates (non-HT):
May 10 13:50:00 framework-16 iwd[1314]:                          6.0 Mbps
May 10 13:50:00 framework-16 iwd[1314]:                          9.0 Mbps
May 10 13:50:00 framework-16 iwd[1314]:                         12.0 Mbps
May 10 13:50:00 framework-16 iwd[1314]:                         18.0 Mbps
May 10 13:50:00 framework-16 iwd[1314]:                         24.0 Mbps
May 10 13:50:00 framework-16 iwd[1314]:                         36.0 Mbps
May 10 13:50:00 framework-16 iwd[1314]:                         48.0 Mbps
May 10 13:50:00 framework-16 iwd[1314]:                         54.0 Mbps
May 10 13:50:00 framework-16 iwd[1314]:                 HT Capabilities:
May 10 13:50:00 framework-16 iwd[1314]:                         HT40
May 10 13:50:00 framework-16 iwd[1314]:                         Short GI for 20Mhz
May 10 13:50:00 framework-16 iwd[1314]:                         Short GI for 40Mhz
May 10 13:50:00 framework-16 iwd[1314]:                 HT RX MCS indexes:
May 10 13:50:00 framework-16 iwd[1314]:                         0-15
May 10 13:50:00 framework-16 iwd[1314]:                 VHT Capabilities:
May 10 13:50:00 framework-16 iwd[1314]:                         160 Mhz operation
May 10 13:50:00 framework-16 iwd[1314]:                         Short GI for 80Mhz
May 10 13:50:00 framework-16 iwd[1314]:                         Short GI for 160 and 80 + 80 Mhz
May 10 13:50:00 framework-16 iwd[1314]:                         Max RX MCS: 0-9 for NSS: 2
May 10 13:50:00 framework-16 iwd[1314]:                         Max TX MCS: 0-9 for NSS: 2
May 10 13:50:00 framework-16 iwd[1314]:                 HE Capabilities
May 10 13:50:00 framework-16 iwd[1314]:                         Interface Types: ap
May 10 13:50:00 framework-16 iwd[1314]:                         Max HE RX <= 80MHz MCS: 0-11 for NSS: 2
May 10 13:50:00 framework-16 iwd[1314]:                         Max HE TX <= 80MHz MCS: 0-11 for NSS: 2
May 10 13:50:00 framework-16 iwd[1314]:                         Interface Types: station
May 10 13:50:00 framework-16 iwd[1314]:                         Max HE RX <= 80MHz MCS: 0-11 for NSS: 2
May 10 13:50:00 framework-16 iwd[1314]:                         Max HE TX <= 80MHz MCS: 0-11 for NSS: 2
May 10 13:50:00 framework-16 iwd[1314]:                         Max HE RX <= 160MHz MCS: 0-11 for NSS: 2
May 10 13:50:00 framework-16 iwd[1314]:                         Max HE TX <= 160MHz MCS: 0-11 for NSS: 2
May 10 13:50:00 framework-16 iwd[1314]:         6GHz Band:
May 10 13:50:00 framework-16 iwd[1314]:                 Bitrates (non-HT):
May 10 13:50:00 framework-16 iwd[1314]:                          6.0 Mbps
May 10 13:50:00 framework-16 iwd[1314]:                          9.0 Mbps
May 10 13:50:00 framework-16 iwd[1314]:                         12.0 Mbps
May 10 13:50:00 framework-16 iwd[1314]:                         18.0 Mbps
May 10 13:50:00 framework-16 iwd[1314]:                         24.0 Mbps
May 10 13:50:00 framework-16 iwd[1314]:                         36.0 Mbps
May 10 13:50:00 framework-16 iwd[1314]:                         48.0 Mbps
May 10 13:50:00 framework-16 iwd[1314]:                         54.0 Mbps
May 10 13:50:00 framework-16 iwd[1314]:                 HE Capabilities
May 10 13:50:00 framework-16 iwd[1314]:                         Interface Types: ap
May 10 13:50:00 framework-16 iwd[1314]:                         Max HE RX <= 80MHz MCS: 0-11 for NSS: 2
May 10 13:50:00 framework-16 iwd[1314]:                         Max HE TX <= 80MHz MCS: 0-11 for NSS: 2
May 10 13:50:00 framework-16 iwd[1314]:                         Interface Types: station
May 10 13:50:00 framework-16 iwd[1314]:                         Max HE RX <= 80MHz MCS: 0-11 for NSS: 2
May 10 13:50:00 framework-16 iwd[1314]:                         Max HE TX <= 80MHz MCS: 0-11 for NSS: 2
May 10 13:50:00 framework-16 iwd[1314]:                         Max HE RX <= 160MHz MCS: 0-11 for NSS: 2
May 10 13:50:00 framework-16 iwd[1314]:                         Max HE TX <= 160MHz MCS: 0-11 for NSS: 2
May 10 13:50:00 framework-16 iwd[1314]:         Ciphers: BIP-CMAC-256 BIP-GMAC-256 BIP-GMAC-128 CCMP-256
May 10 13:50:00 framework-16 iwd[1314]:                  GCMP-256 GCMP-128 BIP-CMAC-128 CCMP-128
May 10 13:50:00 framework-16 iwd[1314]:                  TKIP
May 10 13:50:00 framework-16 iwd[1314]:         Supported iftypes: station ap p2p-client p2p-go p2p-device
May 10 13:50:00 framework-16 iwd[1314]: Wiphy phy0 will only use the default interface
May 10 13:50:00 framework-16 iwd[1314]: udev interface=wlan0 ifindex=3
May 10 13:50:00 framework-16 iwd[1314]: event: state, old: disconnected, new: autoconnect_quick
May 10 13:50:00 framework-16 iwd[1314]: udev interface=virbr0 ifindex=4
May 10 13:50:01 framework-16 iwd[1314]: event: connect-info, ssid: Zen Internet - FRITZ!Box HF, bss: d4:24:dd:12:ed:76, signal: -72, load: 1/255
May 10 13:50:01 framework-16 iwd[1314]: event: state, old: autoconnect_quick, new: connecting (auto)
May 10 13:50:01 framework-16 iwd[1314]: event: state, old: connecting (auto), new: disconnecting
May 10 13:50:02 framework-16 iwd[1314]: event: state, old: disconnecting, new: disconnected
May 10 13:50:23 framework-16 iwd[1314]: event: connect-info, ssid: Zen Internet - FRITZ!Box HF, bss: d4:24:dd:12:ed:76, signal: -72, load: 1/255
May 10 13:50:23 framework-16 iwd[1314]: event: state, old: disconnected, new: connecting
May 10 13:50:23 framework-16 iwd[1314]: event: connect-failed, status: 1
May 10 13:50:23 framework-16 iwd[1314]: event: connect-info, ssid: Zen Internet - FRITZ!Box HF, bss: d4:24:dd:12:ed:75, signal: -69, load: 29/255
May 10 13:50:24 framework-16 iwd[1314]: Connected BSS not in scan results
May 10 13:50:24 framework-16 iwd[1314]: event: connect-failed, status: 1
May 10 13:50:24 framework-16 iwd[1314]: event: state, old: connecting, new: disconnected
May 10 13:50:24 framework-16 iwd[1314]: event: state, old: disconnected, new: autoconnect_quick
May 10 13:50:24 framework-16 iwd[1314]: event: state, old: autoconnect_quick, new: autoconnect_full
May 10 13:50:29 framework-16 iwd[1314]: event: state, old: disconnected, new: autoconnect_quick
May 10 13:50:29 framework-16 iwd[1314]: Could not register frame watch type 00d0: -114
May 10 13:50:29 framework-16 iwd[1314]: event: state, old: autoconnect_quick, new: autoconnect_full
May 10 13:50:30 framework-16 iwd[1314]: event: connect-info, ssid: Zen Internet - FRITZ!Box HF, bss: d4:24:dd:12:ed:76, signal: -73, load: 1/255
May 10 13:50:30 framework-16 iwd[1314]: event: state, old: autoconnect_full, new: connecting
May 10 13:50:31 framework-16 iwd[1314]: event: state, old: connecting, new: connected
May 10 13:52:22 framework-16 iwd[1314]: event: state, old: connected, new: disconnecting
May 10 13:52:22 framework-16 iwd[1314]: event: state, old: disconnecting, new: disconnected
May 10 13:52:26 framework-16 iwd[1314]: event: state, old: disconnected, new: autoconnect_quick
May 10 13:52:26 framework-16 iwd[1314]: Could not register frame watch type 00d0: -114
May 10 13:52:27 framework-16 iwd[1314]: event: state, old: autoconnect_quick, new: autoconnect_full
May 10 13:52:29 framework-16 iwd[1314]: event: connect-info, ssid: Zen Internet - FRITZ!Box HF, bss: d4:24:dd:12:ed:76, signal: -73, load: 1/255
May 10 13:52:29 framework-16 iwd[1314]: event: state, old: autoconnect_full, new: connecting (auto)
May 10 13:52:29 framework-16 iwd[1314]: event: state, old: connecting (auto), new: disconnecting
May 10 13:52:30 framework-16 iwd[1314]: event: state, old: disconnecting, new: disconnected
```
### Network configuration in /etc/nixos/configuration.nix
```nix
  networking.networkmanager.wifi.backend = "iwd";
  networking.wireless.iwd.enable = true;

  networking = {
    firewall = {
      enable = false;
    };
    hostName = "framework-16";
    nftables = {
      enable = true;
    };

    networkmanager = {
      enable = true;
    };
  };
```
### Drivers
```
$ sudo nix run nixpkgs#busybox lspci -- -k
00:03.1 Class 0604: 1022:14ef pcieport
c3:00.0 Class 1300: 1022:14ec
c1:00.6 Class 0403: 1022:15e3 snd_hda_intel
00:08.0 Class 0600: 1022:14ea
00:18.3 Class 0600: 1022:14f3 k10temp
c1:00.4 Class 0c03: 1022:15ba xhci_hcd
00:18.1 Class 0600: 1022:14f1
02:00.0 Class 0108: 1d79:2264 nvme
00:01.0 Class 0600: 1022:14ea
c2:00.0 Class 1300: 1022:14ec
c1:00.2 Class 1080: 1022:15c7 ccp
00:04.0 Class 0600: 1022:14ea
00:14.3 Class 0601: 1022:790e
c3:00.5 Class 0c03: 1022:1668 thunderbolt
01:00.0 Class 0280: 14c3:0616 mt7921e
c1:00.0 Class 0300: 1002:15bf amdgpu
c3:00.3 Class 0c03: 1022:15c0 xhci_hcd
00:00.2 Class 0806: 1022:14e9
00:08.3 Class 0604: 1022:14eb pcieport
00:18.6 Class 0600: 1022:14f6
00:00.0 Class 0600: 1022:14e8
00:08.1 Class 0604: 1022:14eb pcieport
00:18.4 Class 0600: 1022:14f4
00:03.0 Class 0600: 1022:14ea
c1:00.5 Class 0480: 1022:15e2 snd_pci_ps
00:18.2 Class 0600: 1022:14f2
c2:00.1 Class 1180: 1022:1502 amdxdna
00:02.4 Class 0604: 1022:14ee pcieport
c1:00.3 Class 0c03: 1022:15b9 xhci_hcd
00:18.0 Class 0600: 1022:14f0
00:04.1 Class 0604: 1022:14ef pcieport
c3:00.6 Class 0c03: 1022:1669 thunderbolt
00:02.2 Class 0604: 1022:14ee pcieport
c1:00.1 Class 0403: 1002:1640 snd_hda_intel
c3:00.4 Class 0c03: 1022:15c1 xhci_hcd
00:02.0 Class 0600: 1022:14ea
00:18.7 Class 0600: 1022:14f7
00:14.0 Class 0c05: 1022:790b piix4_smbus
00:08.2 Class 0604: 1022:14eb pcieport
00:18.5 Class 0600: 1022:14f5
```
