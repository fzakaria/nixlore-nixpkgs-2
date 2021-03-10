From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pantheon: session crash when try to resume from suspend
Date: Wed, 10 Mar 2021 13:11:55 +0000
Message-ID: <115771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115771
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
session and all unsaved work gone

journal:
```
Mar 10 13:13:57 ethmoid avahi-daemon[907]: Interface wlp5s0.IPv4 no longer relevant for mDNS.
Mar 10 13:13:57 ethmoid systemd[1]: Started Network Manager Script Dispatcher Service.
Mar 10 13:13:57 ethmoid wpa_supplicant[1837]: nl80211: deinit ifname=p2p-dev-wlp5s0 disabled_11b_rates=0
Mar 10 13:13:57 ethmoid .io.elementary.[30107]: Source ID 9104 was not found when attempting to remove it
Mar 10 13:13:57 ethmoid .wingpanel-wrap[3895]: DisplayWidget.vala:159: Unknown network state, cannot show the good icon: NETWORK_STATE_FAILED_WIRED
Mar 10 13:13:57 ethmoid kernel: iwlwifi 0000:05:00.0: Applying debug destination EXTERNAL_DRAM
Mar 10 13:13:57 ethmoid wpa_supplicant[1837]: nl80211: deinit ifname=wlp5s0 disabled_11b_rates=0
Mar 10 13:13:57 ethmoid kernel: iwlwifi 0000:05:00.0: Applying debug destination EXTERNAL_DRAM
Mar 10 13:13:57 ethmoid .io.elementary.[22968]: Couldn't connect to accessibility bus: Failed to connect to socket /tmp/dbus-hiJWaewKws: Connection refused
Mar 10 13:13:57 ethmoid kernel: iwlwifi 0000:05:00.0: FW already configured (0) - re-configuring
Mar 10 13:13:57 ethmoid kernel: iwlwifi 0000:05:00.0: Applying debug destination EXTERNAL_DRAM
Mar 10 13:13:58 ethmoid kernel: iwlwifi 0000:05:00.0: Applying debug destination EXTERNAL_DRAM
Mar 10 13:13:58 ethmoid syncthing[3473]: [YWRW6] 13:13:58 INFO: TCP listener ([::]:22000) shutting down
Mar 10 13:13:58 ethmoid syncthing[3473]: [YWRW6] 13:13:58 INFO: Exiting
Mar 10 13:13:58 ethmoid systemd[1]: syncthing.service: Succeeded.
Mar 10 13:13:58 ethmoid systemd[1]: syncthing.service: Consumed 1h 4min 6.876s CPU time, no IP traffic.
Mar 10 13:13:58 ethmoid kernel: iwlwifi 0000:05:00.0: FW already configured (0) - re-configuring
Mar 10 13:13:58 ethmoid NetworkManager[912]: <warn>  [1615378438.1962] dns-sd-resolved[0060b31ecf51f570]: send-updates failed to update systemd-resolved: GDBus>
Mar 10 13:13:58 ethmoid io.elementary.wingpanel.desktop[22963]: Failed to register: GDBus.Error:org.freedesktop.DBus.Error.NoReply: Message recipient disconnec>
Mar 10 13:13:58 ethmoid .wingpanel-wrap[3895]: gtk_widget_destroy: assertion 'GTK_IS_WIDGET (widget)' failed
Mar 10 13:13:58 ethmoid NetworkManager[912]: <warn>  [1615378438.3333] sup-iface[6296d1a1f9ac3a73,1,wlp5s0]: call-p2p-cancel: failed with P2P cancel failed
Mar 10 13:13:58 ethmoid systemd[1]: syncthing.service: Scheduled restart job, restart counter is at 6.
Mar 10 13:13:58 ethmoid systemd[1]: Stopped Syncthing service.
Mar 10 13:13:58 ethmoid systemd[1]: syncthing.service: Consumed 1h 4min 6.876s CPU time, no IP traffic.
Mar 10 13:13:58 ethmoid systemd[1]: Started Syncthing service.
Mar 10 13:13:58 ethmoid syncthing[22990]: [start] 13:13:58 INFO: syncthing v1.8.0 "Fermium Flea" (go1.14.12 linux-amd64) nix@nix 1980-01-01 00:00:00 UTC [stnou>
Mar 10 13:13:58 ethmoid syncthing[22990]: [YWRW6] 13:13:58 INFO: My ID: YWRW6UX-77BCS7Z-BW3NCIZ-2P6EB2R-4BELP3L-OENVOQ4-PXH2ZBY-COVXZAM
Mar 10 13:13:58 ethmoid plank.desktop[19848]: [19848:19848:0310/131358.936441:ERROR:connection.cc(65)] X connection error received.
Mar 10 13:13:58 ethmoid .io.elementary.[3934]: io.elementary.notifications: Fatal IO error 11 (Resource temporarily unavailable) on X server :0.
Mar 10 13:13:58 ethmoid plank.desktop[26027]: The X11 connection broke (error 1). Did the X11 server die?
Mar 10 13:13:58 ethmoid .io.elementary.[30107]: .io.elementary.switchboard-wrapped_: Fatal IO error 104 (Connection reset by peer) on X server :0.
Mar 10 13:13:58 ethmoid .light-locker-w[3938]: light-locker: Fatal IO error 104 (Connection reset by peer) on X server :0.
Mar 10 13:13:58 ethmoid .gala-daemon-wr[3925]: gala-daemon: Fatal IO error 11 (Resource temporarily unavailable) on X server :0.
Mar 10 13:13:58 ethmoid .gsd-wacom-wrap[3772]: gsd-wacom: Fatal IO error 11 (Resource temporarily unavailable) on X server :0.
Mar 10 13:13:58 ethmoid kernel: .keepassxc-wrap[26027]: segfault at 8 ip 00007fca9fddaeb7 sp 00007ffcb726d3a8 error 6 in libQt5Core.so.5.15.2[7fca9fd9d000+30d0>
Mar 10 13:13:58 ethmoid kernel: Code: 06 b8 01 00 00 00 c3 48 83 f8 03 77 05 e9 71 fe ff ff 48 89 c7 e9 c9 00 00 00 90 0f 1f 84 00 00 00 00 00 31 c0 ba 01 00 0>
Mar 10 13:13:58 ethmoid .wingpanel-wrap[3895]: .wingpanel-wrapped_: Fatal IO error 11 (Resource temporarily unavailable) on X server :0.
Mar 10 13:13:58 ethmoid plank[3894]: plank: Fatal IO error 104 (Connection reset by peer) on X server :0.
Mar 10 13:13:58 ethmoid systemd[1]: Stopping Session 13 of user davidak.
Mar 10 13:13:58 ethmoid gnome-session[3718]: gnome-session-binary[3718]: WARNING: App 'pantheon-org.gnome.SettingsDaemon.Wacom.desktop' exited with code 1
Mar 10 13:13:58 ethmoid gnome-session-binary[3718]: WARNING: App 'pantheon-org.gnome.SettingsDaemon.Wacom.desktop' exited with code 1
Mar 10 13:13:58 ethmoid .bamfdaemon-wra[3906]: bamfdaemon: Fatal IO error 11 (Resource temporarily unavailable) on X server :0.
Mar 10 13:13:58 ethmoid sudo[5369]: pam_unix(sudo:session): session closed for user root
Mar 10 13:13:58 ethmoid kernel: rfkill: input handler enabled
Mar 10 13:13:58 ethmoid .nm-applet-wrap[3726]: nm-applet: Fatal IO error 11 (Resource temporarily unavailable) on X server :0.
Mar 10 13:13:59 ethmoid systemd[31453]: bamfdaemon.service: Main process exited, code=exited, status=1/FAILURE
Mar 10 13:13:59 ethmoid systemd[31453]: bamfdaemon.service: Failed with result 'exit-code'.
Mar 10 13:13:59 ethmoid systemd[31453]: nm-applet.service: Main process exited, code=exited, status=1/FAILURE
Mar 10 13:13:59 ethmoid systemd[31453]: nm-applet.service: Failed with result 'exit-code'.
...
```
Here is another log: https://gist.github.com/davidak/e3feae09909844c3b954d5819260fbcc

