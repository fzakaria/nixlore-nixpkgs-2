From: "mixedCase" <mixedCase@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PipeWire has a libcamera-related crash if Elgato Camlink 4k is connected
Date: Wed, 13 Jul 2022 04:27:38 +0000
Message-ID: <181314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181314
X-GitHub-Login: mixedCase
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Title.

All available info is in the core dump file listed in the additional context section.

### Steps To Reproduce
Steps to reproduce the behavior:
1. In a system with PipeWire enabled, connect an Elgato Camlink 4k
2. See PipeWire's unit core dump on a libcamera function call, enter a crash loop and lose your audio
3. Despair

### Expected behavior
PipeWire should not crash, even if it means not having my camera as a whatever-pipewire-does-with-it when libcamera shits the bed.

### Additional context
Logs of core dump:
[pipewire-libcamera-error.txt](https://github.com/NixOS/nixpkgs/files/9098899/pipewire-libcamera-error.txt)

Additional camera info obtained via `v4l2-ctl -d /dev/video0 --all`:
[v4l2cam4link.txt](https://github.com/NixOS/nixpkgs/files/9098903/v4l2cam4link.txt)

### Notify maintainers
@Kranzes (pipewire -- jtojnar was privately contacted and let me know he no longer maintains PipeWire despite being on the maintainer list)
@CitadelCore (libcamera)

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.18.10, NixOS, 22.11 (Raccoon), 22.11.20220710.5f43d8b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.1`
 - channels(root): `"nixos"`
 - channels(mixedcase): `""`
 - nixpkgs: `/nix/store/a885zpv9ys2p2x7qnzqvxlsy321mclip-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/181314
