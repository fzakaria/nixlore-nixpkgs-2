From: "astrojhgu" <astrojhgu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gnome Screen Autorotate not working after a recent upgrade
Date: Wed, 30 Mar 2022 16:33:12 +0000
Message-ID: <166438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166438
X-GitHub-Login: astrojhgu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.
Gnome Screen Autorotate not work.
by using `journalctl -f`, some error message can be seen (see below)

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install and enable `nixos.gnomeExtensions.screen-autorotate`
2. rotate laptop in real world
3. The screen does not rotate accordingly.

### Expected behavior
A clear and concise description of what you expected to happen.

The screen should be auto rotated according to the orientation of the laptop in the real world.

### Screenshots
If applicable, add screenshots to help explain your problem.
Following is a piece of message related, shown by `journalctl -f`
```
Mar 31 00:29:42 x1yoga .gnome-shell-wr[1753]: Rotate screen to left-up
Mar 31 00:29:42 x1yoga gjs[126321]: cannot register existing type 'GCancellable'
Mar 31 00:29:42 x1yoga gjs[126321]: cannot add private field to invalid (non-instantiatable) type '<invalid>'
Mar 31 00:29:42 x1yoga gjs[126321]: g_once_init_leave: assertion 'result != 0' failed
Mar 31 00:29:44 x1yoga .gnome-shell-wr[1753]: Rotate screen to normal
Mar 31 00:29:44 x1yoga gjs[126335]: cannot register existing type 'GCancellable'
Mar 31 00:29:44 x1yoga gjs[126335]: cannot add private field to invalid (non-instantiatable) type '<invalid>'
Mar 31 00:29:44 x1yoga gjs[126335]: g_once_init_leave: assertion 'result != 0' failed
Mar 31 00:29:46 x1yoga .gnome-shell-wr[1753]: Rotate screen to right-up
Mar 31 00:29:46 x1yoga gjs[126349]: cannot register existing type 'GCancellable'
Mar 31 00:29:46 x1yoga gjs[126349]: cannot add private field to invalid (non-instantiatable) type '<invalid>'
Mar 31 00:29:46 x1yoga gjs[126349]: g_once_init_leave: assertion 'result != 0' failed
Mar 31 00:29:48 x1yoga .gnome-shell-wr[1753]: Rotate screen to normal
Mar 31 00:29:48 x1yoga gjs[126362]: cannot register existing type 'GCancellable'
Mar 31 00:29:48 x1yoga gjs[126362]: cannot add private field to invalid (non-instantiatable) type '<invalid>'
Mar 31 00:29:48 x1yoga gjs[126362]: g_once_init_leave: assertion 'result != 0' failed
```
### Additional context
Add any other context about the problem here.

This abnormal condition happens since the latest upgrade.

### Notify maintainers

@piegamesde

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.29, NixOS, 22.05 (Quokka), 22.05pre364329.ce8cbe3c01f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/166438
