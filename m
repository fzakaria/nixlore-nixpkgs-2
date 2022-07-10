From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PipeWire doesn't load correct default configuration
Date: Sun, 10 Jul 2022 12:45:36 +0000
Message-ID: <180983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180983
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
This issue is probably hardware dependent, so I'll say what's wrong on my end.

On my laptop, there is an audio option (from `alsamixer`) called Auto-Mute that should be `Disabled`.

If I use PulseAudio, it's `Disabled`.
If I use PipeWire with a system that isn't NixOS (tested Fedora and EndeavourOS, both from live USB), it's `Disabled`.
If I use PipeWire with NixOS, it's `Enabled`, on every boot, even if I change it (as a workaround I can launch a command on every boot to disable it, but I shouldn't have to do it).

I thought it was a problem with PipeWire, but seeing that the other two OSes have the correct behavior, it's probably a NixOS problem.

### Steps To Reproduce
Steps to reproduce the behavior (on my end, because other cards might actually want Auto-Mute `Enabled`):
1. [Enable PipeWire](https://nixos.wiki/wiki/PipeWire#Enabling_PipeWire);
2. Open `alsamixer`;
3. Select the relevant sound card (F6);
4. Auto-Mute is `Enabled`.

### Expected behavior
On my end, Auto-Mute should be `Disabled`.

### Additional context
Here's every possible log that might be useful.

- `alsa-info` from PulseAudio+NixOS: [alsa-info-pulse.txt](https://github.com/NixOS/nixpkgs/files/9079055/alsa-info-pulse.txt)
- `alsa-info` from PipeWire+NixOS (the problematic one):  [alsa-info-pipe.txt](https://github.com/NixOS/nixpkgs/files/9079057/alsa-info-pipe.txt)
- `alsa-info` from PipeWire+Fedora [alsa-info-fedora.txt](https://github.com/NixOS/nixpkgs/files/9079058/alsa-info-fedora.txt)
- `pw-dump` from NixOS: [pw-dump.txt](https://github.com/NixOS/nixpkgs/files/9079059/pw-dump.txt)
- `pw-dump` from Fedora: [pw-dump-fedora.txt](https://github.com/NixOS/nixpkgs/files/9079060/pw-dump-fedora.txt)

Probably relevant to #102547.

### Notify maintainers
@Kranzes 

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.18.9-zen1, NixOS, 22.11 (Raccoon), 22.11pre390234.2770cc0b1e8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.1`
 - channels(root): `"nixos"`
 - channels(user): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/180983
