From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Raspberrypi 400: eth0: failed to connect to PHY
Date: Tue, 26 Jul 2022 20:37:11 +0000
Message-ID: <183019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183019
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

After booting the network device cannot be used. The device driver bcmgenet is not properly initialized.

### Steps To Reproduce
Steps to reproduce the behavior:
1. download an SD card image, e.g. `nixos-sd-image-22.05.1744.07a2e6a4e31-aarch64-linux.img.zst`
2. write to a SD card
3. boot using the SD card

### Expected behavior

Usable eth0 interface.

### Screenshots

![image](https://user-images.githubusercontent.com/3471749/181103584-e50c05b5-6c53-44f3-be1a-616482907951.png)

### Additional context

I tried images for NixOS 22.05 as well as the latest from trunk:

* `nixos-sd-image-22.05.1744.07a2e6a4e31-aarch64-linux.img.zst`
* `nixos-sd-image-22.11pre393585.42ca9bef09e-aarch64-linux.img.zst`

dmesg output:
```
[Tue Jul 26 21:00:54 2022] Linux version 5.15.32 (nixbld@localhost) (gcc (GCC) 9.3.0, GNU ld (GNU Binutils) 2.38) #1-NixOS SMP Tue Jan 1 00:00:00 UTC 1980
[Tue Jul 26 21:00:54 2022] Machine model: Raspberry Pi 400 Rev 1.1
[Tue Jul 26 21:00:55 2022] bcmgenet fd580000.ethernet: GENET 5.0 EPHY: 0x0000
[Tue Jul 26 21:00:55 2022] mdio_bus unimac-mdio--19: MDIO device at address 1 is missing.
[Tue Jul 26 21:00:55 2022] unimac-mdio unimac-mdio.-19: Broadcom UniMAC MDIO bus
```
Using the official Raspberry Pi OS, this works seamlessly.

I also tried to use different firmware (copied from the working Raspberry Pi OS), and updated the eeprom to no avail.

Next, I tried to use different dtbs but made a mistake while doing so... This lead to an error that the `bcm2711-rpi-400.dtb` file could not be found by the boot loader. BUT that actually works! :tada:

![image](https://user-images.githubusercontent.com/3471749/181104407-4e9ac1df-67fc-49fe-9196-01d32391cdf9.png)

dmesg output from the successful boot:
```
[Tue Jul 26 21:04:05 2022] unimac-mdio unimac-mdio.-19: Broadcom UniMAC MDIO bus
[Tue Jul 26 21:04:05 2022] bcmgenet fd580000.ethernet: GENET 5.0 EPHY: 0x0000
[Tue Jul 26 21:04:05 2022] unimac-mdio unimac-mdio.-19: Broadcom UniMAC MDIO bus
[Tue Jul 26 21:04:10 2022] bcmgenet fd580000.ethernet: configuring instance for external RGMII (RX delay)
[Tue Jul 26 21:04:10 2022] bcmgenet fd580000.ethernet eth0: Link is Down
[Tue Jul 26 21:04:14 2022] bcmgenet fd580000.ethernet eth0: Link is Up - 1Gbps/Full - flow control off
```
### Notify maintainers

@bartsch @dezgeg @samueldr @lopsided98 (might be an u-boot issue?)

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 5.15.32, NixOS, 22.05 (Quokka), 22.05.20220627.62de360`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `""`
 - nixpkgs: `/etc/nixpkgs`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/183019
