From: "underscore-j" <underscore-j@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Mon, 31 Jan 2022 14:36:34 +0000
Message-ID: <102547.c1025805336@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-1025805336
X-GitHub-Login: underscore-j
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

EDIT: This seems to be an issue with the snd-usb-audio driver in kernel 5.16.
Pipewire hangs and cannot be killed, but is able to resume operation just fine after disconnecting the USB audio device.

==================================================================

I'm currently having issues with pipewire hanging in an uninterruptable state if my system goes into suspend while audio is playing.
journalctl shows the following:
```
Jan 29 23:49:08 horseradish pipewire[3755]: spa.alsa: front:2: snd_pcm_start: Broken pipe
Jan 29 23:49:08 horseradish pipewire[3755]: spa.alsa: front:2: snd_pcm_drop No such device
Jan 29 23:49:08 horseradish pipewire[3755]: spa.alsa: front:2: close failed: No such device
```

This happens both on stable 21.11 and on unstable, but only seems to have started about a week ago, so I'm really unsure what causes this (although I just realized that since the issue seems to be with suspend, I did recently enable tlp, which probably makes changes to the suspend process) - I would appreciate if someone could give me some pointers into what might be causing this, where to find more details and potentially where to report it.
