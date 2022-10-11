From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Udev keyboard remapping: ExtraHwdb does not work anymore?
Date: Tue, 11 Oct 2022 12:42:16 +0000
Message-ID: <182966.c1274628650@nixpkgs.nixlore.dev>
In-Reply-To: <182966@nixpkgs.nixlore.dev>
References: <182966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182966#issuecomment-1274628650
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hum that's really strange… I definitely rebooted many times, plugged/unplugged thousands of time… Maybe I'm doing something stupid but I have no idea how to debug this. @Awan is the test working on your laptop?

@PanAeon I tried to do `udevadm info` and I get:
```
$ udevadm info /dev/input/event10
P: /devices/pci0000:00/0000:00:14.0/usb1/1-1/1-1.3/1-1.3.4/1-1.3.4:1.0/0003:045E:00DB.0008/input/input12/event10
N: input/event10
L: 0
S: input/by-path/pci-0000:00:14.0-usb-0:1.3.4:1.0-event-kbd
S: input/by-id/usb-Microsoft_Natural®_Ergonomic_Keyboard_4000-event-kbd
E: DEVPATH=/devices/pci0000:00/0000:00:14.0/usb1/1-1/1-1.3/1-1.3.4/1-1.3.4:1.0/0003:045E:00DB.0008/input/input12/event10
E: DEVNAME=/dev/input/event10
E: MAJOR=13
E: MINOR=74
E: SUBSYSTEM=input
E: USEC_INITIALIZED=166723864
E: PATH=/nix/store/l13pl299bca99ky4x1q8r5ackasn26qr-udev-path/bin:/nix/store/l13pl299bca99ky4x1q8r5ackasn26qr-udev-path/sbin
E: KEYBOARD_KEY_c022d=up
E: KEYBOARD_KEY_c022e=down
E: ID_INPUT=1
E: ID_INPUT_KEY=1
E: ID_INPUT_KEYBOARD=1
E: ID_VENDOR=Microsoft
E: ID_VENDOR_ENC=Microsoft
E: ID_VENDOR_ID=045e
E: ID_MODEL=Natural®_Ergonomic_Keyboard_4000
E: ID_MODEL_ENC=Natural®\x20Ergonomic\x20Keyboard\x204000
E: ID_MODEL_ID=00db
E: ID_REVISION=0173
E: ID_SERIAL=Microsoft_Natural®_Ergonomic_Keyboard_4000
E: ID_TYPE=hid
E: ID_BUS=usb
E: ID_USB_INTERFACES=:030101:030000:
E: ID_USB_INTERFACE_NUM=00
E: ID_USB_DRIVER=usbhid
E: ID_PATH=pci-0000:00:14.0-usb-0:1.3.4:1.0
E: ID_PATH_TAG=pci-0000_00_14_0-usb-0_1_3_4_1_0
E: LIBINPUT_DEVICE_GROUP=3/45e/db:usb-0000:00:14.0-1.3
E: DEVLINKS=/dev/input/by-path/pci-0000:00:14.0-usb-0:1.3.4:1.0-event-kbd /dev/input/by-id/usb-Microsoft_Natural®_Ergonomic_Keyboard_4000-event-kbd
E: TAGS=:power-switch:
E: CURRENT_TAGS=:power-switch:
```
But I don't know how to read it to see what is wrong with my config. I tried to change it as follows but still no luck:
```
  services.udev = {
    extraHwdb = ''
      keyboard:usb:v*p*
       KEYBOARD_KEY_70065=a
    '';
  };

```

Doing `sudo udevadm trigger /dev/input/event10` just do nothing except that my screen blinks once and then my keyboard is back to the original layout (I use ibus to change my layout, not sure if it can be an issue here).

**EDIT**

@PanAeon regarding the name `evdev:name:AT Translated Set 2 keyboard:*` at least it appears in the list of devices as shown above in my screenshot… Would you recommend another name?
