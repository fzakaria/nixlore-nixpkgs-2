From: "Keksgesicht" <Keksgesicht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: TZDIR is not set when starting processes in KDE Plasma
Date: Thu, 10 Aug 2023 13:53:44 +0000
Message-ID: <248358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248358
X-GitHub-Login: Keksgesicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Process started by kwin_wayland (not plasmashell) have not set TZDIR.
When using the kickoff menu or the command line Kalendar shows normal behavior.
![image](https://github.com/NixOS/nixpkgs/assets/32649612/cd907eec-db89-4fe0-a855-90f2af4c60aa)

First started by overview effect or shortcut.
Second started kickoff menu or konsole.
```sh
[user@system:~]$ cat /proc/$(pidof kalendar)/environ | tr '\0' '\n' | grep TZ
[user@system:~]$ cat /proc/$(pidof kalendar)/environ | tr '\0' '\n' | grep TZ
TZDIR=/etc/zoneinfo
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. define a khotkey (Shortcut) for kalendar
2. use this hotkey or start kalendar through KRunner in overview effect
3. Kalendar thinks it is 24 hours in the future, but renders line at 22 hours in the future.

### Expected behavior
Kalendar shows my events and correct day

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/32649612/2e461e10-52ad-405a-ac2b-d445b165e91f)

### Additional context
The digital clock widget has another problem, but here some of my findings with similar problems
https://github.com/NixOS/nixpkgs/issues/143272
https://bugs.kde.org/show_bug.cgi?id=400451

My current workaround is to run `ln -s /etc/zoneinfo usr/share/zoneinfo` manually during my install process.
https://invent.kde.org/plasma/plasma-workspace/-/blob/4df78f841cc16a61d862b5b183e773e9f66436b8/ktimezoned/ktimezoned.cpp#L124
https://github.com/NixOS/nixpkgs/blob/master/pkgs/desktops/plasma-5/plasma-desktop/tzdir.patch

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
- host os: `Linux 6.1.42, NixOS, 23.05 (Stoat), 23.05.2478.bd836ac5e5a7`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.13.3`
- nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/248358
