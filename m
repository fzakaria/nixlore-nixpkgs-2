From: "sshilovsky" <sshilovsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pipewire + alsa is broken
Date: Sat, 15 Oct 2022 20:20:28 +0000
Message-ID: <196191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196191
X-GitHub-Login: sshilovsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
With `pipewire.alsa.enable = true`, alsa output doesn't work.

`aplay -l` works correctly, but `pactl list cards` outputs empty list.

`mpv --ao=alsa ...` doesn't play the file, it just hangs in the beginning at `-00:00` file position:

### Steps To Reproduce
Steps to reproduce the behavior:
1. Configure `services.pipewire { enable = true; alsa.enable = true; };`
2. Try `pactl list cards` # empty output
3. Try playing a file with alsa. # hangs

### Expected behavior
`pactl list cards` shouldn't be empty; playing a file should work.

### Additional context
switching from pipewire to pulseaudio fixes the sound

### Notify maintainers

@Kranzes

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.72, NixOS, 22.05 (Quokka), 22.05.3620.e06bd4b64bb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
I've tried with `unstable` channel off, same result.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/196191