**To Reproduce**
Steps to reproduce the behavior:
1. suspend
2. hit enter to get login
3. login
4. the login might fail, even with the correct password
5. login again
6. you get a new session

**Expected behavior**
just resume from suspend. use previous session

**Additional context**
I had this issue before **on this device**, so i didn't use suspend a long time. It's a Lenovo L470 notebook. Right now i have just one external display connected.
https://codeberg.org/davidak/nixos-config/src/branch/master/machines/ethmoid/configuration.nix

The difference is that it now also happens without an external display connected. The workaround to disconnect the displays before suspending don't work anymore. So, rather logout and suspend then.

Related issue: https://github.com/NixOS/nixpkgs/issues/60082

It is not reproducible on my [Workstation](https://davidak.de/uses/#workstation) which uses the latest mainline kernel. It has 2 displays connected.

>In elementary OS 6, we’ve replaced Light Locker with our own “screen shield” implementation. This implementation leans more heavily on features provided by GNOME Settings Daemon and brings greater compatibility with third-party apps.

Source: https://blog.elementary.io/platform-changes-in-elementary-os-6/

Might that fix it? How is your plan to upgrade to elementary 6?

**Notify maintainers**
@worldofpeace

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.95, NixOS, 20.09.3009.8e78c2cfbae (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"home-manager-20.09, nixos-20.09.3009.8e78c2cfbae, nixos-hardware, nixos-unstable-21.03pre268835.8c8731330b5"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/115771
