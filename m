From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME 41 starts in X11 by default
Date: Tue, 26 Oct 2021 00:25:40 +0000
Message-ID: <142882.c951443665@nixpkgs.nixlore.dev>
In-Reply-To: <142882@nixpkgs.nixlore.dev>
References: <142882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142882#issuecomment-951443665
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is more complete. And looks very suspicious:

```
oct 26 02:39:11 io /nix/store/zabrykh2yfgmbnkmcsphipwdyjv3d9fy-gdm-41.0/libexec/gdm-wayland-session[1904]: gnome-session-binary[1904]: WARNING: Failed to upload environment to systemd: GDBus.Error:org.freedesktop.DBus.Error.NameHasNoOwner: Name "org.freedesktop.systemd1" does not exist
oct 26 02:39:11 io /nix/store/zabrykh2yfgmbnkmcsphipwdyjv3d9fy-gdm-41.0/libexec/gdm-wayland-session[1904]: gnome-session-binary[1904]: WARNING: Falling back to non-systemd startup procedure due to error: GDBus.Error:org.freedesktop.DBus.Error.NameHasNoOwner: Name "org.freedesktop.systemd1" does not exist
oct 26 02:39:11 io gnome-session-binary[1904]: WARNING: Falling back to non-systemd startup procedure due to error: GDBus.Error:org.freedesktop.DBus.Error.NameHasNoOwner: Name "org.freedesktop.systemd1" does not exist

oct 26 02:39:12 io .gnome-shell-wr[1910]: Missing required core component Settings, expect trouble…

oct 26 02:39:12 io /nix/store/zabrykh2yfgmbnkmcsphipwdyjv3d9fy-gdm-41.0/libexec/gdm-wayland-session[1903]: dbus-daemon[1903]: [session uid=132 pid=1903] Activating service name='org.freedesktop.systemd1' requested by ':1.14' (uid=132 pid=2125 comm="/nix/store/j64ciych1axlhfyiprc84dr8cz65kgd4-gnome-" label="kernel")
oct 26 02:39:12 io /nix/store/zabrykh2yfgmbnkmcsphipwdyjv3d9fy-gdm-41.0/libexec/gdm-wayland-session[1903]: dbus-daemon[1903]: [session uid=132 pid=1903] Activated service 'org.freedesktop.systemd1' failed: Process org.freedesktop.systemd1 exited with status 1
oct 26 02:39:12 io .gsd-sharing-wr[2125]: Failed to StopUnit service: GDBus.Error:org.freedesktop.DBus.Error.Spawn.ChildExited: Process org.freedesktop.systemd1 exited with status 1

oct 26 02:39:14 io gdm-password][2384]: Gdm: GdmSessionSettings: saved session is gnome (type x11)
oct 26 02:39:14 io gdm-password][2384]: Gdm: GdmSessionWorker: Saved session type is x11
oct 26 02:39:14 io gdm-password][2384]: Gdm: GdmSessionWorker: Saved session is gnome

```
