From: "DCsunset" <DCsunset@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: skanlite: app crashes when saving the scanned image
Date: Wed, 15 Feb 2023 00:00:21 +0000
Message-ID: <216400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216400
X-GitHub-Login: DCsunset
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After scanning an image in skanlite, the app crashes when trying to save the image. The error message is:
```
(skanlite:30500): GLib-GIO-ERROR **: 22:28:33.831: No GSettings schemas are installed on the system
zsh: trace trap (core dumped)  skanlite
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Scan an image (either using a scanner or webcam)
2. Try to save the image
3. It crashes

### Expected behavior
A dialog should pop up to select the path to save the image.

### Additional context

* Using startx and qtile as the window manager
* I've submitted a PR to fix this issue (see https://github.com/NixOS/nixpkgs/pull/215434)

### Notify maintainers

@polendri

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - System: `"x86_64-linux"`
 - host os: `Linux 6.1.10, NixOS, 23.05 (Stoat), 23.05pre452326.fab09085df1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.2`
 - channels(root): `"nixos, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/216400
