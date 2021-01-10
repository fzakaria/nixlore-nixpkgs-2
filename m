From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Plasma 5.20.4: bluetooth audio not realiable
Date: Sun, 10 Jan 2021 12:48:00 +0000
Message-ID: <108941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108941
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Bluetooth audio not working with recent version of plasma5

**To Reproduce**
Steps to reproduce the behavior:
1. login to plasma5 session
2. connect bluetooth headset
4. Bluetooth audio is not working

**Expected behavior**
Bluetooth audio should work

**Logs**
```
Jan 10 13:44:40 nixos-mainframe pulseaudio[2172]: Failed to register as a handsfree audio agent with ofono: org.freedesktop.DBus.Error.ServiceUnknown: The name org.ofono was not provided by any .service files
Jan 10 13:44:40 nixos-mainframe bluetoothd[1210]: Endpoint registered: sender=:1.45 path=/MediaEndpoint/A2DPSink/SBC
Jan 10 13:44:40 nixos-mainframe bluetoothd[1210]: Endpoint registered: sender=:1.45 path=/MediaEndpoint/A2DPSink/AAC
Jan 10 13:44:40 nixos-mainframe bluetoothd[1210]: Endpoint registered: sender=:1.45 path=/MediaEndpoint/A2DPSink/VENDOR/APTX
Jan 10 13:44:40 nixos-mainframe bluetoothd[1210]: Endpoint registered: sender=:1.45 path=/MediaEndpoint/A2DPSink/VENDOR/APTXHD
Jan 10 13:44:40 nixos-mainframe bluetoothd[1210]: Endpoint registered: sender=:1.45 path=/MediaEndpoint/A2DPSource/SBC
Jan 10 13:44:40 nixos-mainframe bluetoothd[1210]: Endpoint registered: sender=:1.45 path=/MediaEndpoint/A2DPSource/AAC
Jan 10 13:44:40 nixos-mainframe bluetoothd[1210]: Endpoint registered: sender=:1.45 path=/MediaEndpoint/A2DPSource/VENDOR/APTX
Jan 10 13:44:40 nixos-mainframe bluetoothd[1210]: Endpoint registered: sender=:1.45 path=/MediaEndpoint/A2DPSource/VENDOR/APTXHD
Jan 10 13:44:40 nixos-mainframe bluetoothd[1210]: Endpoint registered: sender=:1.45 path=/MediaEndpoint/A2DPSource/VENDOR/LDAC
Jan 10 13:44:40 nixos-mainframe systemd[2077]: Started Sound Service.
```
```
Jan 10 14:02:21 nixos-mainframe kernel: input: HD 450BT (AVRCP) as /devices/virtual/input/input35
Jan 10 14:02:21 nixos-mainframe systemd-logind[1102]: Watching system buttons on /dev/input/event28 (HD 450BT (AVRCP))
Jan 10 14:02:21 nixos-mainframe xserver-wrapper[1254]: (II) config/udev: Adding input device HD 450BT (AVRCP) (/dev/input/event28)
Jan 10 14:02:21 nixos-mainframe xserver-wrapper[1254]: (**) HD 450BT (AVRCP): Applying InputClass "Keyboard catchall"
Jan 10 14:02:21 nixos-mainframe xserver-wrapper[1254]: (**) HD 450BT (AVRCP): Applying InputClass "evdev keyboard catchall"
Jan 10 14:02:21 nixos-mainframe xserver-wrapper[1254]: (II) Using input driver 'evdev' for 'HD 450BT (AVRCP)'
Jan 10 14:02:21 nixos-mainframe xserver-wrapper[1254]: (**) HD 450BT (AVRCP): always reports core events
Jan 10 14:02:21 nixos-mainframe xserver-wrapper[1254]: (**) evdev: HD 450BT (AVRCP): Device: "/dev/input/event28"
Jan 10 14:02:21 nixos-mainframe xserver-wrapper[1254]: (--) evdev: HD 450BT (AVRCP): Vendor 0xa Product 0x161
Jan 10 14:02:21 nixos-mainframe xserver-wrapper[1254]: (--) evdev: HD 450BT (AVRCP): Found keys
Jan 10 14:02:21 nixos-mainframe xserver-wrapper[1254]: (II) evdev: HD 450BT (AVRCP): Configuring as keyboard
Jan 10 14:02:21 nixos-mainframe xserver-wrapper[1254]: (**) Option "config_info" "udev:/sys/devices/virtual/input/input35/event28"
Jan 10 14:02:21 nixos-mainframe xserver-wrapper[1254]: (II) XINPUT: Adding extended input device "HD 450BT (AVRCP)" (type: KEYBOARD, id 20)
Jan 10 14:02:21 nixos-mainframe xserver-wrapper[1254]: (**) Option "xkb_rules" "evdev"
Jan 10 14:02:21 nixos-mainframe xserver-wrapper[1254]: (**) Option "xkb_model" "pc104"
Jan 10 14:02:21 nixos-mainframe xserver-wrapper[1254]: (**) Option "xkb_layout" "us,cz"
Jan 10 14:02:21 nixos-mainframe xserver-wrapper[1254]: (WW) Option "xkb_variant" requires a string value
Jan 10 14:02:21 nixos-mainframe xserver-wrapper[1254]: (**) Option "xkb_options" "terminate:ctrl_alt_bksp"
Jan 10 14:02:21 nixos-mainframe xserver-wrapper[6234]: The XKEYBOARD keymap compiler (xkbcomp) reports:
Jan 10 14:02:21 nixos-mainframe xserver-wrapper[6234]: > Warning:          Unsupported high keycode 372 for name <I372> ignored
Jan 10 14:02:21 nixos-mainframe xserver-wrapper[6234]: >                   X11 cannot support keycodes above 255.
Jan 10 14:02:21 nixos-mainframe xserver-wrapper[6234]: >                   This warning only shows for the first high keycode.
Jan 10 14:02:21 nixos-mainframe xserver-wrapper[6234]: Errors from xkbcomp are not fatal to the X server
```
**Additional Info**.

When I log into none/xmonad session I'm able to use `bluetoothctl` to connect devices with working audio this is why I think the problem is KDE specific.
```
$ plasmashell --version
plasmashell 5.20.4
```
**Notify maintainers**
@NixOS/qt-kde

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.87, NixOS, 21.03pre262347.257cbbcd3ab (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(marek): `"nixos-21.03pre262020.f211631c1cb"`
 - channels(root): `"nixos-21.03pre262347.257cbbcd3ab, nixos-hardware"`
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
GitHub: https://github.com/NixOS/nixpkgs/issues/108941
