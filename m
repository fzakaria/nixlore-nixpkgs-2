From: "konradmalik" <konradmalik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: iwlwifi regression?
Date: Tue, 22 Aug 2023 09:09:39 +0000
Message-ID: <250723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250723
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Seems like some commit after (very roughly since this is the last system config that works for me) 2023-08-06 broke iwlwifi firmware, at least for me. I've updated the system many times in recent days to try to fix this, last update was today.

The problem is that after applying the config and rebooting the system, my wifi interface won't show up at all.

This happens only for my old laptop: Dell M3800.

My wifi card is:
```
06:00.0 Network controller: Intel Corporation Wireless 8260 (rev 42)
```
What I tried:
- switching to latest kernel
- switching from zen to 'normal' kernel

I'm pretty sure (but not sure if it's related) that in builds from around 15 August or newer, I was not able to connect via Bluetooth as well (I use a Bluetooth mouse and keyboard). However, this was fixed after I updated the system today.

## ip link
Working:
```
1: lo: <LOOPBACK,UP,LOWER_UP> mtu 65536 qdisc noqueue state UNKNOWN mode DEFAULT group default qlen 1000
    link/loopback 00:00:00:00:00:00 brd 00:00:00:00:00:00
2: wlp6s0: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc noqueue state UP mode DORMANT group default qlen 1000
    link/ether 44:85:00:ee:21:f4 brd ff:ff:ff:ff:ff:ff
3: tailscale0: <POINTOPOINT,MULTICAST,NOARP,UP,LOWER_UP> mtu 1280 qdisc fq_codel state UNKNOWN mode DEFAULT group default qlen 500
    link/none
4: docker0: <NO-CARRIER,BROADCAST,MULTICAST,UP> mtu 1500 qdisc noqueue state DOWN mode DEFAULT group default
    link/ether 02:42:8a:de:9d:62 brd ff:ff:ff:ff:ff:ff
```
Newest:
```
1: lo: <LOOPBACK,UP,LOWER_UP> mtu 65536 qdisc noqueue state UNKNOWN mode DEFAULT group default qlen 1000
    link/loopback 00:00:00:00:00:00 brd 00:00:00:00:00:00
2: tailscale0: <POINTOPOINT,MULTICAST,NOARP,UP,LOWER_UP> mtu 1280 qdisc fq_codel state UNKNOWN mode DEFAULT group default qlen 500
    link/none
3: docker0: <NO-CARRIER,BROADCAST,MULTICAST,UP> mtu 1500 qdisc noqueue state DOWN mode DEFAULT group default
    link/ether 02:42:8a:de:9d:62 brd ff:ff:ff:ff:ff:ff
```
## Journal
Working:
```
sie 22 10:59:05 m3800 kernel: iwlwifi 0000:06:00.0: Registered PHC clock: iwlwifi-PTP, with index: 0
sie 22 10:59:04 m3800 kernel: iwlwifi 0000:06:00.0 wlp6s0: renamed from wlan0
sie 22 10:59:04 m3800 kernel: iwlwifi 0000:06:00.0: base HW address: 44:85:00:ee:21:f4, OTP minor version: 0x0
sie 22 10:59:04 m3800 kernel: iwlwifi 0000:06:00.0: Detected Intel(R) Dual Band Wireless AC 8260, REV=0x201
sie 22 10:59:04 m3800 kernel: iwlwifi 0000:06:00.0: loaded firmware version 36.ca7b901d.0 8000C-36.ucode op_mode iwlmvm
sie 22 10:59:04 m3800 kernel: iwlwifi 0000:06:00.0: PCI dev 24f3/1130, rev=0x201, rfid=0xd55555d5
sie 22 10:59:04 m3800 kernel: iwlwifi 0000:06:00.0: Detected crf-id 0xbadcafe, cnv-id 0x3000000 wfpm id 0x80000000
sie 22 10:59:04 m3800 kernel: iwlwifi 0000:06:00.0: enabling device (0000 -> 0002)
```
Newest:
```
sie 22 10:58:31 m3800 kernel: iwlwifi 0000:06:00.0: check git://git.kernel.org/pub/scm/linux/kernel/git/firmware/linux-firmware.git
sie 22 10:58:31 m3800 kernel: iwlwifi 0000:06:00.0: maximum version supported: iwlwifi-8000C-36
sie 22 10:58:31 m3800 kernel: iwlwifi 0000:06:00.0: minimum version required: iwlwifi-8000C-22
sie 22 10:58:31 m3800 kernel: iwlwifi 0000:06:00.0: no suitable firmware found!
sie 22 10:58:31 m3800 kernel: iwlwifi 0000:06:00.0: Direct firmware load for iwlwifi-8000C-22.ucode failed with error -2
sie 22 10:58:31 m3800 kernel: iwlwifi 0000:06:00.0: Direct firmware load for iwlwifi-8000C-23.ucode failed with error -2
sie 22 10:58:31 m3800 kernel: iwlwifi 0000:06:00.0: Direct firmware load for iwlwifi-8000C-24.ucode failed with error -2
sie 22 10:58:31 m3800 kernel: iwlwifi 0000:06:00.0: Direct firmware load for iwlwifi-8000C-25.ucode failed with error -2
sie 22 10:58:31 m3800 kernel: iwlwifi 0000:06:00.0: Direct firmware load for iwlwifi-8000C-26.ucode failed with error -2
sie 22 10:58:31 m3800 kernel: iwlwifi 0000:06:00.0: Direct firmware load for iwlwifi-8000C-27.ucode failed with error -2
sie 22 10:58:31 m3800 kernel: iwlwifi 0000:06:00.0: Direct firmware load for iwlwifi-8000C-28.ucode failed with error -2
sie 22 10:58:31 m3800 kernel: iwlwifi 0000:06:00.0: Direct firmware load for iwlwifi-8000C-29.ucode failed with error -2
sie 22 10:58:31 m3800 kernel: iwlwifi 0000:06:00.0: Direct firmware load for iwlwifi-8000C-30.ucode failed with error -2
sie 22 10:58:31 m3800 kernel: iwlwifi 0000:06:00.0: Direct firmware load for iwlwifi-8000C-31.ucode failed with error -2
sie 22 10:58:31 m3800 kernel: iwlwifi 0000:06:00.0: Direct firmware load for iwlwifi-8000C-32.ucode failed with error -2
sie 22 10:58:31 m3800 kernel: iwlwifi 0000:06:00.0: Direct firmware load for iwlwifi-8000C-33.ucode failed with error -2
sie 22 10:58:31 m3800 kernel: iwlwifi 0000:06:00.0: Direct firmware load for iwlwifi-8000C-34.ucode failed with error -2
sie 22 10:58:31 m3800 kernel: iwlwifi 0000:06:00.0: Direct firmware load for iwlwifi-8000C-35.ucode failed with error -2
sie 22 10:58:31 m3800 kernel: iwlwifi 0000:06:00.0: Direct firmware load for iwlwifi-8000C-36.ucode failed with error -2
sie 22 10:58:31 m3800 kernel: iwlwifi 0000:06:00.0: PCI dev 24f3/1130, rev=0x201, rfid=0xd55555d5
sie 22 10:58:31 m3800 kernel: iwlwifi 0000:06:00.0: Detected crf-id 0xbadcafe, cnv-id 0x3000000 wfpm id 0x80000000
sie 22 10:58:31 m3800 kernel: iwlwifi 0000:06:00.0: enabling device (0000 -> 0002)
```
## My config:
https://github.com/konradmalik/dotfiles/blob/main/hosts/m3800/hardware-configuration.nix

---
GitHub: https://github.com/NixOS/nixpkgs/issues/250723
