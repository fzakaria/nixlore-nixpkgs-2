From: "underscore-j" <underscore-j@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: snd-usb-audio fails to resume after suspend in kernel 5.16
Date: Tue, 01 Feb 2022 21:47:35 +0000
Message-ID: <157755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157755
X-GitHub-Login: underscore-j
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
snd-usb-audio fails with "resume error -22" after suspend, causing pipewire and pulseaudio to hang until the USB device is removed. It works fine after reconnecting.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Have a USB sound card using this driver and use kernel 5.16 (latest).
2. Suspend the system, then resume.
3. Try playing music, opening pavucontrol, etc. This will not work (pavucontrol will show a "waiting for pulseaudio" message, playing music from youtube is stuck loading, pulsemixer doesn't have any visible behaviour and seems to hang)
4. Disconnect USB sound card (optionally reconnect).
5. Try playing music/ opening pavucontrol again. It should now work as expected.

### Expected behavior
Audio should continue working after suspend, not causing pulseaudio/pipewire to hang.

### Additional context
This seems like a bug in the upstream kernel, at least I have found reports of the same problem with arch (https://bbs.archlinux.org/viewtopic.php?id=273469).
However, the kernel bugzilla explicitly asks to report bugs to the distribution first.

The exact journalctl message is
```console
Feb 01 11:03:16 horseradish kernel: snd-usb-audio 5-2.6:1.0: resume error -22
```

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.17, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"home-manager-21.11, nixos-21.11.335665.0f316e4d72d, nixos-master, nixos-stable-21.11.335665.0f316e4d72d, nixos-unstable-22.05pre350017.efeefb2af14"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/157755
