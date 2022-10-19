From: "luochen1990" <luochen1990@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [snapper-gui] ValueError: Namespace Gtk not available
Date: Wed, 19 Oct 2022 15:46:12 +0000
Message-ID: <196778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196778
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

snapper-gui  not works on kde-plasma: `ValueError: Namespace Gtk not available`

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-shell -p snapper-gui --command snapper-gui`

### Expected behavior

The application startup normally.

### Screenshots
```
$ snapper-gui
Traceback (most recent call last):
File "/nix/store/s9v70c6srg9qw9yx35pnnll2w1fv0011-snapper-gui-2020-10-20/bin/..snapper-gui-wrapped-wrapped", line 6, in <module>
from snappergui.application import start_ui
File "/nix/store/s9v70c6srg9qw9yx35pnnll2w1fv0011-snapper-gui-2020-10-20/lib/python3.10/site-packages/snappergui/__init__.py", line 4, in <module>
gi.require_version("Gtk", "3.0")
File "/nix/store/g8c79yyi962wgsg9vnfkbvf5b1y25fyk-python3.10-pygobject-3.42.2/lib/python3.10/site-packages/gi/__init__.py", line 126, in require_version
raise ValueError('Namespace %s not available' % namespace)
ValueError: Namespace Gtk not available
```
### Additional context
```
    "nixpkgs": {
      "locked": {
        "lastModified": 1665580254,
        "narHash": "sha256-hO61XPkp1Hphl4HGNzj1VvDH5URt7LI6LaY/385Eul4=",
        "owner": "NixOS",
        "repo": "nixpkgs",
        "rev": "f634d427b0224a5f531ea5aa10c3960ba6ec5f0f",
        "type": "github"
      },
      "original": {
        "owner": "NixOS",
        "ref": "nixos-unstable",
        "repo": "nixpkgs",
        "type": "github"
      }
    },

```
### Notify maintainers

@alesya-h

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"

- system: `"x86_64-linux"`
- host os: `Linux 5.19.12-zen1, NixOS, 22.11 (Raccoon), 22.11.20221012.f634d42`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.11.0`
- nixpkgs: `/nix/store/4lbmf3pbrsb0a5l4713mal64w8hp6na9-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/196778
