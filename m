From: "heph2" <heph2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Steam Unpack runtime failed
Date: Thu, 28 Jul 2022 13:19:10 +0000
Message-ID: <183315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183315
X-GitHub-Login: heph2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Can't start Steam from Wayland/Sway. Complains about Unpack runtime failed and running out of disk space.
```
steam
steam.sh[1728]: Running Steam on nixos 22.05 64-bit 
steam.sh[1728]: STEAM_RUNTIME is enabled automatically
steam.sh[1728]: Unpack runtime failed, error code 1
steam.sh[1728]: Error: Couldn't set up the Steam Runtime. Are you running low on disk space?
Continuing...
steam.sh[1728]: Error: You are missing the following 32-bit libraries, and Steam may not run:
libc.so.6
steam.sh[1728]: Can't find 'steam-runtime-check-requirements', continuing anyway
/home/heph/.local/share/Steam/steam.sh: line 794:  1838 Segmentation fault      "$STEAMROOT/$STEAMEXEPATH" "$@"
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable steam using `programs.steam.enable = true;`
2. Being on Wayland/Sway
3. Start Steam

### Expected behavior
Start steam without issues.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[heph@nixos:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: "x86_64-linux"
 - host os: Linux 5.16.11, NixOS, 22.05 (Quokka), 22.05.20220505.1340ce7
 - multi-user?: yes
 - sandbox: yes
 - version: nix-env (Nix) 2.5.1
 - channels(heph): "nixos-unstable-22.11pre389369.0ea7a8f1b93"
 - channels(root): "nixos-22.05, nixos-hardware"
 - nixpkgs: /nix/store/x5b6wj61b3p9b1b63xyn4gynpndhkhc3-i83kgqz05nic2pmjd2y1s8scnb6p988w-source
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/183315
