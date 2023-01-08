From: "asd-noor" <asd-noor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PlasmaHUD not working (missing Gtk namespace)
Date: Sun, 08 Jan 2023 20:53:35 +0000
Message-ID: <209750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209750
X-GitHub-Login: asd-noor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Plasma HUD is not working due to missing Gtk namespace. I'm using nixos-unstable channel.

### Steps To Reproduce
Steps to reproduce the behavior:
1.  Install `pkgs.plasma-hud` by modifying `/etc/nixos/configurations.nix`.

### Expected behavior
PlasmaHUD should trigger `rofi` to filter and select an option, then execute it.

### Additional context
If I run `plasma-hud` from CLI, it shows
```console
[user@system:~]$ plasma-hud
Traceback (most recent call last):
  File "/nix/store/5x7ydziw4b3m4fxs6hnqkic3la5jr989-plasma-hud-19.10.1/bin/.plasma-hud-wrapped", line 5, in <module>
    gi.require_version("Gtk", "3.0")
  File "/nix/store/1psjx5nf2gglgd59cjrnqkqpxyy5qy9p-python3.10-pygobject-3.42.2/lib/python3.10/site-packages/gi/__init__.py", line 126, in require_version
    raise ValueError('Namespace %s not available' % namespace)
ValueError: Namespace Gtk not available
```
### Notify maintainers
@pasqui23

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.3, NixOS, 23.05 (Stoat), 23.05pre440068.a518c771485`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/209750
