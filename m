From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: plasma5 powerdevil: power management kcm broken
Date: Mon, 30 Nov 2020 13:38:32 +0000
Message-ID: <105453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105453
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Cannot adjust brightness in "Energy saving" KCM because it errors saying it could not be loaded because the power management service is not running.

And indeed, it failed to start:
```
$ journalctl -xb | grep powerdev
Nov 30 14:31:05 fr-laptop systemd[1241]: Not generating service for XDG autostart app-powerdevil-autostart.service, only Type=Application is supported.
Nov 30 14:31:21 fr-laptop systemd[1473]: Not generating service for XDG autostart app-powerdevil-autostart.service, only Type=Application is supported.
Nov 30 14:31:30 fr-laptop xsession[1639]: powerdevil: "The shared library was not found."
Nov 30 14:31:30 fr-laptop xsession[1639]: powerdevil: KDE Power Management System init failed!
Nov 30 14:31:30 fr-laptop dbus-daemon[651]: [system] Activating service name='org.kde.powerdevil.discretegpuhelper' requested by ':1.36' (uid=1000 pid=1639 comm="/nix/store/gy01blsvn2z4cgc7m1450z5xcfkprv5g-powerd" label="kernel") (using servicehelper)
Nov 30 14:31:30 fr-laptop org.kde.powerdevil.discretegpuhelper[1695]: QDBusArgument: read from a write-only object
Nov 30 14:31:30 fr-laptop org.kde.powerdevil.discretegpuhelper[1695]: QDBusArgument: read from a write-only object
Nov 30 14:31:30 fr-laptop org.kde.powerdevil.discretegpuhelper[1695]: QDBusArgument: read from a write-only object
Nov 30 14:31:30 fr-laptop dbus-daemon[651]: [system] Successfully activated service 'org.kde.powerdevil.discretegpuhelper'
Nov 30 14:31:30 fr-laptop xsession[1639]: powerdevil: org.kde.powerdevil.discretegpuhelper.hasdualgpu failed
Nov 30 14:31:30 fr-laptop xsession[1639]: powerdevil: "DBus Backend error: could not contact the helper. Connection error: No such method 'performAction' in interface 'org.kde.kf5auth' at object path '/' (signature 'sayay'). Message error: "
Nov 30 14:31:30 fr-laptop xsession[1546]: org.kde.plasma.session: Starting autostart service  "/run/current-system/sw/etc/xdg/autostart/powerdevil.desktop" ("/nix/store/mpnp0rq6addxjpmx1fvppnrd72zflaim-powerdevil-5.18.5/libexec/org_kde_powerdevil")
```
**Expected behavior**
A clear and concise description of what you expected to happen.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Notify maintainers**

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
21.03.20201124.6f0c009
github:nixos/nixpkgs/6f0c00907bbd81b47052eef59f7b284926a77289
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: powerdevil 
# a list of nixos modules affected by the problem
module: plasma5
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/105453
