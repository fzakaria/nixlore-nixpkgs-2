From: "danielbarter" <danielbarter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Allow non root users to interact with wpa_supplicant over dbus
Date: Mon, 16 May 2022 12:11:53 +0000
Message-ID: <173259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173259
X-GitHub-Login: danielbarter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

We have the option `networking.wireless.userControlled.enable = true;` which allows users to interact with wpa_supplicant via `wpa_cli` and `wpa_gui`. This option however does not enable users to interact with `wpa_supplicant` directly via its dbus interface. It would be nice if this boolean also gave us permission to communicate with wpa_supplicant directly over dbus. I am not an expert, but I can't see any reason why this would be unsafe, considering that we can already interact with it as non root users indirectly using other tools.

I think this could be easily done by changing `<policy user="root">` to `<policy group="wheel">` in the first policy and deleting the second policy in the following config:
```
cat  $out/share/dbus-1/system.d/dbus-wpa_supplicant.conf

<!DOCTYPE busconfig PUBLIC
 "-//freedesktop//DTD D-BUS Bus Configuration 1.0//EN"
 "http://www.freedesktop.org/standards/dbus/1.0/busconfig.dtd">
<busconfig>
        <policy user="root">
                <allow own="fi.w1.wpa_supplicant1"/>

                <allow send_destination="fi.w1.wpa_supplicant1"/>
                <allow send_interface="fi.w1.wpa_supplicant1"/>
                <allow receive_sender="fi.w1.wpa_supplicant1" receive_type="signal"/>
        </policy>
        <policy context="default">
                <deny own="fi.w1.wpa_supplicant1"/>
                <deny send_destination="fi.w1.wpa_supplicant1"/>
                <deny receive_sender="fi.w1.wpa_supplicant1" receive_type="signal"/>
        </policy>
</busconfig>
```
If I am understanding correctly, this config gets used when we have
```
services.dbus = {
  enable = true;
  packages = [ pkgs.wpa_supplicant ];
};
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Try and talk to wpa_supplicant over dbus as a non root user.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/173259
