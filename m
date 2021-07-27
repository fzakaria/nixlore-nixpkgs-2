From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgs.kazam is broken
Date: Tue, 27 Jul 2021 10:40:35 +0000
Message-ID: <131667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131667
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Running the package `pkgs.kazam` after installation does not work. It results in an error instead of starting the app.

### Steps To Reproduce
Steps to reproduce the behavior:
```sh
$ nix-shell -p kazam --run kazam
/nix/store/ykm762gbhy3g84sf5wam8j4r74k30b70-kazam-1.4.5/bin/..kazam-wrapped-wrapped:33: PyGIWarning: Gtk was imported without specifying a version first. Use gi.require_version('Gtk', '4.0') before import to ensure that the right version gets loaded.
  from gi.repository import Gtk
WARNING Kazam - Failed to correctly detect operating system.
Traceback (most recent call last):
  File "/nix/store/ykm762gbhy3g84sf5wam8j4r74k30b70-kazam-1.4.5/bin/..kazam-wrapped-wrapped", line 147, in <module>
    from kazam.app import KazamApp
  File "/nix/store/ykm762gbhy3g84sf5wam8j4r74k30b70-kazam-1.4.5/lib/python3.8/site-packages/kazam/app.py", line 35, in <module>
    from kazam.backend.prefs import *
  File "/nix/store/ykm762gbhy3g84sf5wam8j4r74k30b70-kazam-1.4.5/lib/python3.8/site-packages/kazam/backend/prefs.py", line 462, in <module>
    Gdk.CursorType.TOP_LEFT_CORNER,
  File "/nix/store/dzm2misz0jjvzphbyhgmmvlmvdqn54fs-python3.8-pygobject-3.40.1/lib/python3.8/site-packages/gi/overrides/__init__.py", line 32, in __getattr__
    return getattr(self._introspection_module, name)
  File "/nix/store/dzm2misz0jjvzphbyhgmmvlmvdqn54fs-python3.8-pygobject-3.40.1/lib/python3.8/site-packages/gi/module.py", line 123, in __getattr__
    raise AttributeError("%r object has no attribute %r" % (
AttributeError: 'gi.repository.Gdk' object has no attribute 'CursorType'
```
### Expected behavior

The application should start up and work.

### Notify maintainers

@domenkozar as per `pkgs.kazam.meta.maintainers`

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.52, NixOS, 21.05.20210725.9317b77 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210707_02dd6bb`
 - channels(root): `"home-manager-21.05, nixos-21.05.650.eaba7870ffc, nixos-unstable-21.11pre293089.1c2986bbb80"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/131667
