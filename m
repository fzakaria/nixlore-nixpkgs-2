From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/gnome-settings-daemon: pick up correct .wants directories
Date: Fri, 07 Jan 2022 12:42:37 +0000
Message-ID: <153840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153840
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Maybe those GSD components are managed in `/etc/systemd/user/gnome-session@gnome.target.d/gnome.session.conf` instead now...


##### g-s-d 41

```
# bobby285271 @ inspiron in /nix/store/iqzy2a6wn9bq9hqx7pqx0a153s5xlnwp-gnome-settings-daemon-41.0 [20:31:00] 
$ find | grep wants
./share/systemd/user/gnome-session-x11-services-ready.target.wants
./share/systemd/user/gnome-session-x11-services-ready.target.wants/org.gnome.SettingsDaemon.XSettings.service
./share/systemd/user/gnome-session-x11-services.target.wants
./share/systemd/user/gnome-session-x11-services.target.wants/org.gnome.SettingsDaemon.XSettings.service
```

##### g-s-d 3.34

```
# bobby285271 @ inspiron in /nix/store/armzljlnsvc1gn0nq0bncb9lf8fy32zy-gnome-settings-daemon-3.34.0 [20:31:03] 
$ find | grep wants
./lib/systemd/user/gnome-session-initialized.target.wants
./lib/systemd/user/gnome-session-initialized.target.wants/gsd-a11y-settings.target
./lib/systemd/user/gnome-session-initialized.target.wants/gsd-color.target
./lib/systemd/user/gnome-session-initialized.target.wants/gsd-datetime.target
./lib/systemd/user/gnome-session-initialized.target.wants/gsd-power.target
./lib/systemd/user/gnome-session-initialized.target.wants/gsd-housekeeping.target
./lib/systemd/user/gnome-session-initialized.target.wants/gsd-keyboard.target
./lib/systemd/user/gnome-session-initialized.target.wants/gsd-media-keys.target
./lib/systemd/user/gnome-session-initialized.target.wants/gsd-screensaver-proxy.target
./lib/systemd/user/gnome-session-initialized.target.wants/gsd-sharing.target
./lib/systemd/user/gnome-session-initialized.target.wants/gsd-sound.target
./lib/systemd/user/gnome-session-initialized.target.wants/gsd-smartcard.target
./lib/systemd/user/gnome-session-initialized.target.wants/gsd-wacom.target
./lib/systemd/user/gnome-session-initialized.target.wants/gsd-print-notifications.target
./lib/systemd/user/gnome-session-initialized.target.wants/gsd-rfkill.target
./lib/systemd/user/gnome-session-initialized.target.wants/gsd-wwan.target
./lib/systemd/user/gnome-session-x11-services.target.wants
./lib/systemd/user/gnome-session-x11-services.target.wants/gsd-xsettings.target
```
###### Things done

- Asked ofborg to test gnome and gnome-xorg.
- On NixOS 22.05.20220107.[0c56bdf](https://github.com/NixOS/nixpkgs/pull/153840/commits/0c56bdf5ff8535261a6c504f1e99f8eb640302ad) (GNOME and GNOME on Xorg):
  - Ran `systemctl --user | grep SettingsDaemon` 
  - Checked if the media keys are working.


![2022-01-07 21-54-23 的屏幕截图](https://user-images.githubusercontent.com/20080233/148553800-56139a89-3c8a-4fac-9372-e56fa4ccd8bd.png)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/153840
base-commit: 85a078a25d7d41d805ef5fb3e90af7476d5fefd4
