From: "Slabity" <Slabity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam doesn't detect Xbox controllers when already running
Date: Thu, 25 Aug 2022 07:15:57 +0000
Message-ID: <101281.c1226869910@nixpkgs.nixlore.dev>
In-Reply-To: <101281@nixpkgs.nixlore.dev>
References: <101281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101281#issuecomment-1226869910
X-GitHub-Login: Slabity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am having this issue on every controller I have:

- Steam Controller
- Nintendo Switch Pro Controller
- PS3 Controller
- Gulikit King Kong Pro 2 Controller in all 4 modes (Switch, XInput, DInput, Android/iOS)
- USB adapters for NES, SNES, and Gamecube controllers

It occurs when using both Bluetooth and USB, so I am 90% certain it has nothing to do with which controller you are using. The behavior is the same for all of them; when I connect any USB/Bluetooth controller it is not recognized or noticed by Steam if it is already running, but only when Steam is starting up while the controller is currently plugged in.

Here's some information on what happens when I use the Gulikit controller (XInput mode via bluetooth):

**Controller connected and Steam is _not_ started**

```
$ dmesg
...
[363720.677883] microsoft 0005:045E:02E0.000C: unknown main item tag 0x0
[363720.677966] input: GuliKit Controller XW as /devices/pci0000:00/0000:00:01.2/0000:02:00.0/0000:03:08.0/0000:09:00.3/usb3/3-5/3-5:1.0/bluetooth/hci0/hci0:256/0005:045E:02E0.000C/input/input32
[363720.678062] microsoft 0005:045E:02E0.000C: input,hidraw7: BLUETOOTH HID v9.03 Gamepad [GuliKit Controller XW] on 68:54:5a:ac:2b:13
```

