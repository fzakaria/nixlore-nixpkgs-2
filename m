From: "tenaf0" <tenaf0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: DHCPD service times out multiple times during boot, postponing it by more than a minute
Date: Mon, 18 Jan 2021 22:21:06 +0000
Message-ID: <109839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109839
X-GitHub-Login: tenaf0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
On the latest upgrade, I experienced the dhcpd service timing out multiple times, postponing the appearance of the graphics target service by more than a minute. It did eventually come up with working networking.
The problem doesn't arise with the default `networking.networkmanager.wifi.backend` setting, only with iwd.

With git bisect I managed to pinpoint the commit causing the regression: 713b60460fb502651ec1b9f6c92d34ad448346a7.
Could  you @xaverdh perhaps look into it a bit?

**To Reproduce**
Steps to reproduce the behavior:
1. Having the following in my configuration.nix file:
```
  networking.networkmanager.enable = true; 
  networking.networkmanager.wifi.backend = "iwd";

  networking.useDHCP = false;
  networking.interfaces.enp0s31f6.useDHCP = false;
  networking.interfaces.wlp3s0.useDHCP = true;
```
2. Changing to a commit after 713b60460fb502651ec1b9f6c92d34ad448346a7
3. Having the following network interfaces:
```
1: lo: <LOOPBACK,UP,LOWER_UP> mtu 65536 qdisc noqueue state UNKNOWN mode DEFAULT group default qlen 1000
    link/loopback 00:00:00:00:00:00 brd 00:00:00:00:00:00
2: enp0s31f6: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc fq_codel state UP mode DEFAULT group default qlen 1000
    link/ether e8:6a:64:dc:c8:38 brd ff:ff:ff:ff:ff:ff
4: wlan0: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc noqueue state UP mode DORMANT group default qlen 1000
    link/ether 98:2c:bc:4c:d3:35 brd ff:ff:ff:ff:ff:ff
    altname wlp3s0

```
**Journal log**
```
Jan 18 18:53:46 nixos iwd[1159]: Wiphy: 0, Name: phy0
Jan 18 18:53:46 nixos iwd[1159]:         Permanent Address: 98:2c:bc:4c:d3:35
Jan 18 18:53:46 nixos iwd[1159]:         Bands: 2.4 GHz 5 GHz
Jan 18 18:53:46 nixos iwd[1159]:         Ciphers: CCMP TKIP BIP
Jan 18 18:53:46 nixos iwd[1159]:         Supported iftypes: ad-hoc station ap p2p-client p2p-go p2p-device
Jan 18 18:53:46 nixos kernel: ------------[ cut here ]------------
Jan 18 18:53:46 nixos kernel: WARNING: CPU: 2 PID: 1159 at net/wireless/nl80211.c:7575 nl80211_get_reg_do+0x1f6/0x230 [cfg80211]
Jan 18 18:53:46 nixos kernel: Modules linked in: bnep ccm algif_aead cbc des_generic libdes ecb algif_skcipher hmac cmac sha512_ssse3 sha512_generic md4 algif_hash af_alg 8021q snd_hda_codec_hdmi snd_hda_codec_realtek snd_hda_codec_gener>
Jan 18 18:53:46 nixos kernel:  x86_pkg_temp_thermal intel_powerclamp nls_cp437 libarc4 snd_compress coretemp ac97_bus crc32_pclmul ghash_clmulni_intel ip6table_filter snd_pcm_dmaengine vfat aesni_intel drm fat iwlwifi deflate snd_hda_int>
...
Jan 18 18:53:46 nixos kernel: ---[ end trace a52ce925392eb8c5 ]---
Jan 18 18:53:46 nixos systemd[1]: Finished Address configuration of enp0s31f6.
Jan 18 18:54:16 nixos dhcpcd[1155]: timed out
Jan 18 18:54:16 nixos dhcpcd[1155]: timed out
Jan 18 18:54:16 nixos dhcpcd[1155]: forked to background, child pid 1538
Jan 18 18:54:16 nixos dhcpcd[1538]: main: eloop_start: Invalid argument
Jan 18 18:54:16 nixos systemd[1]: dhcpcd.service: Can't open PID file /run/dhcpcd.pid (yet?) after start: Operation not permitted
Jan 18 18:54:16 nixos dhcpcd[1538]: dhcpcd exited
Jan 18 18:54:16 nixos systemd[1]: dhcpcd.service: Failed with result 'protocol'.
Jan 18 18:54:16 nixos systemd[1]: Failed to start DHCP Client.
Jan 18 18:54:16 nixos systemd[1]: Starting Network Manager Script Dispatcher Service...
Jan 18 18:54:16 nixos systemd[1]: Started Network Manager Script Dispatcher Service.
Jan 18 18:54:17 nixos systemd[1]: dhcpcd.service: Scheduled restart job, restart counter is at 1.
Jan 18 18:54:17 nixos systemd[1]: Stopped DHCP Client.
Jan 18 18:54:17 nixos systemd[1]: Starting DHCP Client...
Jan 18 18:54:17 nixos systemd[1]: systemd-hostnamed.service: Succeeded.
Jan 18 18:54:17 nixos dhcpcd[1542]: dev: loaded udev
Jan 18 18:54:17 nixos dhcpcd[1542]: no valid interfaces found
Jan 18 18:54:17 nixos dhcpcd[1542]: no valid interfaces found
Jan 18 18:54:27 nixos systemd[1]: NetworkManager-dispatcher.service: Succeeded.
Jan 18 18:54:47 nixos dhcpcd[1542]: timed out
Jan 18 18:54:47 nixos dhcpcd[1542]: timed out
Jan 18 18:54:47 nixos dhcpcd[1542]: forked to background, child pid 1545
Jan 18 18:54:47 nixos systemd[1]: Started DHCP Client.
Jan 18 18:55:14 nixos systemd[1]: sys-subsystem-net-devices-wlp3s0.device: Job sys-subsystem-net-devices-wlp3s0.device/start timed out.
Jan 18 18:55:14 nixos systemd[1]: Timed out waiting for device /sys/subsystem/net/devices/wlp3s0.
Jan 18 18:55:14 nixos systemd[1]: Dependency failed for Address configuration of wlp3s0.
```
**Expected behavior**
It should not hold up boot

**Metadata**

- system: `"x86_64-linux"`
 - host os: `Linux 5.10.5, NixOS, 21.03pre262347.257cbbcd3ab (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(user): `"home-manager, nixpkgs-21.03pre264143.7d71001b796"`
 - channels(root): `"nixos-21.03pre263901.68398d2dd50"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/109839
