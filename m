From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_43_=E2=86=92_44?=
Date: Thu, 23 Mar 2023 03:52:55 +0000
Message-ID: <218143.rc1145649794@nixpkgs.nixlore.dev>
In-Reply-To: <218143.patch.d004cccbc82f@nixpkgs.nixlore.dev>
References: <218143@nixpkgs.nixlore.dev> <218143.patch.d004cccbc82f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218143#discussion_r1145649794
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/core/gnome-settings-daemon/default.nix b/pkgs/desktops/gnome/core/gnome-settings-daemon/default.nix

Looks like input works in GTK 3 and 4 apps on both X and Wayland just fine. GTK 4 apps report the input method `gtk-im-context-simple` and `wayland`, respectively. So perhaps the g-s-d change is a non-issue https://gitlab.gnome.org/GNOME/gnome-settings-daemon/-/issues/705

I have seen some IM related traces in the journal but paradoxically it happened only with `i18n.inputMethod.enabled = "ibus";`:
```
Mar 22 23:59:41 nixos .gnome-shell-wr[1518]: Unhandled promise rejection. To suppress this warning, add an error handler to your promise chain with .catch() or a try-catch block around your await expression. Stack trace of the failed promise:
                                               _onConnected@resource:///org/gnome/shell/misc/inputMethod.js:64:23
Mar 22 23:59:41 nixos dbus-daemon[1073]: [session uid=1000 pid=1073] Successfully activated service 'org.freedesktop.portal.IBus'
Mar 22 23:59:41 nixos .gsd-media-keys[1715]: Failed to grab accelerator for keybinding settings:playback-random
Mar 22 23:59:41 nixos .gsd-media-keys[1715]: Failed to grab accelerator for keybinding settings:hibernate
Mar 22 23:59:41 nixos .gsd-media-keys[1715]: Failed to grab accelerator for keybinding settings:playback-repeat
Mar 22 23:59:41 nixos .gsd-media-keys[1715]: Failed to grab accelerator for keybinding settings:rotate-video-lock
Mar 22 23:59:41 nixos .gnome-shell-wr[1518]: JS ERROR: Gio.DBusError: GDBus.Error:org.freedesktop.DBus.Error.Failed: Set global engine failed: Operation was cancelled
                                             _promisify/proto[asyncFunc]/</<@resource:///org/gnome/gjs/modules/core/overrides/Gio.js:453:45
                                             ### Promise created here: ###
                                             _setEngine@resource:///org/gnome/shell/misc/ibusManager.js:302:30
                                             setEngine@resource:///org/gnome/shell/misc/ibusManager.js:325:24
                                             activateInputSource@resource:///org/gnome/shell/ui/status/keyboard.js:489:31
                                             _callHandlers@resource:///org/gnome/gjs/modules/core/_signals.js:130:42
                                             _emit@resource:///org/gnome/gjs/modules/core/_signals.js:119:10
                                             activate@resource:///org/gnome/shell/ui/status/keyboard.js:60:14
                                             _inputSourcesChanged@resource:///org/gnome/shell/ui/status/keyboard.js:625:33
                                             _ibusReadyCallback@resource:///org/gnome/shell/ui/status/keyboard.js:375:14
                                             _callHandlers@resource:///org/gnome/gjs/modules/core/_signals.js:130:42
                                             _emit@resource:///org/gnome/gjs/modules/core/_signals.js:119:10
                                             _updateReadiness@resource:///org/gnome/shell/misc/ibusManager.js:248:14
                                             _initPanelService@resource:///org/gnome/shell/misc/ibusManager.js:235:14
                                             async*_onConnected@resource:///org/gnome/shell/misc/ibusManager.js:176:14
```