```
$ sudo udevadm -d monitor
...
KERNEL[363724.973049] add      /devices/pci0000:00/0000:00:01.2/0000:02:00.0/0000:03:08.0/0000:09:00.3/usb3/3-5/3-5:1.0/bluetooth/hci0/hci0:256 (bluetooth)
UDEV  [363724.974532] add      /devices/pci0000:00/0000:00:01.2/0000:02:00.0/0000:03:08.0/0000:09:00.3/usb3/3-5/3-5:1.0/bluetooth/hci0/hci0:256 (bluetooth)
KERNEL[363728.445758] add      /devices/pci0000:00/0000:00:01.2/0000:02:00.0/0000:03:08.0/0000:09:00.3/usb3/3-5/3-5:1.0/bluetooth/hci0/hci0:256/0005:045E:02E0.000C (hid)
KERNEL[363728.445859] add      /devices/pci0000:00/0000:00:01.2/0000:02:00.0/0000:03:08.0/0000:09:00.3/usb3/3-5/3-5:1.0/bluetooth/hci0/hci0:256/0005:045E:02E0.000C/power_supply/hid-98:b6:ea:32:74:f4-battery/wakeup52 (wakeup)
KERNEL[363728.445872] add      /devices/pci0000:00/0000:00:01.2/0000:02:00.0/0000:03:08.0/0000:09:00.3/usb3/3-5/3-5:1.0/bluetooth/hci0/hci0:256/0005:045E:02E0.000C/power_supply/hid-98:b6:ea:32:74:f4-battery/hwmon7 (hwmon)
KERNEL[363728.445917] add      /devices/pci0000:00/0000:00:01.2/0000:02:00.0/0000:03:08.0/0000:09:00.3/usb3/3-5/3-5:1.0/bluetooth/hci0/hci0:256/0005:045E:02E0.000C/input/input32 (input)
KERNEL[363728.445952] add      /devices/pci0000:00/0000:00:01.2/0000:02:00.0/0000:03:08.0/0000:09:00.3/usb3/3-5/3-5:1.0/bluetooth/hci0/hci0:256/0005:045E:02E0.000C/input/input32/js0 (input)
KERNEL[363728.445971] add      /devices/pci0000:00/0000:00:01.2/0000:02:00.0/0000:03:08.0/0000:09:00.3/usb3/3-5/3-5:1.0/bluetooth/hci0/hci0:256/0005:045E:02E0.000C/input/input32/event20 (input)
KERNEL[363728.445998] add      /devices/pci0000:00/0000:00:01.2/0000:02:00.0/0000:03:08.0/0000:09:00.3/usb3/3-5/3-5:1.0/bluetooth/hci0/hci0:256/0005:045E:02E0.000C/hidraw/hidraw7 (hidraw)
KERNEL[363728.446014] bind     /devices/pci0000:00/0000:00:01.2/0000:02:00.0/0000:03:08.0/0000:09:00.3/usb3/3-5/3-5:1.0/bluetooth/hci0/hci0:256/0005:045E:02E0.000C (hid)
UDEV  [363728.447121] add      /devices/pci0000:00/0000:00:01.2/0000:02:00.0/0000:03:08.0/0000:09:00.3/usb3/3-5/3-5:1.0/bluetooth/hci0/hci0:256/0005:045E:02E0.000C (hid)
UDEV  [363728.448687] add      /devices/pci0000:00/0000:00:01.2/0000:02:00.0/0000:03:08.0/0000:09:00.3/usb3/3-5/3-5:1.0/bluetooth/hci0/hci0:256/0005:045E:02E0.000C/input/input32 (input)
UDEV  [363728.449815] add      /devices/pci0000:00/0000:00:01.2/0000:02:00.0/0000:03:08.0/0000:09:00.3/usb3/3-5/3-5:1.0/bluetooth/hci0/hci0:256/0005:045E:02E0.000C/input/input32/js0 (input)
UDEV  [363728.451757] add      /devices/pci0000:00/0000:00:01.2/0000:02:00.0/0000:03:08.0/0000:09:00.3/usb3/3-5/3-5:1.0/bluetooth/hci0/hci0:256/0005:045E:02E0.000C/hidraw/hidraw7 (hidraw)
UDEV  [363728.482819] add      /devices/pci0000:00/0000:00:01.2/0000:02:00.0/0000:03:08.0/0000:09:00.3/usb3/3-5/3-5:1.0/bluetooth/hci0/hci0:256/0005:045E:02E0.000C/input/input32/event20 (input)
UDEV  [363728.488595] add      /devices/pci0000:00/0000:00:01.2/0000:02:00.0/0000:03:08.0/0000:09:00.3/usb3/3-5/3-5:1.0/bluetooth/hci0/hci0:256/0005:045E:02E0.000C/power_supply/hid-98:b6:ea:32:74:f4-battery/wakeup52 (wakeup)
UDEV  [363728.501209] add      /devices/pci0000:00/0000:00:01.2/0000:02:00.0/0000:03:08.0/0000:09:00.3/usb3/3-5/3-5:1.0/bluetooth/hci0/hci0:256/0005:045E:02E0.000C/power_supply/hid-98:b6:ea:32:74:f4-battery/hwmon7 (hwmon)
UDEV  [363728.502009] bind     /devices/pci0000:00/0000:00:01.2/0000:02:00.0/0000:03:08.0/0000:09:00.3/usb3/3-5/3-5:1.0/bluetooth/hci0/hci0:256/0005:045E:02E0.000C (hid)
KERNEL[363728.534099] change   /devices/pci0000:00/0000:00:01.2/0000:02:00.0/0000:03:08.0/0000:09:00.3/usb3/3-5/3-5:1.0/bluetooth/hci0/hci0:256/0005:045E:02E0.000C/power_supply/hid-98:b6:ea:32:74:f4-battery (power_supply)
UDEV  [363728.559894] change   /devices/pci0000:00/0000:00:01.2/0000:02:00.0/0000:03:08.0/0000:09:00.3/usb3/3-5/3-5:1.0/bluetooth/hci0/hci0:256/0005:045E:02E0.000C/power_supply/hid-98:b6:ea:32:74:f4-battery (power_supply)
```

At this point, `/dev/input/event20` and `/dev/input/js0` are now created

**Now I start Steam**

```
$ dmesg
...
[363827.881577] input: Microsoft X-Box 360 pad 0 as /devices/virtual/input/input33
```

And `udevadm -d monitor` reports:

```
$ sudo udevadm -d monitor
...
KERNEL[363835.651845] add      /devices/virtual/input/input33 (input)
KERNEL[363835.651869] add      /devices/virtual/input/input33/js1 (input)
KERNEL[363835.651881] add      /devices/virtual/input/input33/event21 (input)
UDEV  [363835.653024] add      /devices/virtual/input/input33 (input)
UDEV  [363835.653484] add      /devices/virtual/input/input33/js1 (input)
UDEV  [363835.677034] add      /devices/virtual/input/input33/event21 (input)
```

