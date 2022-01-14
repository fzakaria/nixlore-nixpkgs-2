From: "X9VoiD" <X9VoiD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pipewire: filter-chain: hang when specifying any filter link
Date: Fri, 14 Jan 2022 22:46:18 +0000
Message-ID: <155051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155051
X-GitHub-Login: X9VoiD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Pipewire server hangs when any amount of link is specified in filter-chain.

This bug is also reported [upstream](https://gitlab.freedesktop.org/pipewire/pipewire/-/issues/1950) just in case.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Import this [pipewire.nix](https://github.com/NixOS/nixpkgs/files/7873640/pipewire.zip) (uploaded as zip since Github doesn't allow nix) to `configuration.nix`
2. `sudo nixos-rebuild switch`
3. Reboot, relogin, or `systemctl --user restart pipewire`

The bug doesn't happen when doing something like this: [pipewire.nix](https://github.com/NixOS/nixpkgs/files/7873651/pipewire.zip)

### Expected behavior
Pipewire should lower the output volume by around -16db when using "Filter Sink" as output device. (for this minimal `pipewire.nix`. My nix where I found the bug specifies a lot more links to describe a chain of parametric EQs)

### Additional context
As long as any amount of `"links"` is defined, pipewire will hang and consume 100% CPU time.

### Notify maintainers
@jtojnar 
@Kranzes 
@jansol 

### Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.12, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11.335037.e67c94a1adb"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/155051
