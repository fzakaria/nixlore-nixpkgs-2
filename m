From: "Mesabloo" <Mesabloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Audio USB adapter does not work with pulseaudio
Date: Mon, 20 Jul 2020 09:59:36 +0000
Message-ID: <93335.c660930766@nixpkgs.nixlore.dev>
In-Reply-To: <93335@nixpkgs.nixlore.dev>
References: <93335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93335#issuecomment-660930766
X-GitHub-Login: Mesabloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I can see, everything seems ok regarding sound devices.
```
[...]
Jul 20 08:58:43 subsystem kernel: snd_hda_intel 0000:00:1f.3: DSP detected with PCI class/subclass/prog-if info 0x040380
Jul 20 08:58:43 subsystem kernel: snd_hda_intel 0000:00:1f.3: enabling device (0000 -> 0002)
[...]
Jul 20 08:58:43 subsystem kernel: snd_hda_codec_realtek hdaudioC0D0: autoconfig for ALC233: line_outs=1 (0x14/0x0/0x0/0x0/0x0) type:speaker
Jul 20 08:58:43 subsystem kernel: snd_hda_codec_realtek hdaudioC0D0:    speaker_outs=0 (0x0/0x0/0x0/0x0/0x0)
Jul 20 08:58:43 subsystem kernel: snd_hda_codec_realtek hdaudioC0D0:    hp_outs=1 (0x21/0x0/0x0/0x0/0x0)
Jul 20 08:58:43 subsystem kernel: snd_hda_codec_realtek hdaudioC0D0:    mono: mono_out=0x0
Jul 20 08:58:43 subsystem kernel: snd_hda_codec_realtek hdaudioC0D0:    inputs:
Jul 20 08:58:43 subsystem kernel: snd_hda_codec_realtek hdaudioC0D0:      Mic=0x1b
Jul 20 08:58:43 subsystem kernel: input: HDA Intel PCH Headphone as /devices/pci0000:00/0000:00:1f.3/sound/card0/input24
Jul 20 08:58:43 subsystem kernel: input: HDA Intel PCH HDMI/DP,pcm=3 as /devices/pci0000:00/0000:00:1f.3/sound/card0/input25
Jul 20 08:58:43 subsystem kernel: input: HDA Intel PCH HDMI/DP,pcm=7 as /devices/pci0000:00/0000:00:1f.3/sound/card0/input26
Jul 20 08:58:43 subsystem kernel: input: HDA Intel PCH HDMI/DP,pcm=8 as /devices/pci0000:00/0000:00:1f.3/sound/card0/input27
Jul 20 08:58:43 subsystem kernel: input: HDA Intel PCH HDMI/DP,pcm=9 as /devices/pci0000:00/0000:00:1f.3/sound/card0/input28
Jul 20 08:58:43 subsystem kernel: input: HDA Intel PCH HDMI/DP,pcm=10 as /devices/pci0000:00/0000:00:1f.3/sound/card0/input29
[...]
Jul 20 08:58:43 subsystem kernel: usbcore: registered new interface driver snd-usb-audio
Jul 20 08:58:43 subsystem kernel: audit: type=1334 audit(1595228323.015:84): prog-id=57 op=LOAD
Jul 20 08:58:43 subsystem kernel: audit: type=1334 audit(1595228323.015:85): prog-id=58 op=LOAD
Jul 20 08:58:43 subsystem kernel: audit: type=1334 audit(1595228323.055:86): prog-id=59 op=LOAD
Jul 20 08:58:43 subsystem kernel: audit: type=1334 audit(1595228323.055:87): prog-id=60 op=LOAD
Jul 20 08:58:43 subsystem kernel: audit: type=1334 audit(1595228323.235:88): prog-id=61 op=LOAD
[...]
```

(here is the full log: https://pastebin.com/6aR6YWGy)

----------------

I also had time to test on a USB installer for NixOS 19.03. I can confirm that it works. I haven't yet tested on an installer for NixOS 20.03.
UPDATE: Also tested on a USB installer for NixOS 20.03 (the graphical one), and it also works. I'll try to reinstall a basic NixOS 20.03 to see if it still works or not, and try to gather more details about my issue.
