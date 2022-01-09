From: "akho" <akho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: shotcut: GLib-GIO-ERROR: Settings schema 'org.gtk.Settings.ColorChooser' is not installed
Date: Sun, 09 Jan 2022 15:26:14 +0000
Message-ID: <154150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154150
X-GitHub-Login: akho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Shotcut crashes when opening color chooser dialogs.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open Shotcut
2. Try to open a color chooser (e.g., in a text frame)
3. Shotcut crashes with
```
(shotcut:319447): GLib-GIO-ERROR **: 17:30:56.289: Settings schema 'org.gtk.Settings.ColorChooser' is not installed
fish: Job 1, 'shotcut' terminated by signal SIGTRAP (Trace or breakpoint trap)
```
### Expected behavior
No crash

### Additional context
The package is missing `wrapGAppsHook`. A bit strange that it’s required, given that shotcut is a Qt application, but adding the right folder to `XDG_DATA_DIRS` helps as a workaround.

### Notify maintainers

@goibhniu @woffs @peti

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.89, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5.0pre20211206_d1aaa7e`
 - channels(root): `"nixos-21.11.335072.36480448d47, nixos-hardware"`
 - channels(akho): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/154150
