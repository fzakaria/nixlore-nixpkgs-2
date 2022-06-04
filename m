From: "pgarrison" <pgarrison@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zoom-us does not scale window properly (sway)
Date: Sat, 04 Jun 2022 10:11:37 +0000
Message-ID: <176218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176218
X-GitHub-Login: pgarrison
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
On sway, Zoom windows are scaled so that the controls are offscreen, making the application unusable. See screenshots below.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `$ NIXPKGS_ALLOW_UNFREE=1 nix-shell -p zoom-us pulseaudio-ctl --run zoom-us`

### Expected behavior
The application should fit inside its window

### Screenshots

![06-04-2022_02-34-40](https://user-images.githubusercontent.com/5379348/171994718-bce5ddab-cd52-4279-a467-e0f81182a087.jpg)
![06-04-2022_02-34-26](https://user-images.githubusercontent.com/5379348/171994720-69d6da84-0193-43db-93d0-ddc0ff39661b.jpg)

### Additional context
[Full log here](https://gist.github.com/pgarrison/5fd7831fd14e4c38afd53d2419448e31)

For my hidpi screen I usually run at 1.5x scale, but the problem persists even at 1x scale (`wlr-randr --output eDP-1 --scale 1`). 

Enabling `xwayland` does not change the behavior

### Notify maintainers
@danbst @tadfisher @doronbehar 

### Metadata

```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.43, NixOS, 22.11 (Raccoon), 22.11.20220603.236cc29`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/176218
