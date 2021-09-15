From: "workflow" <workflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Audio Support for Dell XPS 17 9700
Date: Wed, 15 Sep 2021 22:20:11 +0000
Message-ID: <130882.c920426588@nixpkgs.nixlore.dev>
In-Reply-To: <130882@nixpkgs.nixlore.dev>
References: <130882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130882#issuecomment-920426588
X-GitHub-Login: workflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lucky you :) some folks [here](https://askubuntu.com/questions/1333624/no-audio-dell-xps-9700-kernel-5-12) report that it might depend on the exact hardware used.

I'm seeing the following in `dmesg` and internal mic input doesn't work, although sound output is fine with our patches.

```
[   14.959044] sof-audio-pci-intel-cnl 0000:00:1f.3: use msi interrupt mode
[   14.969847] sof-audio-pci-intel-cnl 0000:00:1f.3: hda codecs found, mask 4
[   14.973853] sof-audio-pci-intel-cnl 0000:00:1f.3: Firmware info: version 1:7:0-47d07
[   14.973855] sof-audio-pci-intel-cnl 0000:00:1f.3: Firmware: ABI 3:18:1 Kernel ABI 3:18:0
[   14.973858] sof-audio-pci-intel-cnl 0000:00:1f.3: unknown sof_ext_man header type 3 size 0x30
[   15.002138] ACPI BIOS Error (bug): Could not resolve symbol [\_SB.PCI0.PEG0.PEGP.GPS.PCGP], AE_NOT_FOUND (20210331/psargs-330)
[   15.002143] ACPI Error: Aborting method \_SB.PCI0.PEG0.PEGP.GPS due to previous error (AE_NOT_FOUND) (20210331/psparse-529)
[   15.002147] ACPI Error: Aborting method \_SB.PCI0.PEG0.PEGP._DSM due to previous error (AE_NOT_FOUND) (20210331/psparse-529)
[   15.002195] ACPI BIOS Error (bug): Could not resolve symbol [\_SB.PCI0.PEG0.PEGP.GPS.PCGP], AE_NOT_FOUND (20210331/psargs-330)
[   15.002197] ACPI Error: Aborting method \_SB.PCI0.PEG0.PEGP.GPS due to previous error (AE_NOT_FOUND) (20210331/psparse-529)
[   15.002199] ACPI Error: Aborting method \_SB.PCI0.PEG0.PEGP._DSM due to previous error (AE_NOT_FOUND) (20210331/psparse-529)
[   15.110935] sof-audio-pci-intel-cnl 0000:00:1f.3: Firmware info: version 1:7:0-47d07
[   15.110938] sof-audio-pci-intel-cnl 0000:00:1f.3: Firmware: ABI 3:18:1 Kernel ABI 3:18:0
[   15.196865] sof-audio-pci-intel-cnl 0000:00:1f.3: Topology: ABI 3:18:1 Kernel ABI 3:18:0
[   15.204761] ACPI BIOS Error (bug): Could not resolve symbol [\_SB.PCI0.PEG0.PEGP.GPS.PCGP], AE_NOT_FOUND (20210331/psargs-330)
[   15.204768] ACPI Error: Aborting method \_SB.PCI0.PEG0.PEGP.GPS due to previous error (AE_NOT_FOUND) (20210331/psparse-529)
[   15.204868] ACPI Error: Aborting method \_SB.PCI0.PEG0.PEGP._DSM due to previous error (AE_NOT_FOUND) (20210331/psparse-529)
[   15.213115] sof-audio-pci-intel-cnl 0000:00:1f.3: ASoC: Parent card not yet available, widget card binding deferred
[   15.616226] input: sof-soundwire Headset Jack as /devices/pci0000:00/0000:00:1f.3/sof_sdw/sound/card2/input36
[   15.616266] input: sof-soundwire HDMI/DP,pcm=5 as /devices/pci0000:00/0000:00:1f.3/sof_sdw/sound/card2/input37
[   15.616299] input: sof-soundwire HDMI/DP,pcm=6 as /devices/pci0000:00/0000:00:1f.3/sof_sdw/sound/card2/input38
[   15.616330] input: sof-soundwire HDMI/DP,pcm=7 as /devices/pci0000:00/0000:00:1f.3/sof_sdw/sound/card2/input39
[   15.894115] ucsi_acpi USBC000:00: unknown error 0
```