And now `/dev/input/event21` and `/dev/input/js1` are created (???)

**Disconnected the controller with Steam running**

Nothing new in `dmesg`

```
$ sudo udevadm -d monitor
...
KERNEL[364507.177236] remove   /devices/pci0000:00/0000:00:01.2/0000:02:00.0/0000:03:08.0/0000:09:00.3/usb3/3-5/3-5:1.0/bluetooth/hci0/hci0:512/0005:045E:02E0.000E/power_supply/hid-98:b6:ea:32:74:f4-battery/hwmon7 (hwmon)
KERNEL[364507.177254] remove   /devices/pci0000:00/0000:00:01.2/0000:02:00.0/0000:03:08.0/0000:09:00.3/usb3/3-5/3-5:1.0/bluetooth/hci0/hci0:512/0005:045E:02E0.000E/power_supply/hid-98:b6:ea:32:74:f4-battery/wakeup52 (wakeup)
KERNEL[364507.177268] change   /devices/pci0000:00/0000:00:01.2/0000:02:00.0/0000:03:08.0/0000:09:00.3/usb3/3-5/3-5:1.0/bluetooth/hci0/hci0:512/0005:045E:02E0.000E/power_supply/hid-98:b6:ea:32:74:f4-battery (power_supply)
KERNEL[364507.177280] remove   /devices/pci0000:00/0000:00:01.2/0000:02:00.0/0000:03:08.0/0000:09:00.3/usb3/3-5/3-5:1.0/bluetooth/hci0/hci0:512/0005:045E:02E0.000E/power_supply/hid-98:b6:ea:32:74:f4-battery (power_supply)
UDEV  [364507.178551] remove   /devices/pci0000:00/0000:00:01.2/0000:02:00.0/0000:03:08.0/0000:09:00.3/usb3/3-5/3-5:1.0/bluetooth/hci0/hci0:512/0005:045E:02E0.000E/power_supply/hid-98:b6:ea:32:74:f4-battery/hwmon7 (hwmon)
UDEV  [364507.178613] remove   /devices/pci0000:00/0000:00:01.2/0000:02:00.0/0000:03:08.0/0000:09:00.3/usb3/3-5/3-5:1.0/bluetooth/hci0/hci0:512/0005:045E:02E0.000E/power_supply/hid-98:b6:ea:32:74:f4-battery/wakeup52 (wakeup)
UDEV  [364507.179353] change   /devices/pci0000:00/0000:00:01.2/0000:02:00.0/0000:03:08.0/0000:09:00.3/usb3/3-5/3-5:1.0/bluetooth/hci0/hci0:512/0005:045E:02E0.000E/power_supply/hid-98:b6:ea:32:74:f4-battery (power_supply)
UDEV  [364507.179860] remove   /devices/pci0000:00/0000:00:01.2/0000:02:00.0/0000:03:08.0/0000:09:00.3/usb3/3-5/3-5:1.0/bluetooth/hci0/hci0:512/0005:045E:02E0.000E/power_supply/hid-98:b6:ea:32:74:f4-battery (power_supply)
KERNEL[364507.187814] remove   /devices/pci0000:00/0000:00:01.2/0000:02:00.0/0000:03:08.0/0000:09:00.3/usb3/3-5/3-5:1.0/bluetooth/hci0/hci0:512/0005:045E:02E0.000E/input/input35/js0 (input)
UDEV  [364507.188543] remove   /devices/pci0000:00/0000:00:01.2/0000:02:00.0/0000:03:08.0/0000:09:00.3/usb3/3-5/3-5:1.0/bluetooth/hci0/hci0:512/0005:045E:02E0.000E/input/input35/js0 (input)
KERNEL[364507.194806] remove   /devices/pci0000:00/0000:00:01.2/0000:02:00.0/0000:03:08.0/0000:09:00.3/usb3/3-5/3-5:1.0/bluetooth/hci0/hci0:512/0005:045E:02E0.000E/input/input35/event20 (input)
UDEV  [364507.195655] remove   /devices/pci0000:00/0000:00:01.2/0000:02:00.0/0000:03:08.0/0000:09:00.3/usb3/3-5/3-5:1.0/bluetooth/hci0/hci0:512/0005:045E:02E0.000E/input/input35/event20 (input)
KERNEL[364507.207811] remove   /devices/pci0000:00/0000:00:01.2/0000:02:00.0/0000:03:08.0/0000:09:00.3/usb3/3-5/3-5:1.0/bluetooth/hci0/hci0:512/0005:045E:02E0.000E/input/input35 (input)
KERNEL[364507.207829] remove   /devices/virtual/input/input36/js1 (input)
KERNEL[364507.207840] remove   /devices/pci0000:00/0000:00:01.2/0000:02:00.0/0000:03:08.0/0000:09:00.3/usb3/3-5/3-5:1.0/bluetooth/hci0/hci0:512/0005:045E:02E0.000E/hidraw/hidraw7 (hidraw)
KERNEL[364507.207852] unbind   /devices/pci0000:00/0000:00:01.2/0000:02:00.0/0000:03:08.0/0000:09:00.3/usb3/3-5/3-5:1.0/bluetooth/hci0/hci0:512/0005:045E:02E0.000E (hid)
KERNEL[364507.207867] remove   /devices/pci0000:00/0000:00:01.2/0000:02:00.0/0000:03:08.0/0000:09:00.3/usb3/3-5/3-5:1.0/bluetooth/hci0/hci0:512/0005:045E:02E0.000E (hid)
UDEV  [364507.208195] remove   /devices/virtual/input/input36/js1 (input)
UDEV  [364507.208617] remove   /devices/pci0000:00/0000:00:01.2/0000:02:00.0/0000:03:08.0/0000:09:00.3/usb3/3-5/3-5:1.0/bluetooth/hci0/hci0:512/0005:045E:02E0.000E/input/input35 (input)
UDEV  [364507.209279] remove   /devices/pci0000:00/0000:00:01.2/0000:02:00.0/0000:03:08.0/0000:09:00.3/usb3/3-5/3-5:1.0/bluetooth/hci0/hci0:512/0005:045E:02E0.000E/hidraw/hidraw7 (hidraw)
UDEV  [364507.209817] unbind   /devices/pci0000:00/0000:00:01.2/0000:02:00.0/0000:03:08.0/0000:09:00.3/usb3/3-5/3-5:1.0/bluetooth/hci0/hci0:512/0005:045E:02E0.000E (hid)
UDEV  [364507.210254] remove   /devices/pci0000:00/0000:00:01.2/0000:02:00.0/0000:03:08.0/0000:09:00.3/usb3/3-5/3-5:1.0/bluetooth/hci0/hci0:512/0005:045E:02E0.000E (hid)
KERNEL[364507.215785] remove   /devices/virtual/input/input36/event21 (input)
UDEV  [364507.216008] remove   /devices/virtual/input/input36/event21 (input)
KERNEL[364507.228815] remove   /devices/virtual/input/input36 (input)
UDEV  [364507.229118] remove   /devices/virtual/input/input36 (input)
KERNEL[364507.429801] remove   /devices/pci0000:00/0000:00:01.2/0000:02:00.0/0000:03:08.0/0000:09:00.3/usb3/3-5/3-5:1.0/bluetooth/hci0/hci0:512 (bluetooth)
UDEV  [364507.430495] remove   /devices/pci0000:00/0000:00:01.2/0000:02:00.0/0000:03:08.0/0000:09:00.3/usb3/3-5/3-5:1.0/bluetooth/hci0/hci0:512 (bluetooth)
KERNEL[364509.098712] add      /devices/pci0000:00/0000:00:01.2/0000:02:00.0/0000:03:08.0/0000:09:00.3/usb3/3-5/3-5:1.0/bluetooth/hci0/hci0:256 (bluetooth)
UDEV  [364509.099597] add      /devices/pci0000:00/0000:00:01.2/0000:02:00.0/0000:03:08.0/0000:09:00.3/usb3/3-5/3-5:1.0/bluetooth/hci0/hci0:256 (bluetooth)
KERNEL[364539.727804] remove   /devices/pci0000:00/0000:00:01.2/0000:02:00.0/0000:03:08.0/0000:09:00.3/usb3/3-5/3-5:1.0/bluetooth/hci0/hci0:256 (bluetooth)
UDEV  [364539.728903] remove   /devices/pci0000:00/0000:00:01.2/0000:02:00.0/0000:03:08.0/0000:09:00.3/usb3/3-5/3-5:1.0/bluetooth/hci0/hci0:256 (bluetooth)
```

