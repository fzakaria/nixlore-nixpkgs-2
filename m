From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: deluge gtk fails at runtime on master
Date: Sat, 30 Jul 2022 00:49:53 +0000
Message-ID: <183865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183865
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Yet another python fuckup

### Steps To Reproduce
Steps to reproduce the behavior:
```
$ $(nix-build https://github.com/nixos/nixpkgs/archive/master.tar.gz -A deluge --no-out-link)/bin/deluge
Traceback (most recent call last):
  File "/nix/store/cj8hcgisa6f5bpakxlyy37p5lkj8lzvb-python3.10-deluge-2.0.5/bin/..deluge-wrapped-wrapped", line 9, in <module>
    sys.exit(start_ui())
  File "/nix/store/cj8hcgisa6f5bpakxlyy37p5lkj8lzvb-python3.10-deluge-2.0.5/lib/python3.10/site-packages/deluge/ui/ui_entry.py", line 143, in start_ui
    ui.start()
  File "/nix/store/cj8hcgisa6f5bpakxlyy37p5lkj8lzvb-python3.10-deluge-2.0.5/lib/python3.10/site-packages/deluge/ui/gtk3/__init__.py", line 48, in start
    from .gtkui import GtkUI
  File "/nix/store/cj8hcgisa6f5bpakxlyy37p5lkj8lzvb-python3.10-deluge-2.0.5/lib/python3.10/site-packages/deluge/ui/gtk3/gtkui.py", line 21, in <module>
    gi.require_version('Gtk', '3.0')  # NOQA: E402
  File "/nix/store/d0m1mk1zbsjysrm1bq44087njrygnl7w-python3.10-pygobject-3.42.1/lib/python3.10/site-packages/gi/__init__.py", line 126, in require_version
    raise ValueError('Namespace %s not available' % namespace)
ValueError: Namespace Gtk not available

$ 
```
### Expected behavior
It should start a Gtk gui

### Notify maintainers

---
GitHub: https://github.com/NixOS/nixpkgs/issues/183865
