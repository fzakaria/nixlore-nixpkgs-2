From: "halturin" <halturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire has a libcamera-related crash if Elgato Camlink 4k is connected
Date: Wed, 27 Jul 2022 12:58:59 +0000
Message-ID: <181314.c1196702651@nixpkgs.nixlore.dev>
In-Reply-To: <181314@nixpkgs.nixlore.dev>
References: <181314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181314#issuecomment-1196702651
X-GitHub-Login: halturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

my camera AverMedia 513, disappeared after the last update.
here is dmesg
```
[13690.202689] usb 4-2.2: new SuperSpeed USB device number 12 using xhci_hcd
[13690.215186] usb 4-2.2: New USB device found, idVendor=07ca, idProduct=513c, bcdDevice=50.10
[13690.215190] usb 4-2.2: New USB device strings: Mfr=1, Product=2, SerialNumber=3
[13690.215192] usb 4-2.2: Product: Live Streamer CAM 513
[13690.215194] usb 4-2.2: Manufacturer: AVerMedia Technologies, Inc.
[13690.215195] usb 4-2.2: SerialNumber: 1562DD065C
[13690.237000] hub 4-2.2:1.0: USB hub found
[13690.237023] hub 4-2.2:1.0: 2 ports detected
[13690.682689] usb 4-2.2.1: new SuperSpeed USB device number 13 using xhci_hcd
[13690.695824] usb 4-2.2.1: New USB device found, idVendor=07ca, idProduct=513a, bcdDevice= 0.01
[13690.695828] usb 4-2.2.1: New USB device strings: Mfr=1, Product=2, SerialNumber=3
[13690.695829] usb 4-2.2.1: Product: Live Streamer CAM 513
[13690.695830] usb 4-2.2.1: Manufacturer: AVerMedia Information Inc.
[13690.695831] usb 4-2.2.1: SerialNumber: 5203676400351
[13690.754037] usb 4-2.2.1: Found UVC 1.10 device Live Streamer CAM 513 (07ca:513a)
[13690.755935] input: Live Streamer CAM 513 as /devices/pci0000:20/0000:20:08.1/0000:22:00.3/usb4/4-2/4-2.2/4-2.2.1/4-2.2.1:1.0/input/input34
[13690.756452] input: AVerMedia Information Inc. Live Streamer CAM 513 as /devices/pci0000:20/0000:20:08.1/0000:22:00.3/usb4/4-2/4-2.2/4-2.2.1/4-2.2.1:1.2/0003:07CA:513A.0012/input/input35
[13690.807702] input: AVerMedia Information Inc. Live Streamer CAM 513 Consumer Control as /devices/pci0000:20/0000:20:08.1/0000:22:00.3/usb4/4-2/4-2.2/4-2.2.1/4-2.2.1:1.2/0003:07CA:513A.0012/input/input36
[13690.807794] hid-generic 0003:07CA:513A.0012: input,hiddev96,hidraw2: USB HID v1.01 Device [AVerMedia Information Inc. Live Streamer CAM 513] on usb-0000:22:00.3-2.2.1/input2
[13690.839629] usb 8-3.3: Failed to query (GET_DEF) UVC control 11 on unit 1: -32 (exp. 2).
[13690.840253] usb 8-3.3: Failed to query (GET_DEF) UVC control 11 on unit 1: -32 (exp. 2).
[13690.841255] usb 8-3.3: Failed to query (GET_DEF) UVC control 11 on unit 1: -32 (exp. 2).
[13690.842666] usb 8-3.3: Failed to query (GET_DEF) UVC control 11 on unit 1: -32 (exp. 2).
```
and systemctl status
```
❯❯❯❯ systemctl --user status pipewire
● pipewire.service - PipeWire Multimedia Service
     Loaded: loaded (/etc/systemd/user/pipewire.service; linked-runtime; vendor preset: enabled)
    Drop-In: /nix/store/40wvmjpij9v9rfbkjskxlkd7hkf8ab43-user-units/pipewire.service.d
             └─overrides.conf
     Active: active (running) since Wed 2022-07-27 14:55:31 CEST; 2min 39s ago
TriggeredBy: ● pipewire.socket
   Main PID: 69202 (pipewire)
      Tasks: 5 (limit: 154417)
     Memory: 6.7M
        CPU: 31ms
     CGroup: /user.slice/user-1000.slice/user@1000.service/session.slice/pipewire.service
             └─69202 /nix/store/zsx8q2mx9b7pjqm8rr9wjaihm9l7icnc-pipewire-0.3.54/bin/pipewire

Jul 27 14:55:31 sevelen systemd[2436]: Stopped PipeWire Multimedia Service.
Jul 27 14:55:31 sevelen systemd[2436]: Started PipeWire Multimedia Service.
Jul 27 14:55:32 sevelen pipewire[69202]: [3:53:41.528943360] [69202]  INFO IPAManager ipa_manager.cpp:138 libcamera is not installed. Adding '/nix/store/src/ipa' to the IPA search path
Jul 27 14:55:32 sevelen pipewire[69202]: [3:53:41.529122432] [69202]  INFO Camera camera_manager.cpp:293 libcamera v0.0.0
Jul 27 14:55:32 sevelen pipewire[69202]: spa.v4l2: '/dev/video2' VIDIOC_QUERYCTRL: Input/output error
Jul 27 14:55:32 sevelen pipewire[69202]: spa.v4l2: '/dev/video2' VIDIOC_QUERYCTRL: Input/output error
```

not sure, but supposed it's related.

here is my system info
```
❯❯❯❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.18.13, NixOS, 22.11 (Raccoon), 22.11pre393984.5a0e0d73b94`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - channels(root): `"nixos"`
 - channels(taras): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
