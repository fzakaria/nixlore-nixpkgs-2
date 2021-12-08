From: "tu-maurice" <tu-maurice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-unstable: Gnome: Oh no something went wrong
Date: Wed, 08 Dec 2021 20:46:58 +0000
Message-ID: <149712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149712
X-GitHub-Login: tu-maurice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After upgrading from 22.05pre335103.6daa4a5c045 to 22.05pre336298.bc5d68306b4 GDM leaves me in a "Oh no something went wrong" screen after booting. The journal shows "GdmDisplay: Session never registered, failing". See log below.

I'm not sure in which log I find further information. Please let me know if there's more you need.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Update to 22.05pre336298.bc5d68306b4
2. Enable gdm & gnome
3. Boot

### Expected behavior
gnome starts after booting.

### Additional context
```
$ journalctl -b-1 -g "gdm|gnome"

-- Journal begins at Sat 2021-07-31 19:37:28 CEST, ends at Wed 2021-12-08 21:40:39 CET. --
Dec 08 20:58:43 Hostname systemd-logind[1003]: New session c1 of user gdm.
Dec 08 20:58:43 Hostname systemd[1245]: pam_unix(systemd-user:session): session opened for user gdm(uid=132) by (uid=0)
Dec 08 20:58:43 Hostname systemd[1]: Started Session c1 of User gdm.
Dec 08 20:58:44 Hostname gnome-session[1281]: gnome-session-binary[1281]: WARNING: Failed to upload environment to systemd: GDBus.Error:org.freedesktop.DBus.Error.NameHasNoOwner: Name "org.freedesktop.systemd1" does not exist
Dec 08 20:58:44 Hostname gnome-session[1281]: gnome-session-binary[1281]: WARNING: Failed to reset failed state of units: GDBus.Error:org.freedesktop.DBus.Error.NameHasNoOwner: Name "org.freedesktop.systemd1" does not exist
Dec 08 20:58:44 Hostname gnome-session[1281]: gnome-session-binary[1281]: WARNING: Falling back to non-systemd startup procedure due to error: GDBus.Error:org.freedesktop.DBus.Error.NameHasNoOwner: Name "org.freedesktop.systemd1" does not exist
Dec 08 20:58:45 Hostname /nix/store/8c92zvlflv5gka582d5svbmbvmyww03q-gdm-41.0/libexec/gdm-wayland-session[1280]: dbus-daemon[1280]: [session uid=132 pid=1280] Activating service name='org.freedesktop.systemd1' requested by ':1.2' (uid=132 pid=1281 comm="/nix/store/p1n9zjyh727r1j5p2nnypy2wc6zjsbwr-gnome-" label="kernel")
Dec 08 20:58:45 Hostname gdm[1235]: Gdm: GdmDisplay: Session never registered, failing
Dec 08 20:58:45 Hostname gdm[1235]: Gdm: Child process -1261 was already dead.
Dec 08 20:58:45 Hostname gdm[1235]: Gdm: GdmDisplay: Session never registered, failing
Dec 08 20:58:45 Hostname gdm[1235]: Gdm: Child process -1261 was already dead.
Dec 08 20:58:45 Hostname systemd-logind[1003]: New session c2 of user gdm.
Dec 08 20:58:45 Hostname systemd[1]: Started Session c2 of User gdm.
Dec 08 20:58:47 Hostname /nix/store/8c92zvlflv5gka582d5svbmbvmyww03q-gdm-41.0/libexec/gdm-x-session[1556]: dbus-daemon[1556]: [session uid=132 pid=1556] Activating service name='org.a11y.Bus' requested by ':1.0' (uid=132 pid=1576 comm="/nix/store/p1n9zjyh727r1j5p2nnypy2wc6zjsbwr-gnome-" label="kernel")
Dec 08 20:58:47 Hostname gnome-session[1559]: gnome-session-binary[1559]: WARNING: Failed to upload environment to systemd: GDBus.Error:org.freedesktop.DBus.Error.NameHasNoOwner: Name "org.freedesktop.systemd1" does not exist
Dec 08 20:58:47 Hostname gnome-session[1559]: gnome-session-binary[1559]: WARNING: Failed to reset failed state of units: GDBus.Error:org.freedesktop.DBus.Error.NameHasNoOwner: Name "org.freedesktop.systemd1" does not exist
Dec 08 20:58:47 Hostname gnome-session[1559]: gnome-session-binary[1559]: WARNING: Falling back to non-systemd startup procedure due to error: GDBus.Error:org.freedesktop.DBus.Error.NameHasNoOwner: Name "org.freedesktop.systemd1" does not exist
Dec 08 20:58:47 Hostname /nix/store/8c92zvlflv5gka582d5svbmbvmyww03q-gdm-41.0/libexec/gdm-x-session[1601]: dbus-daemon[1601]: Activating service name='org.a11y.atspi.Registry' requested by ':1.1' (uid=132 pid=1609 comm="/nix/store/p1n9zjyh727r1j5p2nnypy2wc6zjsbwr-gnome-" label="kernel")
Dec 08 20:59:13 Hostname login[1624]: gkr-pam: gnome-keyring-daemon started properly and unlocked keyring
Dec 08 21:05:11 Hostname gnome-session[1559]: gnome-session-binary[1559]: WARNING: Lost name on bus: org.gnome.SessionManager
Dec 08 21:05:11 Hostname gnome-session-binary[1559]: WARNING: Lost name on bus: org.gnome.SessionManager
Dec 08 21:05:11 Hostname gdm[1235]: Gdm: Tried to look up non-existent conversation gdm-launch-environment
Dec 08 21:05:11 Hostname gdm[1235]: Gdm: GdmDisplay: Session never registered, failing
Dec 08 21:05:11 Hostname systemd[1]: Stopping Session c2 of User gdm...
Dec 08 21:05:11 Hostname gdm[1235]: Gdm: Failed to list cached users: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name :1.7 was not provided by any .service files
Dec 08 21:05:11 Hostname systemd[1]: Stopped Session c2 of User gdm.

```
### Notify maintainers

@hedning @jtojnar @dasj19 @maxeaubrey

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.81, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - channels(root): `"nixos-22.05pre336298.bc5d68306b4"`
 - channels(redacted): `""`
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
GitHub: https://github.com/NixOS/nixpkgs/issues/149712
