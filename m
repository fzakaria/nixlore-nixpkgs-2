From: "ishan9299" <ishan9299@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GDM doesn't show the wayland session when logging in.
Date: Thu, 21 Jan 2021 08:43:36 +0000
Message-ID: <110288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110288
X-GitHub-Login: ishan9299
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have `services.xserver.displayManager.gdm.enable = true` and `services.xserver.displayManager.gdm.wayland = true` but I am not able to login to wayland neither do I an option to select it. I am using the open source nvidia drivers.

relevant parts for gdm wayland using journalctl -xb
```nix
Jan 21 13:38:58 X542URR /nix/store/z3n8xab2arpx4j24z2lzacrhrfr8zn4w-gdm-3.38.2.1/libexec/gdm-wayland-session[2206]: dbus-daemon[2206]: [session uid=132 pid=2206] Activating service name='org.freedesktop.systemd1' requested by ':1.1' (uid=132 pid=2207 comm="/nix/store/8lsaja8lr2l7d82mrc68xgwackqpgn46-gnome-" label="kernel")
Jan 21 13:38:58 X542URR /nix/store/z3n8xab2arpx4j24z2lzacrhrfr8zn4w-gdm-3.38.2.1/libexec/gdm-wayland-session[2206]: dbus-daemon[2206]: [session uid=132 pid=2206] Activated service 'org.freedesktop.systemd1' failed: Process org.freedesktop.systemd1 exited with status 1
Jan 21 13:38:58 X542URR /nix/store/z3n8xab2arpx4j24z2lzacrhrfr8zn4w-gdm-3.38.2.1/libexec/gdm-wayland-session[2206]: dbus-daemon[2206]: [session uid=132 pid=2206] Activating service name='org.freedesktop.systemd1' requested by ':1.2' (uid=132 pid=2207 comm="/nix/store/8lsaja8lr2l7d82mrc68xgwackqpgn46-gnome-" label="kernel")
Jan 21 13:38:58 X542URR /nix/store/z3n8xab2arpx4j24z2lzacrhrfr8zn4w-gdm-3.38.2.1/libexec/gdm-wayland-session[2206]: dbus-daemon[2206]: [session uid=132 pid=2206] Activated service 'org.freedesktop.systemd1' failed: Process org.freedesktop.systemd1 exited with status 1
Jan 21 13:38:58 X542URR gnome-session[2207]: gnome-session-binary[2207]: WARNING: Failed to reset failed state of units: GDBus.Error:org.freedesktop.DBus.Error.Spawn.ChildExited: Process org.freedesktop.systemd1 exited with status 1
Jan 21 13:38:58 X542URR gnome-session-binary[2207]: WARNING: Failed to reset failed state of units: GDBus.Error:org.freedesktop.DBus.Error.Spawn.ChildExited: Process org.freedesktop.systemd1 exited with status 1
Jan 21 13:38:58 X542URR /nix/store/z3n8xab2arpx4j24z2lzacrhrfr8zn4w-gdm-3.38.2.1/libexec/gdm-wayland-session[2206]: dbus-daemon[2206]: [session uid=132 pid=2206] Activating service name='org.freedesktop.systemd1' requested by ':1.3' (uid=132 pid=2207 comm="/nix/store/8lsaja8lr2l7d82mrc68xgwackqpgn46-gnome-" label="kernel")
Jan 21 13:38:58 X542URR /nix/store/z3n8xab2arpx4j24z2lzacrhrfr8zn4w-gdm-3.38.2.1/libexec/gdm-wayland-session[2206]: dbus-daemon[2206]: [session uid=132 pid=2206] Activated service 'org.freedesktop.systemd1' failed: Process org.freedesktop.systemd1 exited with status 1
Jan 21 13:38:58 X542URR gnome-session[2207]: gnome-session-binary[2207]: WARNING: Falling back to non-systemd startup procedure due to error: GDBus.Error:org.freedesktop.DBus.Error.Spawn.ChildExited: Process org.freedesktop.systemd1 exited with status 1
Jan 21 13:38:58 X542URR gnome-session-binary[2207]: WARNING: Falling back to non-systemd startup procedure due to error: GDBus.Error:org.freedesktop.DBus.Error.Spawn.ChildExited: Process org.freedesktop.systemd1 exited with status 1
Jan 21 13:38:58 X542URR /nix/store/z3n8xab2arpx4j24z2lzacrhrfr8zn4w-gdm-3.38.2.1/libexec/gdm-wayland-session[2206]: dbus-daemon[2206]: [session uid=132 pid=2206] Activating service name='org.freedesktop.systemd1' requested by ':1.5' (uid=132 pid=2207 comm="/nix/store/8lsaja8lr2l7d82mrc68xgwackqpgn46-gnome-" label="kernel")
Jan 21 13:38:58 X542URR /nix/store/z3n8xab2arpx4j24z2lzacrhrfr8zn4w-gdm-3.38.2.1/libexec/gdm-wayland-session[2206]: dbus-daemon[2206]: [session uid=132 pid=2206] Activated service 'org.freedesktop.systemd1' failed: Process org.freedesktop.systemd1 exited with status 1
Jan 21 13:38:58 X542URR /nix/store/z3n8xab2arpx4j24z2lzacrhrfr8zn4w-gdm-3.38.2.1/libexec/gdm-wayland-session[2206]: dbus-daemon[2206]: [session uid=132 pid=2206] Activating service name='org.freedesktop.systemd1' requested by ':1.6' (uid=132 pid=2207 comm="/nix/store/8lsaja8lr2l7d82mrc68xgwackqpgn46-gnome-" label="kernel")
Jan 21 13:38:58 X542URR /nix/store/z3n8xab2arpx4j24z2lzacrhrfr8zn4w-gdm-3.38.2.1/libexec/gdm-wayland-session[2206]: dbus-daemon[2206]: [session uid=132 pid=2206] Activated service 'org.freedesktop.systemd1' failed: Process org.freedesktop.systemd1 exited with status 1
Jan 21 13:38:58 X542URR gnome-session[2207]: gnome-session-binary[2207]: WARNING: Could not parse desktop file orca-autostart.desktop or it references a not found TryExec binary
Jan 21 13:38:58 X542URR gnome-session-binary[2207]: WARNING: Could not parse desktop file orca-autostart.desktop or it references a not found TryExec binary
Jan 21 13:38:58 X542URR gnome-session[2207]: gnome-session-binary[2207]: GnomeDesktop-WARNING: Error fetching user unit for own pid: 3
Jan 21 13:38:58 X542URR gnome-session-binary[2207]: GnomeDesktop-WARNING: Error fetching user unit for own pid: 3
Jan 21 13:39:00 X542URR .gnome-shell-wr[2223]: Failed to create backend: Could not get session ID: Failed to get session by pid for user 132 (No such process)
Jan 21 13:39:00 X542URR gnome-session[2207]: gnome-session-binary[2207]: WARNING: App 'org.gnome.Shell.desktop' exited with code 1
Jan 21 13:39:00 X542URR gnome-session-binary[2207]: Unrecoverable failure in required component org.gnome.Shell.desktop
Jan 21 13:39:00 X542URR gnome-session-binary[2207]: WARNING: App 'org.gnome.Shell.desktop' exited with code 1
Jan 21 13:39:00 X542URR /nix/store/z3n8xab2arpx4j24z2lzacrhrfr8zn4w-gdm-3.38.2.1/libexec/gdm-wayland-session[2206]: dbus-daemon[2206]: [session uid=132 pid=2206] Activating service name='org.freedesktop.systemd1' requested by ':1.6' (uid=132 pid=2207 comm="/nix/store/8lsaja8lr2l7d82mrc68xgwackqpgn46-gnome-" label="kernel")
Jan 21 13:39:00 X542URR /nix/store/z3n8xab2arpx4j24z2lzacrhrfr8zn4w-gdm-3.38.2.1/libexec/gdm-wayland-session[2206]: dbus-daemon[2206]: [session uid=132 pid=2206] Activated service 'org.freedesktop.systemd1' failed: Process org.freedesktop.systemd1 exited with status 1
Jan 21 13:39:00 X542URR gdm[1608]: Gdm: GdmDisplay: Session never registered, failing
Jan 21 13:39:00 X542URR systemd[1]: session-c1.scope: Succeeded.
```
Another part stating skipping the service
```nix
...skipping...
Jan 21 13:39:22 X542URR systemd[2515]: org.gnome.Shell@wayland.service: Control process exited, code=exited, status=2/INVALIDARGUMENT

 Subject: A start job for unit UNIT has begun execution
 Defined-By: systemd
 Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel

 A start job for unit UNIT has begun execution.
 
The job identifier is 60.
Jan 21 13:39:22 X542URR gnome-session[2579]: gnome-session-binary[2579]: GnomeDesktop-WARNING: Error fetching user unit for own pid: 3
Jan 21 13:39:22 X542URR gnome-session-binary[2579]: GnomeDesktop-WARNING: Error fetching user unit for own pid: 3
Jan 21 13:39:22 X542URR systemd[2515]: org.gnome.Shell@wayland.service: Control process exited, code=exited, status=2/INVALIDARGUMENT

 Subject: Unit process exited
 Defined-By: systemd
 Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
 
 An ExecCondition= process belonging to unit UNIT has exited.
 
 The process' exit code is 'exited' and its exit status is 2.
Jan 21 13:39:22 X542URR systemd[2515]: org.gnome.Shell@wayland.service: Skipped due to 'exec-condition'.
```
**Expected behavior**
GDM should show or default to wayland but doesn't.

**Additional context**
Add any other context about the problem here.

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.7, NixOS, 21.03.20210117.68398d2 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20201205_a5d85d0`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
- @jtojnar 
- @worldofpeace 
- @vcunat
- @r-ryantm 

```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- gdm
# a list of nixos modules affected by the problem
module:
- services.xserver.displayManager.gdm.wayland
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/110288
