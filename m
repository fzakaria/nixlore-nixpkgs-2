From: "aldosierra" <aldosierra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tilix open-tilix script fails to add terminal with nautilus-python
Date: Sun, 08 Oct 2023 07:45:38 +0000
Message-ID: <259724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259724
X-GitHub-Login: aldosierra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Tilix open-tilix script fails to add terminal with nautilus-python

It doesn't add open tilix function, i use "nautilus -q" to reload the nautilus and it promts this error
"  File "/etc/profiles/per-user/wolf/share/nautilus-python/extensions/open-tilix.py", line 17, in <module>
    require_version('Nautilus', '3.0')
  File "/nix/store/5di6lhp9vf2629iz4qg1i7y0avp8xrd6-python3.10-pygobject-3.44.1/lib/python3.10/site-packages/gi/__init__.py", line 117, in require_version
    raise ValueError('Namespace %s is already loaded with version %s' %
ValueError: Namespace Nautilus is already loaded with version 4.0"

So i go to the file /nix/store/<checksum>-tilix-1.9.5/share/nautilus-python/extensions/open-tilix.py, in that file it requires gtk 3.0 and nautilus 3.0 wich is wrong because it should use 4.0 in both cases.

This
``` python
require_version('Gtk', '3.0')
require_version('Nautilus', '3.0')
```
To this
``` python
require_version('Gtk', '4.0')
require_version('Nautilus', '4.0')
```
I

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add gnome.nautilus-python to nixos config
2. Rebuild and switch
3. Open nautilus and do right click to open menu

Steps to reproduce error message:
1. Open terminal
2. Type "nautilus -q"

### Expected behavior
Add open in Tilix in nautilus menu.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.55, NixOS, 23.05 (Stoat), 23.05.4076.8a4c17493e5c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/259724
