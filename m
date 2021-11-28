From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild switch` crashes/quits DE/WM
Date: Sun, 28 Nov 2021 20:10:14 +0000
Message-ID: <146727.c981144131@nixpkgs.nixlore.dev>
In-Reply-To: <146727@nixpkgs.nixlore.dev>
References: <146727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146727#issuecomment-981144131
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One thing I am wondering is what the exact conditions are to trigger this issue.

The relevant socket units have to change between the old and new revision / NixOS generation.

> We've been running this change on close to 70 different system configurations deployed to a couple of hundred devices that are headless, using i3, or a full KDE environment and nothing ever happened.

Strange. Was that on `nixos-unstable` and two Nixpkgs revisions that differ significantly enough so that many units get restarted?

> Does anyone have the switch-to-configuration output for an affected system?

~~TODO: I'll have to grab my logs later and put them into a Gist.~~
**Update: Here are my personal logs from testing on a secondary system with Sway:** https://gist.github.com/primeos/604b516a843dfcadc2e816b02a271e7e (only `BAD-REVISION-1 -> GOOD-REVISION-1` was fine)

The following additional units got:
- Stopped: `dbus.service', 'systemd-journald.service', 'wpa_supplicant.service'`
- Restarted: `cups.socket', 'dbus.socket', 'fstrim.timer', 'libvirtd-admin.socket', 'libvirtd-ro.socket', 'libvirtd.socket', 'nix-daemon.socket', 'pcscd.socket', 'systemd-coredump.socket', 'systemd-journald-audit.socket', 'systemd-journald-dev-log.socket', 'systemd-journald.socket', 'systemd-rfkill.socket', 'systemd-tmpfiles-clean.timer', 'systemd-udevd-control.socket', 'systemd-udevd-kernel.socket', 'virtlockd.socket', 'virtlogd.socket'`
**Edit: I expected more but if my allowlist changes are correct it might just be due to `dbus.service` (I'm quite surprised that only dbus, systemd-journald, and wpa_supplicant were restarted).

> If not there's not really a lot I can do because I am unable to reproduce this.

Should at least be consistently reproducible with Sway.

> Edit the systemd-logind assumption from discourse seems to be wrong. When I change my logind unit, no logind and hence no i3 is restarted:

Not sure if there's just one or multiple causes but I've seen e.g. D-Bus restarted which seems very problematic to me.

PS: Sorry if my replies are a bit direct, I just have to keep it short due to time constraints.

Edit: I've also got the following at the end of `nixos-rebuild switch`:
```
org.freedesktop.DBus.Error.Disconnected: Connection was disconnected before a reply was received
warning: error(s) occurred while switching to the new configuration
```
