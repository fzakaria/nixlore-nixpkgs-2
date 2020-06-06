From: "d4g" <d4g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pitivi crashes with gtk errors on startup
Date: Sat, 06 Jun 2020 19:40:11 +0000
Message-ID: <89691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89691
X-GitHub-Login: d4g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
pitivi crashes with gtk errors on startup.

**To Reproduce**
Steps to reproduce the behavior:
1. type `pitivi` in terminal and press enter
2. Read the error message:
```
Gdk-Message: 21:35:28.686: Unable to load fleur from the cursor theme
Traceback (most recent call last):
  File "/nix/store/lg69if6n2hlcym9gf7pdvq90r23ws65z-python3.7-matplotlib-3.2.1/lib/python3.7/site-packages/matplotlib/backends/backend_gtk3.py", line 41, in <module>
    cursors.MOVE:          Gdk.Cursor.new(Gdk.CursorType.FLEUR),
TypeError: constructor returned NULL

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/dhgbamhqpil80yav4sl62wvsp3g54ik2-pitivi-0.999/bin/..pitivi-wrapped-wrapped", line 169, in <module>
    _run_pitivi()
  File "/nix/store/dhgbamhqpil80yav4sl62wvsp3g54ik2-pitivi-0.999/bin/..pitivi-wrapped-wrapped", line 146, in _run_pitivi
    from pitivi import application
  File "/nix/store/dhgbamhqpil80yav4sl62wvsp3g54ik2-pitivi-0.999/lib/pitivi/python/pitivi/application.py", line 34, in <module>
    from pitivi.mainwindow import MainWindow
  File "/nix/store/dhgbamhqpil80yav4sl62wvsp3g54ik2-pitivi-0.999/lib/pitivi/python/pitivi/mainwindow.py", line 47, in <module>
    from pitivi.timeline.timeline import TimelineContainer
  File "/nix/store/dhgbamhqpil80yav4sl62wvsp3g54ik2-pitivi-0.999/lib/pitivi/python/pitivi/timeline/timeline.py", line 35, in <module>
    from pitivi.timeline.elements import Clip
  File "/nix/store/dhgbamhqpil80yav4sl62wvsp3g54ik2-pitivi-0.999/lib/pitivi/python/pitivi/timeline/elements.py", line 31, in <module>
    from matplotlib.backends.backend_gtk3cairo import FigureCanvasGTK3Cairo as FigureCanvas
  File "/nix/store/lg69if6n2hlcym9gf7pdvq90r23ws65z-python3.7-matplotlib-3.2.1/lib/python3.7/site-packages/matplotlib/backends/backend_gtk3cairo.py", line 6, in <module>
    from . import backend_cairo, backend_gtk3
  File "/nix/store/lg69if6n2hlcym9gf7pdvq90r23ws65z-python3.7-matplotlib-3.2.1/lib/python3.7/site-packages/matplotlib/backends/backend_gtk3.py", line 50, in <module>
    raise ImportError(exc)
ImportError: constructor returned NULL

```
**Additional context**
This happens at least on wayland/sway.

**Notify maintainers**
@OmnipotentEntity as he did the last change to the packet and no maintainer is defined.

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 5.6.15, NixOS, 20.09pre228204.467ce5a9f45 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.5`
 - channels(root): `"nixos-20.09pre228204.467ce5a9f45"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
pkgs.pitivi
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/89691
