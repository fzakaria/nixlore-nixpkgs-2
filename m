From: "ishan9299" <ishan9299@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GDM doesn't show the wayland session when logging in.
Date: Sat, 23 Jan 2021 09:54:56 +0000
Message-ID: <110288.c765898005@nixpkgs.nixlore.dev>
In-Reply-To: <110288@nixpkgs.nixlore.dev>
References: <110288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110288#issuecomment-765898005
X-GitHub-Login: ishan9299
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On enabling the debug for gdm it shows some files missing for gnome-session
```log
Jan 23 15:02:11 X542URR gnome-session-binary[2066]: DEBUG(+): Enabling debugging
Jan 23 15:02:11 X542URR /nix/store/z3n8xab2arpx4j24z2lzacrhrfr8zn4w-gdm-3.38.2.1/libexec/gdm-wayland-session[2065]: dbus-daemon[2065]: [session uid=132 pid=2065] Activating service name='org.freedesktop.systemd1' requested by ':1.1' (uid=132 pid=2066 comm="/nix/store/8lsaja8lr2l7d82mrc68xgwackqpgn46-gnome-" label="kernel")
Jan 23 15:02:11 X542URR /nix/store/z3n8xab2arpx4j24z2lzacrhrfr8zn4w-gdm-3.38.2.1/libexec/gdm-wayland-session[2065]: dbus-daemon[2065]: [session uid=132 pid=2065] Activated service 'org.freedesktop.systemd1' failed: Process org.freedesktop.systemd1 exited with status 1
Jan 23 15:02:11 X542URR /nix/store/z3n8xab2arpx4j24z2lzacrhrfr8zn4w-gdm-3.38.2.1/libexec/gdm-wayland-session[2066]: gnome-session-binary[2066]: GLib-GIO-DEBUG(+): _g_io_module_get_default: Found default implementation keyfile (GKeyfileSettingsBackend) for ‘gsettings-backend’
Jan 23 15:02:11 X542URR gnome-session-binary[2066]: GLib-GIO-DEBUG(+): _g_io_module_get_default: Found default implementation keyfile (GKeyfileSettingsBackend) for ‘gsettings-backend’
Jan 23 15:02:11 X542URR /nix/store/z3n8xab2arpx4j24z2lzacrhrfr8zn4w-gdm-3.38.2.1/libexec/gdm-wayland-session[2065]: dbus-daemon[2065]: [session uid=132 pid=2065] Activating service name='org.freedesktop.systemd1' requested by ':1.2' (uid=132 pid=2066 comm="/nix/store/8lsaja8lr2l7d82mrc68xgwackqpgn46-gnome-" label="kernel")
Jan 23 15:02:11 X542URR /nix/store/z3n8xab2arpx4j24z2lzacrhrfr8zn4w-gdm-3.38.2.1/libexec/gdm-wayland-session[2065]: dbus-daemon[2065]: [session uid=132 pid=2065] Activated service 'org.freedesktop.systemd1' failed: Process org.freedesktop.systemd1 exited with status 1
Jan 23 15:02:11 X542URR /nix/store/z3n8xab2arpx4j24z2lzacrhrfr8zn4w-gdm-3.38.2.1/libexec/gdm-wayland-session[2066]: gnome-session-binary[2066]: WARNING: Failed to reset failed state of units: GDBus.Error:org.freedesktop.DBus.Error.Spawn.ChildExited: Process org.freedesktop.systemd1 exited with status 1
Jan 23 15:02:11 X542URR gnome-session-binary[2066]: WARNING: Failed to reset failed state of units: GDBus.Error:org.freedesktop.DBus.Error.Spawn.ChildExited: Process org.freedesktop.systemd1 exited with status 1
Jan 23 15:02:11 X542URR /nix/store/z3n8xab2arpx4j24z2lzacrhrfr8zn4w-gdm-3.38.2.1/libexec/gdm-wayland-session[2065]: dbus-daemon[2065]: [session uid=132 pid=2065] Activating service name='org.freedesktop.systemd1' requested by ':1.3' (uid=132 pid=2066 comm="/nix/store/8lsaja8lr2l7d82mrc68xgwackqpgn46-gnome-" label="kernel")
Jan 23 15:02:11 X542URR /nix/store/z3n8xab2arpx4j24z2lzacrhrfr8zn4w-gdm-3.38.2.1/libexec/gdm-wayland-session[2065]: dbus-daemon[2065]: [session uid=132 pid=2065] Activated service 'org.freedesktop.systemd1' failed: Process org.freedesktop.systemd1 exited with status 1
Jan 23 15:02:11 X542URR /nix/store/z3n8xab2arpx4j24z2lzacrhrfr8zn4w-gdm-3.38.2.1/libexec/gdm-wayland-session[2066]: gnome-session-binary[2066]: WARNING: Falling back to non-systemd startup procedure due to error: GDBus.Error:org.freedesktop.DBus.Error.Spawn.ChildExited: Process org.freedesktop.systemd1 exited with status 1
Jan 23 15:02:11 X542URR gnome-session-binary[2066]: WARNING: Falling back to non-systemd startup procedure due to error: GDBus.Error:org.freedesktop.DBus.Error.Spawn.ChildExited: Process org.freedesktop.systemd1 exited with status 1
Jan 23 15:02:11 X542URR /nix/store/z3n8xab2arpx4j24z2lzacrhrfr8zn4w-gdm-3.38.2.1/libexec/gdm-wayland-session[2065]: dbus-daemon[2065]: [session uid=132 pid=2065] Activating service name='org.freedesktop.systemd1' requested by ':1.5' (uid=132 pid=2066 comm="/nix/store/8lsaja8lr2l7d82mrc68xgwackqpgn46-gnome-" label="kernel")
Jan 23 15:02:11 X542URR /nix/store/z3n8xab2arpx4j24z2lzacrhrfr8zn4w-gdm-3.38.2.1/libexec/gdm-wayland-session[2065]: dbus-daemon[2065]: [session uid=132 pid=2065] Activated service 'org.freedesktop.systemd1' failed: Process org.freedesktop.systemd1 exited with status 1
Jan 23 15:02:11 X542URR /nix/store/z3n8xab2arpx4j24z2lzacrhrfr8zn4w-gdm-3.38.2.1/libexec/gdm-wayland-session[2066]: gnome-session-binary[2066]: DEBUG(+): Could not make systemd aware of XDG_MENU_PREFIX=gnome- environment variable: GDBus.Error:org.freedesktop.DBus.Error.Spawn.ChildExited: Process org.freedesktop.systemd1 exited with status 1
Jan 23 15:02:11 X542URR gnome-session-binary[2066]: DEBUG(+): Could not make systemd aware of XDG_MENU_PREFIX=gnome- environment variable: GDBus.Error:org.freedesktop.DBus.Error.Spawn.ChildExited: Process org.freedesktop.systemd1 exited with status 1
Jan 23 15:02:11 X542URR /nix/store/z3n8xab2arpx4j24z2lzacrhrfr8zn4w-gdm-3.38.2.1/libexec/gdm-wayland-session[2066]: gnome-session-binary[2066]: DEBUG(+): Finding a graphical session for user 132
Jan 23 15:02:11 X542URR /nix/store/z3n8xab2arpx4j24z2lzacrhrfr8zn4w-gdm-3.38.2.1/libexec/gdm-wayland-session[2066]: gnome-session-binary[2066]: DEBUG(+): Considering session 'c1'
Jan 23 15:02:11 X542URR gnome-session-binary[2066]: DEBUG(+): Finding a graphical session for user 132
Jan 23 15:02:11 X542URR /nix/store/z3n8xab2arpx4j24z2lzacrhrfr8zn4w-gdm-3.38.2.1/libexec/gdm-wayland-session[2066]: gnome-session-binary[2066]: DEBUG(+): Found session ID: c1
Jan 23 15:02:11 X542URR gnome-session-binary[2066]: DEBUG(+): Considering session 'c1'
Jan 23 15:02:11 X542URR gnome-session-binary[2066]: DEBUG(+): Found session ID: c1
Jan 23 15:02:11 X542URR /nix/store/z3n8xab2arpx4j24z2lzacrhrfr8zn4w-gdm-3.38.2.1/libexec/gdm-wayland-session[2066]: gnome-session-binary[2066]: DEBUG(+): Using systemd for session tracking
Jan 23 15:02:11 X542URR gnome-session-binary[2066]: DEBUG(+): Using systemd for session tracking
Jan 23 15:02:11 X542URR /nix/store/z3n8xab2arpx4j24z2lzacrhrfr8zn4w-gdm-3.38.2.1/libexec/gdm-wayland-session[2066]: gnome-session-binary[2066]: DEBUG(+): GsmManager: setting client store 0x7f7b9000e650
Jan 23 15:02:11 X542URR gnome-session-binary[2066]: DEBUG(+): GsmManager: setting client store 0x7f7b9000e650
Jan 23 15:02:11 X542URR /nix/store/z3n8xab2arpx4j24z2lzacrhrfr8zn4w-gdm-3.38.2.1/libexec/gdm-wayland-session[2065]: dbus-daemon[2065]: [session uid=132 pid=2065] Activating service name='org.freedesktop.systemd1' requested by ':1.6' (uid=132 pid=2066 comm="/nix/store/8lsaja8lr2l7d82mrc68xgwackqpgn46-gnome-" label="kernel")
Jan 23 15:02:11 X542URR /nix/store/z3n8xab2arpx4j24z2lzacrhrfr8zn4w-gdm-3.38.2.1/libexec/gdm-wayland-session[2065]: dbus-daemon[2065]: [session uid=132 pid=2065] Activated service 'org.freedesktop.systemd1' failed: Process org.freedesktop.systemd1 exited with status 1
Jan 23 15:02:11 X542URR /nix/store/z3n8xab2arpx4j24z2lzacrhrfr8zn4w-gdm-3.38.2.1/libexec/gdm-wayland-session[2066]: gnome-session-binary[2066]: DEBUG(+): Could not make systemd aware of SESSION_MANAGER=local/X542URR:@/tmp/.ICE-unix/2066,unix/X542URR:/tmp/.ICE-unix/2066 environment variable: GDBus.Error:org.freedesktop.DBus.Error.Spawn.ChildExited: Process org.freedesktop.systemd1 exited with status 1
Jan 23 15:02:11 X542URR /nix/store/z3n8xab2arpx4j24z2lzacrhrfr8zn4w-gdm-3.38.2.1/libexec/gdm-wayland-session[2066]: gnome-session-binary[2066]: DEBUG(+): GsmXsmpServer: SESSION_MANAGER=local/X542URR:@/tmp/.ICE-unix/2066,unix/X542URR:/tmp/.ICE-unix/2066
Jan 23 15:02:11 X542URR gnome-session-binary[2066]: DEBUG(+): Could not make systemd aware of SESSION_MANAGER=local/X542URR:@/tmp/.ICE-unix/2066,unix/X542URR:/tmp/.ICE-unix/2066 environment variable: GDBus.Error:org.freedesktop.DBus.Error.Spawn.ChildExited: Process org.freedesktop.systemd1 exited with status 1
Jan 23 15:02:11 X542URR gnome-session-binary[2066]: DEBUG(+): GsmXsmpServer: SESSION_MANAGER=local/X542URR:@/tmp/.ICE-unix/2066,unix/X542URR:/tmp/.ICE-unix/2066
Jan 23 15:02:11 X542URR /nix/store/z3n8xab2arpx4j24z2lzacrhrfr8zn4w-gdm-3.38.2.1/libexec/gdm-wayland-session[2066]: gnome-session-binary[2066]: DEBUG(+): emitting SessionIsActive
Jan 23 15:02:11 X542URR /nix/store/z3n8xab2arpx4j24z2lzacrhrfr8zn4w-gdm-3.38.2.1/libexec/gdm-wayland-session[2066]: gnome-session-binary[2066]: DEBUG(+): fill: *** Getting session 'gnome'
Jan 23 15:02:11 X542URR /nix/store/z3n8xab2arpx4j24z2lzacrhrfr8zn4w-gdm-3.38.2.1/libexec/gdm-wayland-session[2066]: gnome-session-binary[2066]: DEBUG(+): fill: *** Looking if /run/gdm/.config/gnome-session/sessions/gnome.session is a valid session file
Jan 23 15:02:11 X542URR gnome-session-binary[2066]: DEBUG(+): emitting SessionIsActive
Jan 23 15:02:11 X542URR /nix/store/z3n8xab2arpx4j24z2lzacrhrfr8zn4w-gdm-3.38.2.1/libexec/gdm-wayland-session[2066]: gnome-session-binary[2066]: DEBUG(+): Cannot use session '/run/gdm/.config/gnome-session/sessions/gnome.session': non-existing or invalid file.
Jan 23 15:02:11 X542URR /nix/store/z3n8xab2arpx4j24z2lzacrhrfr8zn4w-gdm-3.38.2.1/libexec/gdm-wayland-session[2066]: gnome-session-binary[2066]: DEBUG(+): fill: *** Looking if /run/gdm/.local/share/flatpak/exports/etc/xdg/gnome-session/sessions/gnome.session is a valid session file
Jan 23 15:02:11 X542URR /nix/store/z3n8xab2arpx4j24z2lzacrhrfr8zn4w-gdm-3.38.2.1/libexec/gdm-wayland-session[2066]: gnome-session-binary[2066]: DEBUG(+): Cannot use session '/run/gdm/.local/share/flatpak/exports/etc/xdg/gnome-session/sessions/gnome.session': non-existing or invalid file.
Jan 23 15:02:11 X542URR /nix/store/z3n8xab2arpx4j24z2lzacrhrfr8zn4w-gdm-3.38.2.1/libexec/gdm-wayland-session[2066]: gnome-session-binary[2066]: DEBUG(+): fill: *** Looking if /var/lib/flatpak/exports/etc/xdg/gnome-session/sessions/gnome.session is a valid session file
Jan 23 15:02:11 X542URR /nix/store/z3n8xab2arpx4j24z2lzacrhrfr8zn4w-gdm-3.38.2.1/libexec/gdm-wayland-session[2066]: gnome-session-binary[2066]: DEBUG(+): Cannot use session '/var/lib/flatpak/exports/etc/xdg/gnome-session/sessions/gnome.session': non-existing or invalid file.
Jan 23 15:02:11 X542URR /nix/store/z3n8xab2arpx4j24z2lzacrhrfr8zn4w-gdm-3.38.2.1/libexec/gdm-wayland-session[2066]: gnome-session-binary[2066]: DEBUG(+): fill: *** Looking if /run/gdm/.nix-profile/etc/xdg/gnome-session/sessions/gnome.session is a valid session file
Jan 23 15:02:11 X542URR /nix/store/z3n8xab2arpx4j24z2lzacrhrfr8zn4w-gdm-3.38.2.1/libexec/gdm-wayland-session[2066]: gnome-session-binary[2066]: DEBUG(+): Cannot use session '/run/gdm/.nix-profile/etc/xdg/gnome-session/sessions/gnome.session': non-existing or invalid file.
Jan 23 15:02:11 X542URR /nix/store/z3n8xab2arpx4j24z2lzacrhrfr8zn4w-gdm-3.38.2.1/libexec/gdm-wayland-session[2066]: gnome-session-binary[2066]: DEBUG(+): fill: *** Looking if /etc/profiles/per-user/gdm/etc/xdg/gnome-session/sessions/gnome.session is a valid session file
Jan 23 15:02:11 X542URR /nix/store/z3n8xab2arpx4j24z2lzacrhrfr8zn4w-gdm-3.38.2.1/libexec/gdm-wayland-session[2066]: gnome-session-binary[2066]: DEBUG(+): Cannot use session '/etc/profiles/per-user/gdm/etc/xdg/gnome-session/sessions/gnome.session': non-existing or invalid file.
Jan 23 15:02:11 X542URR gnome-session-binary[2066]: DEBUG(+): fill: *** Getting session 'gnome'
Jan 23 15:02:11 X542URR /nix/store/z3n8xab2arpx4j24z2lzacrhrfr8zn4w-gdm-3.38.2.1/libexec/gdm-wayland-session[2066]: gnome-session-binary[2066]: DEBUG(+): fill: *** Looking if /nix/var/nix/profiles/default/etc/xdg/gnome-session/sessions/gnome.session is a valid session file
Jan 23 15:02:11 X542URR /nix/store/z3n8xab2arpx4j24z2lzacrhrfr8zn4w-gdm-3.38.2.1/libexec/gdm-wayland-session[2066]: gnome-session-binary[2066]: DEBUG(+): Cannot use session '/nix/var/nix/profiles/default/etc/xdg/gnome-session/sessions/gnome.session': non-existing or invalid file.
Jan 23 15:02:11 X542URR /nix/store/z3n8xab2arpx4j24z2lzacrhrfr8zn4w-gdm-3.38.2.1/libexec/gdm-wayland-session[2066]: gnome-session-binary[2066]: DEBUG(+): fill: *** Looking if /run/current-system/sw/etc/xdg/gnome-session/sessions/gnome.session is a valid session file
Jan 23 15:02:11 X542URR /nix/store/z3n8xab2arpx4j24z2lzacrhrfr8zn4w-gdm-3.38.2.1/libexec/gdm-wayland-session[2066]: gnome-session-binary[2066]: DEBUG(+): Cannot use session '/run/current-system/sw/etc/xdg/gnome-session/sessions/gnome.session': non-existing or invalid file.
Jan 23 15:02:11 X542URR /nix/store/z3n8xab2arpx4j24z2lzacrhrfr8zn4w-gdm-3.38.2.1/libexec/gdm-wayland-session[2066]: gnome-session-binary[2066]: DEBUG(+): fill: *** Looking if /nix/store/i2q28qavvxsfymz2vjas2x2qpgwcc3sm-gnome-settings-daemon-3.38.1/etc/xdg/gnome-session/sessions/gnome.session is a valid session file
Jan 23 15:02:11 X542URR /nix/store/z3n8xab2arpx4j24z2lzacrhrfr8zn4w-gdm-3.38.2.1/libexec/gdm-wayland-session[2066]: gnome-session-binary[2066]: DEBUG(+): Cannot use session '/nix/store/i2q28qavvxsfymz2vjas2x2qpgwcc3sm-gnome-settings-daemon-3.38.1/etc/xdg/gnome-session/sessions/gnome.session': non-existing or invalid file.
Jan 23 15:02:11 X542URR /nix/store/z3n8xab2arpx4j24z2lzacrhrfr8zn4w-gdm-3.38.2.1/libexec/gdm-wayland-session[2066]: gnome-session-binary[2066]: DEBUG(+): fill: *** Looking if /nix/store/z3n8xab2arpx4j24z2lzacrhrfr8zn4w-gdm-3.38.2.1/share/gdm/greeter/gnome-session/sessions/gnome.session is a valid session file
Jan 23 15:02:11 X542URR /nix/store/z3n8xab2arpx4j24z2lzacrhrfr8zn4w-gdm-3.38.2.1/libexec/gdm-wayland-session[2066]: gnome-session-binary[2066]: DEBUG(+): Cannot use session '/nix/store/z3n8xab2arpx4j24z2lzacrhrfr8zn4w-gdm-3.38.2.1/share/gdm/greeter/gnome-session/sessions/gnome.session': non-existing or invalid file.
Jan 23 15:02:11 X542URR /nix/store/z3n8xab2arpx4j24z2lzacrhrfr8zn4w-gdm-3.38.2.1/libexec/gdm-wayland-session[2066]: gnome-session-binary[2066]: DEBUG(+): fill: *** Looking if /nix/store/lmkb1n0g6xnsj2b7y1rv2b8n351zi7ka-desktops/share/gnome-session/sessions/gnome.session is a valid session file
Jan 23 15:02:11 X542URR /nix/store/z3n8xab2arpx4j24z2lzacrhrfr8zn4w-gdm-3.38.2.1/libexec/gdm-wayland-session[2066]: gnome-session-binary[2066]: DEBUG(+): Cannot use session '/nix/store/lmkb1n0g6xnsj2b7y1rv2b8n351zi7ka-desktops/share/gnome-session/sessions/gnome.session': non-existing or invalid file.
Jan 23 15:02:11 X542URR /nix/store/z3n8xab2arpx4j24z2lzacrhrfr8zn4w-gdm-3.38.2.1/libexec/gdm-wayland-session[2066]: gnome-session-binary[2066]: DEBUG(+): fill: *** Looking if /nix/store/8lsaja8lr2l7d82mrc68xgwackqpgn46-gnome-session-3.38.0/share/gnome-session/sessions/gnome.session is a valid session file
Jan 23 15:02:11 X542URR gnome-session-binary[2066]: DEBUG(+): fill: *** Looking if /run/gdm/.config/gnome-session/sessions/gnome.session is a valid session file
Jan 23 15:02:11 X542URR gnome-session-binary[2066]: DEBUG(+): Cannot use session '/run/gdm/.config/gnome-session/sessions/gnome.session': non-existing or invalid file.
Jan 23 15:02:11 X542URR gnome-session-binary[2066]: DEBUG(+): fill: *** Looking if /run/gdm/.local/share/flatpak/exports/etc/xdg/gnome-session/sessions/gnome.session is a valid session file
Jan 23 15:02:11 X542URR gnome-session-binary[2066]: DEBUG(+): Cannot use session '/run/gdm/.local/share/flatpak/exports/etc/xdg/gnome-session/sessions/gnome.session': non-existing or invalid file.
Jan 23 15:02:11 X542URR gnome-session-binary[2066]: DEBUG(+): fill: *** Looking if /var/lib/flatpak/exports/etc/xdg/gnome-session/sessions/gnome.session is a valid session file
Jan 23 15:02:11 X542URR gnome-session-binary[2066]: DEBUG(+): Cannot use session '/var/lib/flatpak/exports/etc/xdg/gnome-session/sessions/gnome.session': non-existing or invalid file.
Jan 23 15:02:11 X542URR gnome-session-binary[2066]: DEBUG(+): fill: *** Looking if /run/gdm/.nix-profile/etc/xdg/gnome-session/sessions/gnome.session is a valid session file
Jan 23 15:02:11 X542URR gnome-session-binary[2066]: DEBUG(+): Cannot use session '/run/gdm/.nix-profile/etc/xdg/gnome-session/sessions/gnome.session': non-existing or invalid file.
Jan 23 15:02:11 X542URR gnome-session-binary[2066]: DEBUG(+): fill: *** Looking if /etc/profiles/per-user/gdm/etc/xdg/gnome-session/sessions/gnome.session is a valid session file
Jan 23 15:02:11 X542URR gnome-session-binary[2066]: DEBUG(+): Cannot use session '/etc/profiles/per-user/gdm/etc/xdg/gnome-session/sessions/gnome.session': non-existing or invalid file.
Jan 23 15:02:11 X542URR gnome-session-binary[2066]: DEBUG(+): fill: *** Looking if /nix/var/nix/profiles/default/etc/xdg/gnome-session/sessions/gnome.session is a valid session file
Jan 23 15:02:11 X542URR gnome-session-binary[2066]: DEBUG(+): Cannot use session '/nix/var/nix/profiles/default/etc/xdg/gnome-session/sessions/gnome.session': non-existing or invalid file.
Jan 23 15:02:11 X542URR gnome-session-binary[2066]: DEBUG(+): fill: *** Looking if /run/current-system/sw/etc/xdg/gnome-session/sessions/gnome.session is a valid session file
Jan 23 15:02:11 X542URR gnome-session-binary[2066]: DEBUG(+): Cannot use session '/run/current-system/sw/etc/xdg/gnome-session/sessions/gnome.session': non-existing or invalid file.
Jan 23 15:02:11 X542URR gnome-session-binary[2066]: DEBUG(+): fill: *** Looking if /nix/store/i2q28qavvxsfymz2vjas2x2qpgwcc3sm-gnome-settings-daemon-3.38.1/etc/xdg/gnome-session/sessions/gnome.session is a valid session file
Jan 23 15:02:11 X542URR gnome-session-binary[2066]: DEBUG(+): Cannot use session '/nix/store/i2q28qavvxsfymz2vjas2x2qpgwcc3sm-gnome-settings-daemon-3.38.1/etc/xdg/gnome-session/sessions/gnome.session': non-existing or invalid file.
Jan 23 15:02:11 X542URR gnome-session-binary[2066]: DEBUG(+): fill: *** Looking if /nix/store/z3n8xab2arpx4j24z2lzacrhrfr8zn4w-gdm-3.38.2.1/share/gdm/greeter/gnome-session/sessions/gnome.session is a valid session file
Jan 23 15:02:11 X542URR gnome-session-binary[2066]: DEBUG(+): Cannot use session '/nix/store/z3n8xab2arpx4j24z2lzacrhrfr8zn4w-gdm-3.38.2.1/share/gdm/greeter/gnome-session/sessions/gnome.session': non-existing or invalid file.
Jan 23 15:02:11 X542URR gnome-session-binary[2066]: DEBUG(+): fill: *** Looking if /nix/store/lmkb1n0g6xnsj2b7y1rv2b8n351zi7ka-desktops/share/gnome-session/sessions/gnome.session is a valid session file
Jan 23 15:02:11 X542URR gnome-session-binary[2066]: DEBUG(+): Cannot use session '/nix/store/lmkb1n0g6xnsj2b7y1rv2b8n351zi7ka-desktops/share/gnome-session/sessions/gnome.session': non-existing or invalid file.
Jan 23 15:02:11 X542URR gnome-session-binary[2066]: DEBUG(+): fill: *** Looking if /nix/store/8lsaja8lr2l7d82mrc68xgwackqpgn46-gnome-session-3.38.0/share/gnome-session/sessions/gnome.session is a valid session file

```
