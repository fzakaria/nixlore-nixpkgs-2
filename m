From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd crashed: unable to suspend/shutdown
Date: Fri, 08 Jan 2021 04:25:15 +0000
Message-ID: <108746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108746
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When i click **Suspend** in the menu, everything freezes for some seconds. I can only move the mouse cursor.

In the syslog, i get this messages:
```
Jan 08 04:56:20 gaming .wingpanel-wrap[1990]: Indicator.vala:179: Unable to suspend: Timeout was reached
Jan 08 04:56:20 gaming systemd-logind[829]: Failed to get load state of suspend.target: Connection timed out
Jan 08 04:56:20 gaming dbus-daemon[792]: [system] Failed to activate service 'org.freedesktop.systemd1': timed out (service_start_timeout=25000ms)
Jan 08 04:56:20 gaming .gala-wrapped[1939]: meta_window_is_focusable: assertion '!window->unmanaging' failed
```
So it looks diffenent than https://github.com/NixOS/nixpkgs/issues/60496.

Is it possible that systemd crashed or parts of it and the system is still usable? I can still start and use programs.
```
[root@gaming:~]# dmesg -T
...
[Thu Jan  7 19:31:25 2021] systemd[1]: segfault at 55f38ff4cc52 ip 000055f6cff15d71 sp 00007ffca37ecbb0 error 4 in systemd[55f6cfe91000+cf000]
[Thu Jan  7 19:31:25 2021] Code: 83 ec 08 48 85 ff 0f 84 d5 00 00 00 89 f5 85 f6 0f 8e f3 00 00 00 48 8b 07 48 89 fb 4c 63 ee f7 dd 48 89 da 4c 89 ee 4c 63 e5 <48> 8b b8 d8 00 00 00 e8 93 ec f7 ff 48 8b 03 4c 89 e6 48 8b b8 d8

[root@gaming:~]# journalctl
...
Jan 07 19:31:23 gaming systemd[1]: Started Network Manager Script Dispatcher Service.
Jan 07 19:31:23 gaming .gsd-sharing-wr[1838]: Failed to StopUnit service: GDBus.Error:org.freedesktop.systemd1.NoSuchUnit: Unit gnome-user-share-webdav.service not loaded.
Jan 07 19:31:23 gaming .gsd-sharing-wr[1838]: Failed to StopUnit service: GDBus.Error:org.freedesktop.systemd1.NoSuchUnit: Unit gnome-remote-desktop.service not loaded.
Jan 07 19:31:23 gaming .gsd-sharing-wr[1838]: Failed to StopUnit service: GDBus.Error:org.freedesktop.systemd1.NoSuchUnit: Unit vino-server.service not loaded.
Jan 07 19:31:23 gaming dnsmasq[1334]: reading /etc/resolv.conf
Jan 07 19:31:23 gaming dnsmasq[1334]: using nameserver 127.0.0.53#53
Jan 07 19:31:23 gaming dnsmasq[1334]: reading /etc/resolv.conf
Jan 07 19:31:23 gaming dnsmasq[1334]: using nameserver 127.0.0.53#53
Jan 07 19:31:23 gaming dnsmasq[1334]: reading /etc/resolv.conf
Jan 07 19:31:23 gaming dnsmasq[1334]: using nameserver 127.0.0.53#53
Jan 07 19:31:23 gaming dnsmasq[1334]: reading /etc/resolv.conf
Jan 07 19:31:23 gaming dnsmasq[1334]: using nameserver 127.0.0.53#53
Jan 07 19:31:23 gaming dnsmasq[1334]: reading /etc/resolv.conf
Jan 07 19:31:23 gaming dnsmasq[1334]: using nameserver 127.0.0.53#53
Jan 07 19:31:23 gaming dnsmasq[1334]: reading /etc/resolv.conf
Jan 07 19:31:23 gaming dnsmasq[1334]: using nameserver 127.0.0.53#53
Jan 07 19:31:23 gaming dnsmasq[1334]: reading /etc/resolv.conf
Jan 07 19:31:23 gaming dnsmasq[1334]: using nameserver 127.0.0.53#53
Jan 07 19:31:23 gaming dnsmasq[1334]: reading /etc/resolv.conf
Jan 07 19:31:23 gaming dnsmasq[1334]: using nameserver 127.0.0.53#53
Jan 07 19:31:23 gaming dnsmasq[1334]: reading /etc/resolv.conf
Jan 07 19:31:23 gaming dnsmasq[1334]: using nameserver 127.0.0.53#53
Jan 07 19:31:23 gaming dnsmasq[1334]: reading /etc/resolv.conf
Jan 07 19:31:23 gaming dnsmasq[1334]: using nameserver 127.0.0.53#53
Jan 07 19:31:23 gaming plank.desktop[13502]: ** (steam:97): WARNING **: 19:31:23.777: Ignoring invalid property 'autoconnect-priority'
Jan 07 19:31:23 gaming plank.desktop[13502]: ** (steam:97): WARNING **: 19:31:23.777: Ignoring invalid property 'interface-name'
Jan 07 19:31:23 gaming plank.desktop[13502]: ** (steam:97): WARNING **: 19:31:23.777: Unknown setting 'proxy'
Jan 07 19:31:23 gaming plank.desktop[13502]: ** (steam:97): WARNING **: 19:31:23.777: Ignoring invalid property 'route-data'
Jan 07 19:31:23 gaming plank.desktop[13502]: ** (steam:97): WARNING **: 19:31:23.777: Ignoring invalid property 'address-data'
Jan 07 19:31:23 gaming plank.desktop[13502]: ** (steam:97): WARNING **: 19:31:23.777: Ignoring invalid property 'route-data'
Jan 07 19:31:23 gaming plank.desktop[13502]: ** (steam:97): WARNING **: 19:31:23.777: Ignoring invalid property 'address-data'
Jan 07 19:31:25 gaming lightdm[30010]: gkr-pam: unable to locate daemon control file
Jan 07 19:31:25 gaming lightdm[30010]: gkr-pam: stashed password to try later in open session
Jan 07 19:31:25 gaming kernel: rfkill: input handler disabled
Jan 07 19:31:25 gaming systemd[1]: Stopping Session c14 of user lightdm.
Jan 07 19:31:25 gaming kernel: systemd[1]: segfault at 55f38ff4cc52 ip 000055f6cff15d71 sp 00007ffca37ecbb0 error 4 in systemd[55f6cfe91000+cf000]
Jan 07 19:31:25 gaming kernel: Code: 83 ec 08 48 85 ff 0f 84 d5 00 00 00 89 f5 85 f6 0f 8e f3 00 00 00 48 8b 07 48 89 fb 4c 63 ee f7 dd 48 89 da 4c 89 ee 4c 63 e5 <48> 8b b8 d8 00 00 00 e8 93 ec f7 ff 48 8b 03 4c 89 e6 48 8b b8 d8
Jan 07 19:31:25 gaming systemd-coredump[30047]: Due to PID 1 having crashed coredump collection will now be turned off.
Jan 07 19:31:29 gaming syncthing[29779]: [7D36T] 19:31:29 INFO: Detected 0 NAT services
Jan 07 19:31:30 gaming systemd-coredump[30047]: Cannot resolve systemd-coredump user. Proceeding to dump core as root: No such process
Jan 07 19:31:30 gaming systemd-coredump[30047]: Process 30046 (systemd) of user 0 dumped core.
Jan 07 19:31:30 gaming systemd[1]: Caught <SEGV>, dumped core as pid 30046.
Jan 07 19:31:30 gaming systemd[1]: Freezing execution.
Jan 07 19:31:38 gaming io.elementary.wingpanel.desktop[3549]: JavaScript error: https://accounts.hetzner.com/logout?post_logout_redirect_uri=https%3A%2F%2Fconsole.hetzner.cloud&id_token_hint=eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiJ9.eyJpc3MiOiJodHRwczpcL1wvYWNjb3VudHMuaGV0em5lci5jb20iLCJzdWIiOiJLMDIxODgzMzgxNyIsImF1ZCI6ImNsb3VkXzQyMCIsImlhdCI6MTYwOTk3NzgxNiwiZXhwIjo>
Jan 07 19:31:39 gaming .gala-wrapped[1939]: meta_window_is_focusable: assertion '!window->unmanaging' failed
Jan 07 19:31:39 gaming .gsd-color-wrap[1843]: could not find device: property match 'XRANDR_name'='HDMI-A-1' does not exist
Jan 07 19:31:39 gaming .gsd-color-wrap[1843]: failed to connect to device: Failed to connect to missing device /org/freedesktop/ColorManager/devices/xrandr_Samsung_Electric_Company_SyncMaster_H9FS612757_lightdm_78
Jan 07 19:31:39 gaming .gsd-color-wrap[1843]: failed to connect to device: Failed to connect to missing device /org/freedesktop/ColorManager/devices/xrandr_Samsung_Electric_Company_SyncMaster_H9FS612757_lightdm_78
Jan 07 19:31:39 gaming .gsd-color-wrap[1843]: failed to connect to device: Failed to connect to missing device /org/freedesktop/ColorManager/devices/xrandr_Dell_Inc__DELL_UP2716D_XGFMF59C704L_lightdm_78
Jan 07 19:31:39 gaming .gsd-color-wrap[1843]: failed to connect to device: Failed to connect to missing device /org/freedesktop/ColorManager/devices/xrandr_Dell_Inc__DELL_UP2716D_XGFMF59C704L_lightdm_78
Jan 07 19:31:39 gaming .gala-wrapped[1939]: meta_window_is_focusable: assertion '!window->unmanaging' failed
Jan 07 19:31:45 gaming dbus-daemon[792]: [system] Failed to activate service 'org.bluez': timed out (service_start_timeout=25000ms)
Jan 07 19:31:45 gaming pulseaudio[30020]: GetManagedObjects() failed: org.freedesktop.DBus.Error.TimedOut: Failed to activate service 'org.bluez': timed out (service_start_timeout=25000ms)

[root@gaming:~]# systemctl 
Failed to list units: Connection timed out

[root@gaming:~]# systemctl is-system-running
Failed to query system state: Connection timed out
unknown

[root@gaming:~]# systemctl --system
Failed to list units: Connection timed out

[root@gaming:~]# systemctl status 1
Failed to get unit for PID 1: Connection timed out

[root@gaming:~]# systemctl list-units --failed
Failed to list units: Failed to activate service 'org.freedesktop.systemd1': timed out (service_start_timeout=25000ms)
```
Same for shutdown:
```

Jan 08 05:37:38 gaming .wingpanel-wrap[1990]: Indicator.vala:220: Unable to open shutdown dialog: Timeout was reached
Jan 08 05:37:41 gaming dbus-daemon[792]: [system] Failed to activate service 'org.freedesktop.systemd1': timed out (service_start_timeout=25000ms)
Jan 08 05:37:41 gaming gnome-session-binary[1741]: WARNING: Shutdown failed: GDBus.Error:org.freedesktop.DBus.Error.Timeout: Connection timed out
Jan 08 05:37:41 gaming gnome-session[1741]: gnome-session-binary[1741]: WARNING: Shutdown failed: GDBus.Error:org.freedesktop.DBus.Error.Timeout: Connection timed out
Jan 08 05:37:41 gaming systemd-logind[829]: Failed to get load state of poweroff.target: Failed to activate service 'org.freedesktop.systemd1': timed out (service_start_timeout=25000ms)
Jan 08 05:37:41 gaming gnome-session-binary[1741]: Entering running state
```
logout did work. i saw a black screen for 10 seconds before the login screen appeared. after login, i saw a grey background (not my wallpaper) and the menu bar with the right indicators (volume, power, ...) but not the application menu. also dock was missing... after 5 seconds or so the screen "something went wrong" appeared and i clicked the button there... that did not lead me to the login as expected, but i had a working session with dock etc... but after a minute or so, i lost the session and was back in the login screen

**Workaround** you have to hard shutdown your computer by pressing the power button for 10 seconds...

**To Reproduce**
Steps to reproduce the behavior:
1. click **Suspend** in the menu

**Expected behavior**
be able to suspend

**Additional context**
Config.: https://codeberg.org/davidak/nixos-config/src/commit/26ba1313d71ee74b71058e5d9a472078583b8ccb/machines/gaming/configuration.nix

i did expereance a crash of firefox 2 times before this happened... maybe because i have too many tabs open and the ram was to full. with chromium, just the browser crashes. maybe firefox make the whole system unstable?

**Notify maintainers**
@worldofpeace

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.1, NixOS, 21.03.git.173696f216f (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"home-manager-20.09, nixos-20.09.2344.a3a3dda3bac, nixos-hardware, nixos-unstable-21.03pre257780.e9158eca70a"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/108746
