From: "yshym" <yshym@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS on Raspberry Pi 4 Model B | bluetoothctl issue: No default controller available
Date: Wed, 19 May 2021 20:38:37 +0000
Message-ID: <123725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123725
X-GitHub-Login: yshym
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

"No default controller available" issue while trying to use `bluetoothctl` tool. I've recently installed NixOS on a Raspberry Pi 4 Model B using [this very cool tutorial](https://nix.dev/tutorials/installing-nixos-on-a-raspberry-pi) and everything seems to be fine for now except for this bluetooth functionality. I've read that https://github.com/RPi-Distro/pi-bluetooth is used in most similar cases, but, as far as I understand, `btattach` systemd service (https://nixos.wiki/wiki/NixOS_on_ARM/Raspberry_Pi_3#Bluetooth) is already doing the same (if it is suitable for both rpi 3 and 4)

rpi-related imports:
``` nix
imports = [
  "${fetchTarball "https://github.com/NixOS/nixos-hardware/archive/936e4649098d6a5e0762058cb7687be1b2d90550.tar.gz" }/raspberry-pi/4"
];
```

systemd services:
``` nix
systemd.services = {
  btattach = {
    before = [ "bluetooth.service" ];
    after = [ "dev-ttyAMA0.device" ];
    wantedBy = [ "multi-user.target" ];
    serviceConfig = {
      ExecStart = "${pkgs.bluez}/bin/btattach -B /dev/ttyAMA0 -P bcm -S 3000000";
    };
  };
};
```

hardware:
``` nix
hardware = {
  # Enable GPU acceleration
  raspberry-pi."4".fkms-3d.enable = true;
  enableRedistributableFirmware = true;
  pulseaudio = {
    enable = true;
    support32Bit = true;
    extraModules = [ pkgs.pulseaudio-modules-bt ];
    package = pkgs.pulseaudioFull;
    extraConfig = ''
      load-module module-switch-on-connect
    '';
  };
  bluetooth.enable = true;
};
```

``` shell
rfkill list all
0: hci0: Bluetooth
	Soft blocked: no
	Hard blocked: no
1: phy0: Wireless LAN
	Soft blocked: no
	Hard blocked: no
```

### Steps to reproduce

```
bluetoothctl
Agent registered
[bluetooth]# power on
No default controller available
```

## Technical details

 - system: `"aarch64-linux"`
 - host os: `Linux 5.10.17, NixOS, 21.05pre-git (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.11`
 - channels(yevhenshymotiuk): `""`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/123725
