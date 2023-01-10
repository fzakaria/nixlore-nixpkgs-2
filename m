From: "jhol" <jhol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xdot won't start in NixOS 22.11 due to a Gtk error.
Date: Tue, 10 Jan 2023 19:48:15 +0000
Message-ID: <210085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210085
X-GitHub-Login: jhol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
xdot won't start in NixOS 22.11 due to a Gtk error.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install `xdot`
2. Run `xdot` from the command line.
3. The following error is printed:
```
Traceback (most recent call last):
  File "/nix/store/g4qqqfqbg0qcl6lbsm8gk5ly8dfml6xy-python3.10-xdot-1.2/bin/...xdot-wrapped-wrapped-wrapped", line 6, in <module>
    from xdot.__main__ import main
  File "/nix/store/g4qqqfqbg0qcl6lbsm8gk5ly8dfml6xy-python3.10-xdot-1.2/lib/python3.10/site-packages/xdot/__init__.py", line 26, in <module>
    from . import ui
  File "/nix/store/g4qqqfqbg0qcl6lbsm8gk5ly8dfml6xy-python3.10-xdot-1.2/lib/python3.10/site-packages/xdot/ui/__init__.py", line 3, in <module>
    from .window import DotWidget, DotWindow
  File "/nix/store/g4qqqfqbg0qcl6lbsm8gk5ly8dfml6xy-python3.10-xdot-1.2/lib/python3.10/site-packages/xdot/ui/window.py", line 26, in <module>
    gi.require_version('Gtk', '3.0')
  File "/nix/store/f51mn8gdyk3hazf66sb71ij5k4zjgfi4-python3.10-pygobject-3.42.2/lib/python3.10/site-packages/gi/__init__.py", line 126, in require_version
    raise ValueError('Namespace %s not available' % namespace)
ValueError: Namespace Gtk not available
```
### Expected behavior
The xdot window would appear.

### Notify maintainers
@dotlambda

### Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.86, NixOS, 22.11 (Raccoon), 22.11.20230108.8c54d84`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/210085
