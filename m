From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nautilus navigates folders very slowly and ignores theming
Date: Sat, 19 Nov 2022 18:41:14 +0000
Message-ID: <197188.c1320943774@nixpkgs.nixlore.dev>
In-Reply-To: <197188@nixpkgs.nixlore.dev>
References: <197188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197188#issuecomment-1320943774
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have some additional logging:

Window is painted at home folder with no visible files at (+4s):
`(org.gnome.Nautilus:417794): dconf-DEBUG: 22:34:24.296: change_fast`

Window is fully painted with all files at (+16s):
`** (org.gnome.Nautilus:417794): DEBUG: 22:34:40.420: end_location_change: ../src/nautilus-window-slot.c:2096: Finished loading window for uri file:///home/asbachb`
```console
asbachb@nixos-t14s  ~  ls -la ~ | wc -l
108
```
```
 asbachb@nixos-t14s  ~  G_MESSAGES_DEBUG="all" NAUTILUS_DEBUG="Window" nautilus
(org.gnome.Nautilus:417794): GLib-GIO-DEBUG: 22:34:19.987: Using cross-namespace EXTERNAL authentication (this will deadlock if server is GDBus < 2.73.3)
(org.gnome.Nautilus:417794): GLib-GIO-DEBUG: 22:34:19.991: _g_io_module_get_default: Found default implementation gvfs (GDaemonVfs) for ?gio-vfs?
(org.gnome.Nautilus:417794): Tracker-DEBUG: 22:34:20.003: Loading ontologies from database.
(org.gnome.Nautilus:417794): Tracker-DEBUG: 22:34:20.004: Applying ontologies from /nix/store/idfhdsirvs0x6zw7l6qx6f18znlx97kd-nautilus-43.0/share/nautilus/ontology to existing database
(org.gnome.Nautilus:417794): Tracker-DEBUG: 22:34:20.005: Current and DB locales match: 'C'
(org.gnome.Nautilus:417794): GLib-GIO-DEBUG: 22:34:20.007: _g_io_module_get_default: Found default implementation dconf (DConfSettingsBackend) for ‘gsettings-backend’
(org.gnome.Nautilus:417794): dconf-DEBUG: 22:34:20.007: watch_fast: "/org/gnome/desktop/interface/" (establishing: 0, active: 0)
(org.gnome.Nautilus:417794): dconf-DEBUG: 22:34:20.007: watch_fast: "/org/gnome/desktop/peripherals/mouse/" (establishing: 0, active: 0)
(org.gnome.Nautilus:417794): dconf-DEBUG: 22:34:20.007: watch_fast: "/org/gnome/desktop/sound/" (establishing: 0, active: 0)
(org.gnome.Nautilus:417794): dconf-DEBUG: 22:34:20.007: watch_fast: "/org/gnome/desktop/privacy/" (establishing: 0, active: 0)
(org.gnome.Nautilus:417794): dconf-DEBUG: 22:34:20.007: watch_fast: "/org/gnome/desktop/wm/preferences/" (establishing: 0, active: 0)
(org.gnome.Nautilus:417794): dconf-DEBUG: 22:34:20.007: watch_fast: "/org/gnome/desktop/a11y/" (establishing: 0, active: 0)
(org.gnome.Nautilus:417794): dconf-DEBUG: 22:34:20.007: watch_fast: "/org/gnome/desktop/a11y/interface/" (establishing: 0, active: 0)
(org.gnome.Nautilus:417794): dconf-DEBUG: 22:34:20.008: watch_established: "/org/gnome/desktop/interface/" (establishing: 1)
(org.gnome.Nautilus:417794): dconf-DEBUG: 22:34:20.008: watch_established: "/org/gnome/desktop/peripherals/mouse/" (establishing: 1)
(org.gnome.Nautilus:417794): dconf-DEBUG: 22:34:20.008: watch_established: "/org/gnome/desktop/sound/" (establishing: 1)
(org.gnome.Nautilus:417794): dconf-DEBUG: 22:34:20.008: watch_established: "/org/gnome/desktop/privacy/" (establishing: 1)
(org.gnome.Nautilus:417794): dconf-DEBUG: 22:34:20.008: watch_established: "/org/gnome/desktop/wm/preferences/" (establishing: 1)
(org.gnome.Nautilus:417794): dconf-DEBUG: 22:34:20.008: watch_established: "/org/gnome/desktop/a11y/" (establishing: 1)
(org.gnome.Nautilus:417794): dconf-DEBUG: 22:34:20.008: watch_established: "/org/gnome/desktop/a11y/interface/" (establishing: 1)
(org.gnome.Nautilus:417794): Gtk-DEBUG: 22:34:20.011: Connecting to session manager
(org.gnome.Nautilus:417794): Gtk-DEBUG: 22:34:20.011: Failed to get the GNOME session proxy: The name org.gnome.SessionManager is not owned
(org.gnome.Nautilus:417794): Gtk-DEBUG: 22:34:20.011: Failed to get the Xfce session proxy: The name org.xfce.SessionManager is not owned
(org.gnome.Nautilus:417794): Gtk-DEBUG: 22:34:20.013: Failed to get an inhibit portal proxy: The name org.freedesktop.portal.Desktop is not owned
(org.gnome.Nautilus:417794): Adwaita-DEBUG: 22:34:20.039: Portal not found: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.portal.Desktop was not provided by any .service files
(org.gnome.Nautilus:417794): Adwaita-DEBUG: 22:34:20.040: Portal not found: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.portal.Desktop was not provided by any .service files
(org.gnome.Nautilus:417794): Adwaita-DEBUG: 22:34:20.041: Portal not found: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.portal.Desktop was not provided by any .service files
(org.gnome.Nautilus:417794): dconf-DEBUG: 22:34:20.041: watch_fast: "/org/gnome/desktop/interface/" (establishing: 0, active: 1)
(org.gnome.Nautilus:417794): dconf-DEBUG: 22:34:20.041: watch_fast: "/org/gnome/desktop/a11y/interface/" (establishing: 0, active: 1)
(org.gnome.Nautilus:417794): dconf-DEBUG: 22:34:20.060: watch_fast: "/org/gnome/nautilus/preferences/" (establishing: 0, active: 0)
(org.gnome.Nautilus:417794): dconf-DEBUG: 22:34:20.060: watch_fast: "/org/gnome/nautilus/compression/" (establishing: 0, active: 0)
(org.gnome.Nautilus:417794): dconf-DEBUG: 22:34:20.060: watch_fast: "/org/gnome/nautilus/window-state/" (establishing: 0, active: 0)
(org.gnome.Nautilus:417794): dconf-DEBUG: 22:34:20.060: watch_fast: "/org/gnome/nautilus/icon-view/" (establishing: 0, active: 0)
(org.gnome.Nautilus:417794): dconf-DEBUG: 22:34:20.060: watch_fast: "/org/gnome/nautilus/list-view/" (establishing: 0, active: 0)
(org.gnome.Nautilus:417794): dconf-DEBUG: 22:34:20.060: watch_fast: "/org/gtk/gtk4/settings/file-chooser/" (establishing: 0, active: 0)
(org.gnome.Nautilus:417794): dconf-DEBUG: 22:34:20.060: watch_fast: "/org/gnome/desktop/lockdown/" (establishing: 0, active: 0)
(org.gnome.Nautilus:417794): dconf-DEBUG: 22:34:20.060: watch_fast: "/org/gnome/desktop/interface/" (establishing: 0, active: 2)
(org.gnome.Nautilus:417794): dconf-DEBUG: 22:34:20.060: watch_fast: "/org/gnome/desktop/privacy/" (establishing: 0, active: 1)
(org.gnome.Nautilus:417794): dconf-DEBUG: 22:34:20.061: watch_established: "/org/gnome/nautilus/preferences/" (establishing: 1)
(org.gnome.Nautilus:417794): dconf-DEBUG: 22:34:20.061: watch_established: "/org/gnome/nautilus/compression/" (establishing: 1)
(org.gnome.Nautilus:417794): dconf-DEBUG: 22:34:20.061: watch_established: "/org/gnome/nautilus/window-state/" (establishing: 1)
(org.gnome.Nautilus:417794): dconf-DEBUG: 22:34:20.061: watch_established: "/org/gnome/nautilus/icon-view/" (establishing: 1)
(org.gnome.Nautilus:417794): dconf-DEBUG: 22:34:20.061: watch_established: "/org/gnome/nautilus/list-view/" (establishing: 1)
(org.gnome.Nautilus:417794): dconf-DEBUG: 22:34:20.061: watch_established: "/org/gtk/gtk4/settings/file-chooser/" (establishing: 1)
(org.gnome.Nautilus:417794): dconf-DEBUG: 22:34:20.061: watch_established: "/org/gnome/desktop/lockdown/" (establishing: 1)
(org.gnome.Nautilus:417794): GLib-GIO-DEBUG: 22:34:20.732: Using cross-namespace EXTERNAL authentication (this will deadlock if server is GDBus < 2.73.3)
(org.gnome.Nautilus:417794): dconf-DEBUG: 22:34:24.296: change_fast
(org.gnome.Nautilus:417794): dconf-DEBUG: 22:34:24.296: change_notify: /org/gnome/nautilus/preferences/search-filter-time-type
(org.gnome.Nautilus:417794): dconf-DEBUG: 22:34:24.296: change_fast
(org.gnome.Nautilus:417794): dconf-DEBUG: 22:34:24.296: change_notify: /org/gnome/nautilus/preferences/search-filter-time-type
** (org.gnome.Nautilus:417794): DEBUG: 22:34:24.338: nautilus_window_set_active_slot: ../src/nautilus-window.c:1700: Setting new slot 0x856480 as active, old slot inactive (nil)
(org.gnome.Nautilus:417794): dconf-DEBUG: 22:34:25.330: change_fast
(org.gnome.Nautilus:417794): dconf-DEBUG: 22:34:25.584: watch_fast: "/org/gnome/desktop/thumbnailers/" (establishing: 0, active: 0)
(org.gnome.Nautilus:417794): dconf-DEBUG: 22:34:25.584: watch_established: "/org/gnome/desktop/thumbnailers/" (establishing: 1)
** (org.gnome.Nautilus:417794): DEBUG: 22:34:40.420: end_location_change: ../src/nautilus-window-slot.c:2096: Finished loading window for uri file:///home/asbachb
(org.gnome.Nautilus:417794): Tracker-DEBUG: 22:34:50.406: Freed 1 readonly interfaces
```
(I wonder if we're all talking about the same issue)
