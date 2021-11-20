From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Screen sharing does not work on kde wayland + pipewire
Date: Sat, 20 Nov 2021 15:46:27 +0000
Message-ID: <145174.c974669171@nixpkgs.nixlore.dev>
In-Reply-To: <145174@nixpkgs.nixlore.dev>
References: <145174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145174#issuecomment-974669171
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So here is what I've found following https://community.kde.org/Guidelines_and_HOWTOs/Flatpak#Debugging_portals
```
QT_LOGGING_RULES='xdg-desktop*.debug=true' result/libexec/xdg-desktop-portal-kde                                                                                                                                                                                     
QSocketNotifier: Can only be used with threads started with QThread
xdp-kde: Desktop portal registered successfully
xdp-kde-wayland-integration: Registry initialized
xdp-kde-wayland-integration: Adding output:
xdp-kde-wayland-integration:     manufacturer:  "SHP"
xdp-kde-wayland-integration:     model:  "eDP-1-LQ173M1JW04"
xdp-kde-wayland-integration:     resolution:  QSize(1920, 1080)
xdp-kde-wayland-integration: Adding output:
xdp-kde-wayland-integration:     manufacturer:  "SHP"
xdp-kde-wayland-integration:     model:  "eDP-1-LQ173M1JW04"
xdp-kde-wayland-integration:     resolution:  QSize(1920, 1080)
xdp-kde-screencast: CreateSession called with parameters:
xdp-kde-screencast:     handle:  "/org/freedesktop/portal/desktop/request/1_61/obs1"
xdp-kde-screencast:     session_handle:  "/org/freedesktop/portal/desktop/session/1_61/obs1"
xdp-kde-screencast:     app_id:  ""
xdp-kde-screencast:     options:  QMap()
xdp-kde-screencast: zkde_screencast_unstable_v1 does not seem to be available
xdp-kde-session: "org.freedesktop.impl.portal.Session"
xdp-kde-session: "Close"
xdp-kde-session: "/org/freedesktop/portal/desktop/session/1_61/obs1"
xdp-kde-screencast: CreateSession called with parameters:
xdp-kde-screencast:     handle:  "/org/freedesktop/portal/desktop/request/1_61/obs2"
xdp-kde-screencast:     session_handle:  "/org/freedesktop/portal/desktop/session/1_61/obs2"
xdp-kde-screencast:     app_id:  ""
xdp-kde-screencast:     options:  QMap()
xdp-kde-screencast: zkde_screencast_unstable_v1 does not seem to be available
xdp-kde-session: "org.freedesktop.impl.portal.Session"
xdp-kde-session: "Close"
xdp-kde-session: "/org/freedesktop/portal/desktop/session/1_61/obs2"
xdp-kde-screencast: CreateSession called with parameters:
xdp-kde-screencast:     handle:  "/org/freedesktop/portal/desktop/request/1_61/obs3"
xdp-kde-screencast:     session_handle:  "/org/freedesktop/portal/desktop/session/1_61/obs3"
xdp-kde-screencast:     app_id:  ""
xdp-kde-screencast:     options:  QMap()
xdp-kde-screencast: zkde_screencast_unstable_v1 does not seem to be available
xdp-kde-session: "org.freedesktop.impl.portal.Session"
xdp-kde-session: "Close"
xdp-kde-session: "/org/freedesktop/portal/desktop/session/1_61/obs3"
xdp-kde-background: GetAppState called: no parameters
```

