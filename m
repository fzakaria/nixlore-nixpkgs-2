From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bluetooth headset not working: Sap driver initialization failed.
Date: Sun, 08 Nov 2020 20:16:12 +0000
Message-ID: <103161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103161
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I'm expriencing regression in bluetooth support for pulseaudio (and bluetooth in general).

From log (`journalctl -eu bluetoot`):

```
Nov 08 20:59:11 nixos-mainframe systemd[1]: Starting Bluetooth service...
Nov 08 20:59:11 nixos-mainframe bluetoothd[1157]: Bluetooth daemon 5.54
Nov 08 20:59:11 nixos-mainframe bluetoothd[1157]: Starting SDP server
Nov 08 20:59:11 nixos-mainframe systemd[1]: Started Bluetooth service.
Nov 08 20:59:11 nixos-mainframe bluetoothd[1157]: Bluetooth management interface 1.14 initialized
Nov 08 20:59:11 nixos-mainframe bluetoothd[1157]: Sap driver initialization failed.
Nov 08 20:59:11 nixos-mainframe bluetoothd[1157]: sap-server: Operation not permitted (1)
Nov 08 20:59:19 nixos-mainframe bluetoothd[1157]: Endpoint registered: sender=:1.56 path=/MediaEndpoint/A2DPSource/VENDOR/LDAC
Nov 08 20:59:19 nixos-mainframe bluetoothd[1157]: Endpoint registered: sender=:1.56 path=/MediaEndpoint/A2DPSource/VENDOR/APTXHD
Nov 08 20:59:19 nixos-mainframe bluetoothd[1157]: Endpoint registered: sender=:1.56 path=/MediaEndpoint/A2DPSource/VENDOR/APTX
Nov 08 20:59:19 nixos-mainframe bluetoothd[1157]: Endpoint registered: sender=:1.56 path=/MediaEndpoint/A2DPSource/AAC
Nov 08 20:59:19 nixos-mainframe bluetoothd[1157]: Endpoint registered: sender=:1.56 path=/MediaEndpoint/A2DPSource/SBC
Nov 08 20:59:19 nixos-mainframe bluetoothd[1157]: Endpoint registered: sender=:1.56 path=/MediaEndpoint/A2DPSink/VENDOR/APTXHD
Nov 08 20:59:19 nixos-mainframe bluetoothd[1157]: Endpoint registered: sender=:1.56 path=/MediaEndpoint/A2DPSink/VENDOR/APTX
Nov 08 20:59:19 nixos-mainframe bluetoothd[1157]: Endpoint registered: sender=:1.56 path=/MediaEndpoint/A2DPSink/AAC
Nov 08 20:59:19 nixos-mainframe bluetoothd[1157]: Endpoint registered: sender=:1.56 path=/MediaEndpoint/A2DPSink/SBC
Nov 08 20:59:33 nixos-mainframe bluetoothd[1157]: 00:1B:66:C0:F6:98: error updating services: Host is down (112)
```

I'm also experiencing regression with connectivity of XBox One Wireless Controller which requires disabling of ertm (`echo 'Y' >| /sys/module/bluetooth/parameters/disable_ertm`) normally but I'm enable to connect it. I haven't tried to connect any other bluetooth device so all I tried don't work at the moment for me.

**To Reproduce**
Steps to reproduce the behavior:
1. with configuration containing
```
hardware = {
    pulseaudio = {
      # Sound config
      enable = true;
      package = pkgs.pulseaudioFull;
      extraModules = [ pkgs.pulseaudio-modules-bt ];
      support32Bit = true;
      extraConfig = "
        load-module module-switch-on-connect
      ";
    };

    # Bluetooth
    bluetooth = {
      enable = true;
    };
  };
};
```
2. try to connect connect bluetooth headset

**Expected behavior**
Devices should be connected and working.

**Additional context**
Add any other context about the problem here.

**Notify maintainers**
cc @rnhmjoj who worked on Bluetooth recently.

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.75, NixOS, 21.03pre250878.a52e974cff8 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.8`
 - channels(root): `"nixos-21.03pre250878.a52e974cff8, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/103161
