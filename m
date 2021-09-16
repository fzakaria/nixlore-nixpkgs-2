From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/plasma5: make it run using systemd and wayland
Date: Thu, 16 Sep 2021 09:47:52 +0000
Message-ID: <117102.c920753126@nixpkgs.nixlore.dev>
In-Reply-To: <117102@nixpkgs.nixlore.dev>
References: <117102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117102#issuecomment-920753126
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found an interesting bit in logs, might explain why pipewire screen capturing, screenshots and fcitx5 are currently not working on my system:

```
Sep 16 10:17:09 isildur .kded5-wrapped[7560]: failed to commit changes to dconf: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name ca.desrt.dconf was not provided by any .service files
Sep 16 10:17:09 isildur .kded5-wrapped[7560]: failed to commit changes to dconf: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name ca.desrt.dconf was not provided by any .service files
Sep 16 10:17:09 isildur .kded5-wrapped[7560]: failed to commit changes to dconf: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name ca.desrt.dconf was not provided by any .service files
Sep 16 10:17:09 isildur .kded5-wrapped[7560]: failed to commit changes to dconf: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name ca.desrt.dconf was not provided by any .service files
Sep 16 10:17:09 isildur dbus-daemon[7108]: [session uid=XXXX pid=7108] Activating via systemd: service name='org.kde.ActivityManager' unit='plasma-kactivitymanagerd.service' requested by ':1.20' (uid=XXXX pid=8053 comm="/nix/store/www6xnf>
Sep 16 10:17:09 isildur systemd[7090]: Starting KActivityManager Activity manager Service...
Sep 16 10:17:09 isildur plasmashell[8053]: Aborting shell load: The activity manager daemon (kactivitymanagerd) is not running.
Sep 16 10:17:09 isildur plasmashell[8053]: If this Plasma has been installed into a custom prefix, verify that its D-Bus services dir is known to the system for the daemon to be activatable.
```
