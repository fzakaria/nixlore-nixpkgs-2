From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?GNOME_Tweaks_=E2=80=9CSuspend_when_lid_is_closed=E2=80=9D_broke?= =?utf-8?q?n?=
Date: Sat, 28 Aug 2021 21:52:46 +0000
Message-ID: <136066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136066
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When the option is toggled, Tweaks log the following error on startup:
```Python traceback
Traceback (most recent call last):
  File "/nix/store/mf2vgpvgylvhy1jiz8rw56bz7b6dy4kg-gnome-tweaks-40.0/libexec/.gnome-tweak-tool-lid-inhibitor-wrapped", line 5, in <module>
    import gi
ModuleNotFoundError: No module named 'gi'
```
### Steps To Reproduce
1. Open _GNOME Tweaks_
2. In _General_ tab, toggle _Suspend when lid is closed_

### Expected behaviour
It should prevent laptop suspension.

### Additional context
The binary needs a python wrapper.

Additionally, the setting creates `~/.config/autostart/ignore-lid-switch-tweak.desktop` which contains a store path, which might break on garbage collection.

### Notify maintainers
cc @NixOS/gnome

---
GitHub: https://github.com/NixOS/nixpkgs/issues/136066