```
G_MESSAGES_DEBUG=all /nix/store/brvz5mvscxf9aa7nw5mnq18lrcy77504-xdg-desktop-portal-1.10.1/libexec/xdg-desktop-portal --verbose --replace                                                                                                                           
XDP: load portals from /nix/store/00ppsg2k97i6br960p24npz6wvzwxrn0-xdg-portals/share/xdg-desktop-portal/portals
(/nix/store/brvz5mvscxf9aa7nw5mnq18lrcy77504-xdg-desktop-portal-1.10.1/libexec/xdg-desktop-portal:1641245): GLib-GIO-DEBUG: 16:42:56.047: _g_io_module_get_default: Found default implementation local (GLocalVfs) for ‘gio-vfs’
XDP: loading /nix/store/00ppsg2k97i6br960p24npz6wvzwxrn0-xdg-portals/share/xdg-desktop-portal/portals/kde.portal
XDP: portal implementation for KDE
XDP: portal implementation supports org.freedesktop.impl.portal.Access
XDP: portal implementation supports org.freedesktop.impl.portal.Account
XDP: portal implementation supports org.freedesktop.impl.portal.AppChooser
XDP: portal implementation supports org.freedesktop.impl.portal.Background
XDP: portal implementation supports org.freedesktop.impl.portal.Email
XDP: portal implementation supports org.freedesktop.impl.portal.FileChooser
XDP: portal implementation supports org.freedesktop.impl.portal.Inhibit
XDP: portal implementation supports org.freedesktop.impl.portal.Notification
XDP: portal implementation supports org.freedesktop.impl.portal.Print
XDP: portal implementation supports org.freedesktop.impl.portal.ScreenCast
XDP: portal implementation supports org.freedesktop.impl.portal.Screenshot
XDP: portal implementation supports org.freedesktop.impl.portal.RemoteDesktop
XDP: portal implementation supports org.freedesktop.impl.portal.Settings
(/nix/store/brvz5mvscxf9aa7nw5mnq18lrcy77504-xdg-desktop-portal-1.10.1/libexec/xdg-desktop-portal:1641245): GLib-GIO-DEBUG: 16:42:56.053: Failed to initialize portal (GMemoryMonitorPortal) for gio-memory-monitor: Not using portals
(/nix/store/brvz5mvscxf9aa7nw5mnq18lrcy77504-xdg-desktop-portal-1.10.1/libexec/xdg-desktop-portal:1641245): GLib-GIO-DEBUG: 16:42:56.053: _g_io_module_get_default: Found default implementation dbus (GMemoryMonitorDBus) for ‘gio-memory-monitor’
XDP: providing portal org.freedesktop.portal.MemoryMonitor
(/nix/store/brvz5mvscxf9aa7nw5mnq18lrcy77504-xdg-desktop-portal-1.10.1/libexec/xdg-desktop-portal:1641245): GLib-GIO-DEBUG: 16:42:56.053: Failed to initialize portal (GPowerProfileMonitorPortal) for gio-power-profile-monitor: Not using portals
(/nix/store/brvz5mvscxf9aa7nw5mnq18lrcy77504-xdg-desktop-portal-1.10.1/libexec/xdg-desktop-portal:1641245): GLib-GIO-DEBUG: 16:42:56.053: _g_io_module_get_default: Found default implementation dbus (GPowerProfileMonitorDBus) for ‘gio-power-profile-monitor’
XDP: providing portal org.freedesktop.portal.PowerProfileMonitor
(/nix/store/brvz5mvscxf9aa7nw5mnq18lrcy77504-xdg-desktop-portal-1.10.1/libexec/xdg-desktop-portal:1641245): GLib-GIO-DEBUG: 16:42:56.053: Failed to initialize portal (GNetworkMonitorPortal) for gio-network-monitor: Not using portals
(/nix/store/brvz5mvscxf9aa7nw5mnq18lrcy77504-xdg-desktop-portal-1.10.1/libexec/xdg-desktop-portal:1641245): GLib-GIO-DEBUG: 16:42:56.054: _g_io_module_get_default: Found default implementation networkmanager (GNetworkMonitorNM) for ‘gio-network-monitor’
XDP: providing portal org.freedesktop.portal.NetworkMonitor
(/nix/store/brvz5mvscxf9aa7nw5mnq18lrcy77504-xdg-desktop-portal-1.10.1/libexec/xdg-desktop-portal:1641245): GLib-GIO-DEBUG: 16:42:56.058: _g_io_module_get_default: Found default implementation dconf (DConfSettingsBackend) for ‘gsettings-backend’
(/nix/store/brvz5mvscxf9aa7nw5mnq18lrcy77504-xdg-desktop-portal-1.10.1/libexec/xdg-desktop-portal:1641245): dconf-DEBUG: 16:42:56.058: watch_fast: "/system/proxy/" (establishing: 0, active: 0)
(/nix/store/brvz5mvscxf9aa7nw5mnq18lrcy77504-xdg-desktop-portal-1.10.1/libexec/xdg-desktop-portal:1641245): dconf-DEBUG: 16:42:56.058: watch_fast: "/system/proxy/http/" (establishing: 0, active: 0)
(/nix/store/brvz5mvscxf9aa7nw5mnq18lrcy77504-xdg-desktop-portal-1.10.1/libexec/xdg-desktop-portal:1641245): dconf-DEBUG: 16:42:56.058: watch_fast: "/system/proxy/https/" (establishing: 0, active: 0)
(/nix/store/brvz5mvscxf9aa7nw5mnq18lrcy77504-xdg-desktop-portal-1.10.1/libexec/xdg-desktop-portal:1641245): dconf-DEBUG: 16:42:56.058: watch_fast: "/system/proxy/ftp/" (establishing: 0, active: 0)
(/nix/store/brvz5mvscxf9aa7nw5mnq18lrcy77504-xdg-desktop-portal-1.10.1/libexec/xdg-desktop-portal:1641245): dconf-DEBUG: 16:42:56.058: watch_fast: "/system/proxy/socks/" (establishing: 0, active: 0)
(/nix/store/brvz5mvscxf9aa7nw5mnq18lrcy77504-xdg-desktop-portal-1.10.1/libexec/xdg-desktop-portal:1641245): dconf-DEBUG: 16:42:56.058: unwatch_fast: "/system/proxy/" (active: 0, establishing: 1)
(/nix/store/brvz5mvscxf9aa7nw5mnq18lrcy77504-xdg-desktop-portal-1.10.1/libexec/xdg-desktop-portal:1641245): dconf-DEBUG: 16:42:56.058: unwatch_fast: "/system/proxy/http/" (active: 0, establishing: 1)
(/nix/store/brvz5mvscxf9aa7nw5mnq18lrcy77504-xdg-desktop-portal-1.10.1/libexec/xdg-desktop-portal:1641245): dconf-DEBUG: 16:42:56.058: unwatch_fast: "/system/proxy/https/" (active: 0, establishing: 1)
(/nix/store/brvz5mvscxf9aa7nw5mnq18lrcy77504-xdg-desktop-portal-1.10.1/libexec/xdg-desktop-portal:1641245): dconf-DEBUG: 16:42:56.059: unwatch_fast: "/system/proxy/ftp/" (active: 0, establishing: 1)
(/nix/store/brvz5mvscxf9aa7nw5mnq18lrcy77504-xdg-desktop-portal-1.10.1/libexec/xdg-desktop-portal:1641245): dconf-DEBUG: 16:42:56.059: watch_established: "/system/proxy/" (establishing: 0)
(/nix/store/brvz5mvscxf9aa7nw5mnq18lrcy77504-xdg-desktop-portal-1.10.1/libexec/xdg-desktop-portal:1641245): dconf-DEBUG: 16:42:56.059: unwatch_fast: "/system/proxy/socks/" (active: 0, establishing: 1)
(/nix/store/brvz5mvscxf9aa7nw5mnq18lrcy77504-xdg-desktop-portal-1.10.1/libexec/xdg-desktop-portal:1641245): dconf-DEBUG: 16:42:56.059: watch_established: "/system/proxy/http/" (establishing: 0)
(/nix/store/brvz5mvscxf9aa7nw5mnq18lrcy77504-xdg-desktop-portal-1.10.1/libexec/xdg-desktop-portal:1641245): dconf-DEBUG: 16:42:56.059: watch_established: "/system/proxy/https/" (establishing: 0)
(/nix/store/brvz5mvscxf9aa7nw5mnq18lrcy77504-xdg-desktop-portal-1.10.1/libexec/xdg-desktop-portal:1641245): dconf-DEBUG: 16:42:56.059: watch_established: "/system/proxy/ftp/" (establishing: 0)
(/nix/store/brvz5mvscxf9aa7nw5mnq18lrcy77504-xdg-desktop-portal-1.10.1/libexec/xdg-desktop-portal:1641245): dconf-DEBUG: 16:42:56.059: watch_established: "/system/proxy/socks/" (establishing: 0)
(/nix/store/brvz5mvscxf9aa7nw5mnq18lrcy77504-xdg-desktop-portal-1.10.1/libexec/xdg-desktop-portal:1641245): GLib-GIO-DEBUG: 16:42:56.084: _g_io_module_get_default: Found default implementation libproxy (GLibproxyResolver) for ‘gio-proxy-resolver’
XDP: providing portal org.freedesktop.portal.ProxyResolver
XDP: providing portal org.freedesktop.portal.Trash
XDP: providing portal org.freedesktop.portal.GameMode
XDP: Using kde.portal for org.freedesktop.impl.portal.Settings
XDP: providing portal org.freedesktop.portal.Settings
XDP: Using kde.portal for org.freedesktop.impl.portal.FileChooser in KDE
XDP: providing portal org.freedesktop.portal.FileChooser
XDP: Using kde.portal for org.freedesktop.impl.portal.AppChooser in KDE
XDP: providing portal org.freedesktop.portal.OpenURI
XDP: Using kde.portal for org.freedesktop.impl.portal.Print in KDE
XDP: providing portal org.freedesktop.portal.Print
XDP: Using kde.portal for org.freedesktop.impl.portal.Screenshot in KDE
XDP: providing portal org.freedesktop.portal.Screenshot
XDP: Using kde.portal for org.freedesktop.impl.portal.Notification in KDE
XDP: providing portal org.freedesktop.portal.Notification
XDP: Using kde.portal for org.freedesktop.impl.portal.Inhibit in KDE
XDP: providing portal org.freedesktop.portal.Inhibit
XDP: Using kde.portal for org.freedesktop.impl.portal.Access in KDE
XDP: Using kde.portal for org.freedesktop.impl.portal.Background in KDE
XDP: providing portal org.freedesktop.portal.Device
XDP: providing portal org.freedesktop.portal.Location
XDP: providing portal org.freedesktop.portal.Camera
XDP: Starting background app monitor
XDP: providing portal org.freedesktop.portal.Background
XDP: Using kde.portal for org.freedesktop.impl.portal.Account in KDE
XDP: using org.freedesktop.impl.portal.Account at org.freedesktop.impl.portal.desktop.kde

XDP: providing portal org.freedesktop.portal.Account
XDP: Using kde.portal for org.freedesktop.impl.portal.Email in KDE
XDP: providing portal org.freedesktop.portal.Email
XDP: Using kde.portal for org.freedesktop.impl.portal.ScreenCast in KDE
XDP: providing portal org.freedesktop.portal.ScreenCast
XDP: Using kde.portal for org.freedesktop.impl.portal.RemoteDesktop in KDE
XDP: providing portal org.freedesktop.portal.RemoteDesktop
XDP: org.freedesktop.portal.Desktop acquired
XDP: screen cast session owned by ':1.61' created
XDP: screen cast session owned by ':1.61' closed
XDP: screen cast session owned by ':1.61' created
XDP: screen cast session owned by ':1.61' closed
XDP: screen cast session owned by ':1.61' created
XDP: screen cast session owned by ':1.61' closed
XDP: Checking background permissions
XDP: Checking background permissions
```