**I reconnect the controller with Steam running***

```
$ dmesg
...
[365515.320324] microsoft 0005:045E:02E0.000F: unknown main item tag 0x0
[365515.320403] input: GuliKit Controller XW as /devices/pci0000:00/0000:00:01.2/0000:02:00.0/0000:03:08.0/0000:09:00.3/usb3/3-5/3-5:1.0/bluetooth/hci0/hci0:256/0005:045E:02E0.000F/input/input37
[365515.320516] microsoft 0005:045E:02E0.000F: input,hidraw7: BLUETOOTH HID v9.03 Gamepad [GuliKit Controller XW] on 68:54:5a:ac:2b:13
```

```
$ sudo udevadm -d monitor
...
KERNEL[365520.331721] add      /devices/pci0000:00/0000:00:01.2/0000:02:00.0/0000:03:08.0/0000:09:00.3/usb3/3-5/3-5:1.0/bluetooth/hci0/hci0:256 (bluetooth)
UDEV  [365520.333178] add      /devices/pci0000:00/0000:00:01.2/0000:02:00.0/0000:03:08.0/0000:09:00.3/usb3/3-5/3-5:1.0/bluetooth/hci0/hci0:256 (bluetooth)
KERNEL[365523.127068] add      /devices/pci0000:00/0000:00:01.2/0000:02:00.0/0000:03:08.0/0000:09:00.3/usb3/3-5/3-5:1.0/bluetooth/hci0/hci0:256/0005:045E:02E0.000F (hid)
KERNEL[365523.127161] add      /devices/pci0000:00/0000:00:01.2/0000:02:00.0/0000:03:08.0/0000:09:00.3/usb3/3-5/3-5:1.0/bluetooth/hci0/hci0:256/0005:045E:02E0.000F/power_supply/hid-98:b6:ea:32:74:f4-battery/wakeup52 (wakeup)
KERNEL[365523.127176] add      /devices/pci0000:00/0000:00:01.2/0000:02:00.0/0000:03:08.0/0000:09:00.3/usb3/3-5/3-5:1.0/bluetooth/hci0/hci0:256/0005:045E:02E0.000F/power_supply/hid-98:b6:ea:32:74:f4-battery/hwmon7 (hwmon)
KERNEL[365523.127209] add      /devices/pci0000:00/0000:00:01.2/0000:02:00.0/0000:03:08.0/0000:09:00.3/usb3/3-5/3-5:1.0/bluetooth/hci0/hci0:256/0005:045E:02E0.000F/input/input37 (input)
KERNEL[365523.127247] add      /devices/pci0000:00/0000:00:01.2/0000:02:00.0/0000:03:08.0/0000:09:00.3/usb3/3-5/3-5:1.0/bluetooth/hci0/hci0:256/0005:045E:02E0.000F/input/input37/js0 (input)
KERNEL[365523.127273] add      /devices/pci0000:00/0000:00:01.2/0000:02:00.0/0000:03:08.0/0000:09:00.3/usb3/3-5/3-5:1.0/bluetooth/hci0/hci0:256/0005:045E:02E0.000F/input/input37/event20 (input)
KERNEL[365523.127311] add      /devices/pci0000:00/0000:00:01.2/0000:02:00.0/0000:03:08.0/0000:09:00.3/usb3/3-5/3-5:1.0/bluetooth/hci0/hci0:256/0005:045E:02E0.000F/hidraw/hidraw7 (hidraw)
KERNEL[365523.127330] bind     /devices/pci0000:00/0000:00:01.2/0000:02:00.0/0000:03:08.0/0000:09:00.3/usb3/3-5/3-5:1.0/bluetooth/hci0/hci0:256/0005:045E:02E0.000F (hid)
UDEV  [365523.128214] add      /devices/pci0000:00/0000:00:01.2/0000:02:00.0/0000:03:08.0/0000:09:00.3/usb3/3-5/3-5:1.0/bluetooth/hci0/hci0:256/0005:045E:02E0.000F (hid)
UDEV  [365523.130020] add      /devices/pci0000:00/0000:00:01.2/0000:02:00.0/0000:03:08.0/0000:09:00.3/usb3/3-5/3-5:1.0/bluetooth/hci0/hci0:256/0005:045E:02E0.000F/input/input37 (input)
UDEV  [365523.131215] add      /devices/pci0000:00/0000:00:01.2/0000:02:00.0/0000:03:08.0/0000:09:00.3/usb3/3-5/3-5:1.0/bluetooth/hci0/hci0:256/0005:045E:02E0.000F/input/input37/js0 (input)
UDEV  [365523.132879] add      /devices/pci0000:00/0000:00:01.2/0000:02:00.0/0000:03:08.0/0000:09:00.3/usb3/3-5/3-5:1.0/bluetooth/hci0/hci0:256/0005:045E:02E0.000F/hidraw/hidraw7 (hidraw)
UDEV  [365523.163729] add      /devices/pci0000:00/0000:00:01.2/0000:02:00.0/0000:03:08.0/0000:09:00.3/usb3/3-5/3-5:1.0/bluetooth/hci0/hci0:256/0005:045E:02E0.000F/input/input37/event20 (input)
UDEV  [365523.169949] add      /devices/pci0000:00/0000:00:01.2/0000:02:00.0/0000:03:08.0/0000:09:00.3/usb3/3-5/3-5:1.0/bluetooth/hci0/hci0:256/0005:045E:02E0.000F/power_supply/hid-98:b6:ea:32:74:f4-battery/wakeup52 (wakeup)
UDEV  [365523.180099] add      /devices/pci0000:00/0000:00:01.2/0000:02:00.0/0000:03:08.0/0000:09:00.3/usb3/3-5/3-5:1.0/bluetooth/hci0/hci0:256/0005:045E:02E0.000F/power_supply/hid-98:b6:ea:32:74:f4-battery/hwmon7 (hwmon)
UDEV  [365523.180809] bind     /devices/pci0000:00/0000:00:01.2/0000:02:00.0/0000:03:08.0/0000:09:00.3/usb3/3-5/3-5:1.0/bluetooth/hci0/hci0:256/0005:045E:02E0.000F (hid)
KERNEL[365523.199187] change   /devices/pci0000:00/0000:00:01.2/0000:02:00.0/0000:03:08.0/0000:09:00.3/usb3/3-5/3-5:1.0/bluetooth/hci0/hci0:256/0005:045E:02E0.000F/power_supply/hid-98:b6:ea:32:74:f4-battery (power_supply)
UDEV  [365523.222483] change   /devices/pci0000:00/0000:00:01.2/0000:02:00.0/0000:03:08.0/0000:09:00.3/usb3/3-5/3-5:1.0/bluetooth/hci0/hci0:256/0005:045E:02E0.000F/power_supply/hid-98:b6:ea:32:74:f4-battery (power_supply)
```

