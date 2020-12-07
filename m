From: "rb2k" <rb2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update idevicerestore to 1.0.0 (+ required libraries to latest stable releases)
Date: Mon, 07 Dec 2020 00:54:45 +0000
Message-ID: <105846.c739603360@nixpkgs.nixlore.dev>
In-Reply-To: <105846@nixpkgs.nixlore.dev>
References: <105846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105846#issuecomment-739603360
X-GitHub-Login: rb2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My linux based nixpkgs-review run finished and I think this means 'everything ok'?:

```
marc@thesilence:~/nixpkgs> nixpkgs-review pr 105846
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/105846/head:refs/nixpkgs-review/1
$ git worktree add /home/marc/.cache/nixpkgs-review/pr-105846-9/nixpkgs 30526f59a11838a45af8031c90ebf818aa74225e
Preparing worktree (detached HEAD 30526f59a11)
Updating files: 100% (23446/23446), done.
HEAD is now at 30526f59a11 ocamlPackages.lambdasoup: 0.7.1 -> 0.7.2
$ nix-env -f /home/marc/.cache/nixpkgs-review/pr-105846-9/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit 51f54e1a5de9fe815dd42198c6d1efac6d384cca
Automatic merge went well; stopped before committing as requested
$ nix-env -f /home/marc/.cache/nixpkgs-review/pr-105846-9/nixpkgs -qaP --xml --out-path --show-trace --meta
151 packages updated:
adapta-gtk-theme almanah atom atom-beta bubblemail calls cheese chrome-gnome-shell cinnamon-common cinnamon-control-center cinnamon-gsettings-overrides cinnamon-screensaver cinnamon-session cinnamon-settings-daemon cjs-unstable clementine-blob clementine-free clight dropbox-cli elementary-calendar elementary-dpms-helper elementary-greeter elementary-gsettings-desktop-schemas elementary-music elementary-planner elementary-session-settings-unstable elementary-settings-daemon empathy eolie evolution evolution-data-server evolution-data-server evolution-ews extra-elementary-contracts far2l feedreader file-roller folks gala geary gfbgraph gigolo gnome-applets gnome-books gnome-boxes gnome-calendar gnome-contacts gnome-control-center gnome-disk-utility gnome-documents gnome-flashback gnome-initial-setup gnome-maps gnome-music gnome-notes gnome-online-accounts gnome-online-miners gnome-panel gnome-photos gnome-power-manager gnome-recipes gnome-session gnome-settings-daemon gnome-shell gnome-shell-extension-EasyScreenCast-unstable gnome-shell-extension-night-theme-switcher gnome-shell-gsconnect gnome-shell-pomodoro gnome-shell-system-monitor gnome-software gnome-terminal gnome-todo gnome-tweaks gnome-user-share gpaste grilo-plugins gtkpod gvfs gvfs gvfs ideviceinstaller (2018-10-01 → 1.1.1) idevicerestore (2019-12-26 → 1.0.0) ifuse (2018-10-08 → 1.1.4) kodi kodi kodi kodi-platform kodi-plugin-inputstream-adaptive kodi-plugin-peripheral.joystick kodi-plugin-peripheral.steamcontroller kodi-plugin-pvr-hdhomerun kodi-plugin-pvr-hts kodi-plugin-pvr-iptvsimple kodi-plugin-vfs.libarchive kodi-plugin-vfs.sftp kodi-wayland kodi-wayland-with-plugins kodi-with-plugins kodi-with-plugins kodi-with-plugins libgdata libgpod libimobiledevice (2020-01-20 → 1.3.0) libirecovery (2020-01-14 → 1.0.0) libplist (2019-04-04 → 2.2.0) libusbmuxd (2019-03-23 → 2.0.2) libzapojit mailnag mate-applets mate-power-manager mate-tweak mixxx monitor mutter mutter nautilus nautilus-python rabbitvcs shotwell switchboard switchboard-plug-mouse-touchpad switchboard-plug-pantheon-shell switchboard-plug-power thermald thunar thunar thunar-archive-plugin thunar-dropbox totem tracker-miners upower usbmuxd (2019-11-11 → 1.1.1) wingpanel wingpanel wingpanel-applications-menu wingpanel-indicator-bluetooth-unstable wingpanel-indicator-datetime wingpanel-indicator-keyboard wingpanel-indicator-network wingpanel-indicator-nightlight wingpanel-indicator-notifications wingpanel-indicator-power wingpanel-indicator-session-unstable wingpanel-indicator-sound xdg-desktop-portal-gtk xfce4-power-manager xfce4-settings xfce4-weather-plugin xfdesktop xmonad-log-applet-gnomeflashback-unstable xmonad-log-applet-gnomeflashback-unstable

$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/marc/.cache/nixpkgs-review/pr-105846-9/build.nix

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/105846

4 packages marked as broken and skipped:
gnome3.gnome-books gnome3.gnome-documents xmonad_log_applet xmonad_log_applet_gnome3

143 packages built:
adapta-gtk-theme almanah atom atom-beta bubblemail calls chrome-gnome-shell cinnamon.cinnamon-common cinnamon.cinnamon-control-center cinnamon.cinnamon-gsettings-overrides cinnamon.cinnamon-screensaver cinnamon.cinnamon-session cinnamon.cinnamon-settings-daemon cinnamon.cjs clementine clementineUnfree clight dropbox-cli elementary-planner empathy eolie evolution-data-server evolution-ews far2l feedreader folks gfbgraph gnome-online-accounts gnome-photos gnome-recipes gnome2.gvfs gnome3.bijiben gnome3.cheese gnome3.evolution gnome3.file-roller gnome3.geary gnome3.gnome-applets gnome3.gnome-boxes gnome3.gnome-calendar gnome3.gnome-contacts gnome3.gnome-control-center gnome3.gnome-disk-utility gnome3.gnome-flashback gnome3.gnome-initial-setup gnome3.gnome-maps gnome3.gnome-music gnome3.gnome-online-miners gnome3.gnome-panel gnome3.gnome-power-manager gnome3.gnome-session gnome3.gnome-settings-daemon gnome3.gnome-shell gnome3.gnome-software gnome3.gnome-terminal gnome3.gnome-todo gnome3.gnome-tweak-tool gnome3.gnome-user-share gnome3.gpaste gnome3.grilo-plugins gnome3.gvfs gnome3.libgdata gnome3.libzapojit gnome3.mutter gnome3.mutter334 gnome3.nautilus gnome3.nautilus-python gnome3.pomodoro gnome3.shotwell gnome3.totem gnome3.tracker-miners gnomeExtensions.easyScreenCast gnomeExtensions.gsconnect gnomeExtensions.night-theme-switcher gnomeExtensions.system-monitor gtkpod ideviceinstaller idevicerestore ifuse kodi kodi-gbm kodi-wayland kodiGBM kodiPlain kodiPlainWayland kodiPlugins.inputstream-adaptive kodiPlugins.joystick kodiPlugins.kodi-platform kodiPlugins.pvr-hdhomerun kodiPlugins.pvr-hts kodiPlugins.pvr-iptvsimple kodiPlugins.steam-controller kodiPlugins.vfs-libarchive kodiPlugins.vfs-sftp libgpod libimobiledevice libirecovery libplist libusbmuxd mailnagWithPlugins mate.mate-applets mate.mate-power-manager mate.mate-tweak mixxx monitor pantheon.elementary-calendar pantheon.elementary-dpms-helper pantheon.elementary-greeter pantheon.elementary-gsettings-schemas pantheon.elementary-music pantheon.elementary-session-settings pantheon.elementary-settings-daemon pantheon.extra-elementary-contracts pantheon.gala pantheon.switchboard-plug-mouse-touchpad pantheon.switchboard-plug-pantheon-shell pantheon.switchboard-plug-power pantheon.switchboard-with-plugs pantheon.wingpanel pantheon.wingpanel-applications-menu pantheon.wingpanel-indicator-bluetooth pantheon.wingpanel-indicator-datetime pantheon.wingpanel-indicator-keyboard pantheon.wingpanel-indicator-network pantheon.wingpanel-indicator-nightlight pantheon.wingpanel-indicator-notifications pantheon.wingpanel-indicator-power pantheon.wingpanel-indicator-session pantheon.wingpanel-indicator-sound pantheon.wingpanel-with-indicators rabbitvcs thermald upower usbmuxd xdg-desktop-portal-gtk xfce.gigolo xfce.gvfs xfce.thunar xfce.thunar-archive-plugin xfce.thunar-dropbox-plugin xfce.xfce4-power-manager xfce.xfce4-settings xfce.xfce4-weather-plugin xfce.xfdesktop

$ nix-shell /home/marc/.cache/nixpkgs-review/pr-105846-9/shell.nix

[nix-shell:~/.cache/nixpkgs-review/pr-105846-9]$ 
```

Only thing I have to do is change my email in the commit since this is a bit of a work thing :)
