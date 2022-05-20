From: "byrongibson" <byrongibson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Lutris fix
Date: Fri, 20 May 2022 06:29:06 +0000
Message-ID: <173712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173712
X-GitHub-Login: byrongibson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Lutris needs [this fix](https://github.com/lutris/lutris/commit/072e72a4aefd91101b79dd05d8ce9f100a4b6b0c) applied.  (Edit: or maybe better to just update to latest Lutris version 9.10 which includes the fix?).  Without it, programs can sometimes hang while launching.

This is not a NixOS-specific bug, see discussions of it on other distro's here:

1.  https://www.reddit.com/r/Lutris/comments/t6fbxl/cant_launch_any_titles_with_lutris_python_error/
2.  https://forums.lutris.net/t/all-games-hang-on-launching/14754/4
3.  https://forums.lutris.net/t/lutris-doesnt-run-anything/15179/4

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install and open Lutris
2. Select a program and click the Play button
3. The "Play" button is replaced with "Launching" button, but the program hangs here, no program opens, and the "Launching" button remains indefinitely.

### Expected behavior

Click "Play" button and the program opens.

### Screenshots

See links in Description section above.

### Additional context

[A simple 1-line fix.](https://github.com/lutris/lutris/commit/072e72a4aefd91101b79dd05d8ce9f100a4b6b0c)

### Notify maintainers

@chiiruno

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"

 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.26, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11.336386.bacbfd713b4"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/173712
