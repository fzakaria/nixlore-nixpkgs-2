From: "archseer" <archseer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Thu, 12 Aug 2021 00:46:55 +0000
Message-ID: <102547.c897261081@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-897261081
X-GitHub-Login: archseer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yet more regressions on 0.3.33 for me.
```
Aug 12 09:43:29 cerulean kernel: usb 5-3: new high-speed USB device number 5 using xhci_hcd
Aug 12 09:43:32 cerulean kernel: usb 5-3: New USB device found, idVendor=046d, idProduct=082d, bcdDevice= 0.11
Aug 12 09:43:32 cerulean kernel: usb 5-3: New USB device strings: Mfr=0, Product=2, SerialNumber=1
Aug 12 09:43:32 cerulean kernel: usb 5-3: Product: HD Pro Webcam C920
Aug 12 09:43:32 cerulean kernel: usb 5-3: Found UVC 1.00 device HD Pro Webcam C920 (046d:082d)
Aug 12 09:43:32 cerulean kernel: input: HD Pro Webcam C920 as /devices/pci0000:00/0000:00:01.2/0000:01:00.0/0000:02:08.0/0000:27:00.3/usb5/5-3/5-3:1.0/input/input28
Aug 12 09:43:32 cerulean pipewire[2081]: ALSA lib confmisc.c:1369:(snd_func_refer) Unable to find definition 'cards.2.pcm.front.0:CARD=2'
Aug 12 09:43:32 cerulean pipewire[2081]: ALSA lib conf.c:5111:(_snd_config_evaluate) function snd_func_refer returned error: No such file or directory
Aug 12 09:43:32 cerulean pipewire[2081]: ALSA lib conf.c:5599:(snd_config_expand) Evaluate error: No such file or directory
Aug 12 09:43:32 cerulean pipewire[2081]: ALSA lib pcm.c:2731:(snd_pcm_open_noupdate) Unknown PCM front:2
Aug 12 09:43:32 cerulean pipewire[2081]: 'front:2': capture open failed: No such file or directory
Aug 12 09:43:32 cerulean pipewire[2081]: adapter 0x5563cc422e00: can't get format: No such file or directory
Aug 12 09:43:32 cerulean pipewire[2081]: usage: node.name=<string>
Aug 12 09:43:32 cerulean pipewire-media-session[2082]: error id:28 seq:5123 res:-22 (Invalid argument): usage: node.name=<string>

```
https://gitlab.freedesktop.org/pipewire/pipewire/-/issues/1502
