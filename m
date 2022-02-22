From: "paulhersch" <paulhersch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: signal-desktop (electron) audio not working with PipeWire
Date: Tue, 22 Feb 2022 19:44:59 +0000
Message-ID: <146887.c1048150690@nixpkgs.nixlore.dev>
In-Reply-To: <146887@nixpkgs.nixlore.dev>
References: <146887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146887#issuecomment-1048150690
X-GitHub-Login: paulhersch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. Yes, all other applications (spotify, Firefox, Chromium, Telegram, ...) work without noticeable problems

```
Feb 22 09:25:04 snowstorm systemd[1711]: Started PipeWire PulseAudio.
Feb 22 18:41:58 snowstorm pipewire-pulse[18813]: mod.protocol-pulse: client 0x5599509f60a0: send channel:4294967295 83, error -32: Broken pipe
```
The broken Pipe happened before testing though, as it is 20:38 for me at the time of writing.

signal also doesnt appear under pw-top, this is all the output i get (maybe you can see something there)
```
!   28      0      0   0.0µs   0.0µs  0.00  0.00    0  Dummy-Driver
!   29      0      0   0.0µs   0.0µs  0.00  0.00    0  Freewheel-Driver
!   39      0      0   0.0µs   0.0µs  0.00  0.00    0  Midi-Bridge
!   47      0      0   0.0µs   0.0µs  0.00  0.00    0  v4l2_input.pci-0000_00_14.0-usb-0_3_1.0
    49   1024  48000   0.1µs   9.6µs  0.00  0.00    0  alsa_output.pci-0000_03_00.1.hdmi-stereo-extra1
    50   1024  48000   0.2µs   0.6µs  0.00  0.00    0  alsa_input.usb-Creative_Technology_Ltd._Live__Cam_Chat_HD_VF0790-02.analog-st
    51    512  48000  81.2µs   9.2µs  0.01  0.00    0  alsa_output.usb-Focusrite_Scarlett_2i2_USB-00.analog-stereo
    99    512  48000  32.6µs   8.4µs  0.00  0.00    0   + Chromium
    52   1024  48000   0.2µs   0.4µs  0.00  0.00    0  alsa_input.usb-Focusrite_Scarlett_2i2_USB-00.analog-stereo
!   92      0      0   0.0µs   0.0µs  0.00  0.00    0  Firefox
!   97      0      0   0.0µs   0.0µs  0.00  0.00    0  .xdg-desktop-portal-wlr-wrapped
!   69      0      0   0.0µs   0.0µs  0.00  0.00    0  .xdg-desktop-portal-wlr-wrapped
!   76      0      0   0.0µs   0.0µs  0.00  0.00    0  spotify
```
