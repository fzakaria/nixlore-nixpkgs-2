From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] solaar: 1.1.8 -> 1.1.9
Date: Sun, 16 Jul 2023 15:46:53 +0000
Message-ID: <243807.c1637123968@nixpkgs.nixlore.dev>
In-Reply-To: <243807@nixpkgs.nixlore.dev>
References: <243807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243807#issuecomment-1637123968
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a Logitech G102 wired mouse. The `--debug` log complains about `hid-parser` dependency. [It is optional](https://github.com/pwr-Solaar/Solaar/blob/bee1b1dd39bbda376e6da2bd68adfe898505cce9/docs/installation.md?plain=1#L64) for a while. Maybe some internal changes made it required for my mouse somehow?
```
2023-07-16 23:41:27,035,035  WARNING [MainThread] logitech_receiver.diversion: rules cannot access active process or modifier keys in Wayland
2023-07-16 23:41:27,147,147  WARNING [MainThread] solaar.upower: failed to register suspend/resume callbacks
2023-07-16 23:41:27,199,199  WARNING [MainThread] hidapi.udev: Report Descriptor not processed for BID 0003 VID 000005AC PID 0000024F: No module named 'hid_parser'
2023-07-16 23:41:27,200,200  WARNING [MainThread] hidapi.udev: Report Descriptor not processed for BID 0003 VID 000005AC PID 0000024F: No module named 'hid_parser'
2023-07-16 23:41:27,200,200  WARNING [MainThread] hidapi.udev: Report Descriptor not processed for BID 0003 VID 0000046D PID 0000C092: No module named 'hid_parser'
2023-07-16 23:41:27,201,201  WARNING [MainThread] hidapi.udev: Report Descriptor not processed for BID 0003 VID 0000046D PID 0000C092: No module named 'hid_parser'
2023-07-16 23:41:27,258,258    ERROR [MainThread] logitech_receiver.base: (13) device 255 error on feature request {0D2D}: 2 = invalid argument
2023-07-16 23:41:27,258,258  WARNING [MainThread] logitech_receiver.settings: report_rate: error applying value 1 so ignore it (<Device(255,C092,G102 Lightsync Mouse,)>)
2023-07-16 23:41:27,263,263  WARNING [MainThread] hidapi.udev: Report Descriptor not processed for BID 0003 VID 00000424 PID 0000274C: No module named 'hid_parser'
^Csolaar: exit due to keyboard interrupt
```
