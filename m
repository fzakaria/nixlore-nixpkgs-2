From: "alsvartr" <alsvartr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Problem with gnome-keyring after fingerprint auth
Date: Mon, 30 Aug 2021 09:20:14 +0000
Message-ID: <136286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136286
X-GitHub-Login: alsvartr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After an upgrade I have problems with some gnome apps which I assume is connected with gnome-keyring.
Examples:
1. Evolution can't connect to mailboxes, cli output:
>:/ evolution 
(WebKitWebProcess:2): dbind-WARNING **: 12:12:00.148: Couldn't connect to accessibility bus: Failed to connect to socket /tmp/dbus-0sNmZnFJLB: No such file or directory
(WebKitWebProcess:2): Gtk-WARNING **: 12:12:00.153: Theme parsing error: gtk.css:2:125: Failed to import: Error opening file /home/alsvartr/.local/share/gnome-shell/extensions/unite@hardpixel.eu/styles/gtk3/buttons-right/maximized.css: No such file or directory

2. NetworkManager can't connect to vpn servers, /var/log/messages:
2021-08-30T12:13:11.046547+03:00 gnome-keyring-daemon[1912]: gkd_secret_service_get_objects: assertion 'GKD_SECRET_IS_SERVICE (self)' failed
2021-08-30T12:13:11.046680+03:00 gnome-keyring-daemon[1912]: gkd_secret_objects_lookup_collection: assertion 'GKD_SECRET_IS_OBJECTS (self)' failed


nix-env (Nix) 2.3.15

nix-channel --list 
home-manager https://github.com/nix-community/home-manager/archive/release-20.09.tar.gz
nixos https://nixos.org/channels/nixos-21.05
nixos-hardware https://github.com/NixOS/nixos-hardware/archive/master.tar.gz
nixos-unstable https://nixos.org/channels/nixos-unstable

---
GitHub: https://github.com/NixOS/nixpkgs/issues/136286
