From: "cyclic-pentane" <cyclic-pentane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PulseAudio sound does not work in Electron apps
Date: Mon, 07 Feb 2022 13:49:35 +0000
Message-ID: <158474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158474
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Sound does not seem to work in Electron apps (for instance Element and FreeTube) with PulseAudio. The rest of the application works fine, but when they should normally play sound, the application stays mute and also doesn't show up in pavucontrol.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install a NixOS system with FreeTube and `sound.enable = true` and `hardware.pulseaudio.enable = true;`
2. Open FreeTube and try to play a video with sound

### Expected behavior
There should be sound

### Logs
This is the stdout of FreeTube when I try to play a video with sound:
```console
ALSA lib pcm.c:2576:(snd_pcm_open_conf) Unknown field libs
[1137736:0207/144459.635623:ERROR:alsa_util.cc(204)] PcmOpen: default,Invalid argument
ALSA lib pcm.c:2576:(snd_pcm_open_conf) Unknown field libs
[1137736:0207/144459.635699:ERROR:alsa_util.cc(204)] PcmOpen: plug:default,Invalid argument
```
### Additional context
The problem occurs on nixos-unstable. I've tried to `git bisect` the bug, but I got stuck because `nixos-rebuild` had to build too many packages from scratch. So far, I've narrowed it down to bb141a865f62f9b1b00a954225c0c3eb7a500e43 (last known good commit) to a45818989adb69966bbaa992b9b0d1c743d4726e (first known bad commit).

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
alexandra@thermidor ~> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.16.4, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.6.0`
 - channels(root): `"nixos"`
 - channels(alexandra): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/158474
