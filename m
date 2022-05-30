From: "notfed" <notfed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: QEMU package is missing support for JACK
Date: Mon, 30 May 2022 00:29:02 +0000
Message-ID: <175378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175378
X-GitHub-Login: notfed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The Nixpkgs QEMU package is missing support for JACK. QEMU supports it [1][2], so I think we just need to compile qemu with the right flags (e.g., [3]).  At best, this should be a simpler matter of tweaking audio-drv-list [4], and maybe adding a libjack.so dependency, but I may be oversimplifying.

I would be more than happy to do this by myself, if someone can give me clear instructions on how to build/test Nixpkgs. ("Where's the Makefile?" I'm new to Nixpkgs dev. Reading the official docs feels like yak shaving and I don't know which docs are relevant here. Actually, I did it once last year but can't remember.)

The reason I want this:

1) Crackly audio. I currently have sound working with `-audiodev pa,id=hda,server=unix:/run/user/1000/pulse/native,out.buffer-length=512,timer-period=1000 -device ich9-intel-hda -device hda-duplex,audiodev=hda`, which means I'm using PulseAudio. And to be clear, I don't have PulseAudio installed, I have PipeWire installed, but PipeWire has a compatibility layer which handles both PulseAudio and JACK. Anyway, the sound is currently poppy/crackly. There are anecdotes that the JACK interface is a lot better about this.

2) Libvirt issues. I can't figure out how to get audio to work at all with libvirt, so have had to resort to a qemu-system-x86_64 script (and there are cons to doing this). Specifically, the issue I'm running into is: when I try to port my audio args (given above) to libvirt, it silently fails. I'm assuming this is due to its being run as a service (qemu-libvirt), and I'm not sure which "pulse/native" socket to point this user to. And, since the JACK audiodev doesn't require a socket file, I'm hoping to avoid this dilemma. I'm not a PulseAudio or libvirt or QEMU expert so am surely something on this bullet point.

[1] https://www.kraxel.org/blog/2020/01/qemu-sound-audiodev/
[2] https://forum.level1techs.com/t/qemu-native-jack-audio-support/156494
[3] https://bugs.archlinux.org/task/68112
[4] https://github.com/NixOS/nixpkgs/blob/nixos-21.11/pkgs/applications/virtualization/qemu/default.nix#L179

### Steps To Reproduce

Run qemu with:

```
  -audiodev jack,id=ad0 \
  -device ich9-intel-hda \
  -device hda-duplex,audiodev=ad0
```

### Expected behavior
A vm is created, and has sound.
### Actual behavior: 

```
audio: Unknown audio driver `jack'
```

### Notify maintainers
@edolstra 
@alyssais

---
GitHub: https://github.com/NixOS/nixpkgs/issues/175378