And `/dev/input/event20` and `/dev/input/js0` is back

**TL;DR** - So it looks like Steam will normally start up and find the controller and then it will create the virtual input devices `event21` and `js1`. However, it won't create these devices when they are connected after Steam is already running. The question I have is why this happens and what can be done to fix it. It looks to be a NixOS specific issue as the problem doesn't appear to be on other Linux distributions like Arch (just reading off of what's in this thread, I haven't tried myself).

If anyone wants me to try anything and test it on a fair variety of USB/Bluetooth controllers please let me know. I think something might be wrong with how the FHS wrapper (`bubblewrap`) seems to be binding the `/dev` devices that prevents new devices from being seen.

EDIT: I just confirmed the `/dev/input/event20` and `/dev/input/js0` device files _are appearing and disappearing_ in the `bwrap` environment that Steam runs in, so the FHS is actually properly creating those devices. The only difference I can see is that they are owned by `nobody:nogroup` in the FHS environment (versus `root:input` in the normal environment). I can still properly access both.

I did see [this in the Steam Input section of the Arch wiki](https://wiki.archlinux.org/title/steam#Steam_Input):

> When a controller is plugged in while Steam is running, Steam's default behavior is to leave it alone and let games use it as-is. The gamepad's evdev and joystick device is exposed by the kernel, and games may use them using APIs such as [SDL2](https://www.libsdl.org/) as if Steam weren't in the picture.

However, that would imply this is not NixOS specific and instead is default Steam behavior. No indication of how to change that default behavior though, so I can't find a way to confirm it.
