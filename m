From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mousai: 0.4.2 -> 0.5.2
Date: Sun, 10 Oct 2021 15:30:08 +0000
Message-ID: <134155.c939502457@nixpkgs.nixlore.dev>
In-Reply-To: <134155@nixpkgs.nixlore.dev>
References: <134155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134155#issuecomment-939502457
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After the [GNOME 41 PR](https://github.com/NixOS/nixpkgs/pull/139144) merges, I think we can try upgrade libadwaita to [1.0.0.alpha.3](https://gitlab.gnome.org/GNOME/libadwaita/-/blob/main/NEWS) (as it [needs GTK 4.4](https://gitlab.gnome.org/GNOME/libadwaita/-/blob/42051c3bb697f006d5a6d112eec37279c6835c85/src/meson.build#L198)) and try this again. The checkPhase of libadwaita probably needs some update, I guess a dbus session and maybe xdg-desktop-portal? I am not sure.

with --print-errorlogs:

```
# Adwaita-DEBUG: Settings portal not found: Cannot spawn a message bus without a machine-id: Unable to load /nix/store/1pj0qrswyq0iyfa4xzqwppnfxszvh868-glib-2.70.0/var/lib/dbus/machine-id or /etc/machine-id: Failed to open file ?/nix/store/1pj0qrswyq0iyfa4xzqwppnfxszvh868-glib-2.70.0/var/lib/dbus/machine-id?: No such file or directory
```

... and dbus-run-session:

```
# Adwaita-DEBUG: Portal not found: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.portal.Desktop was not provided by any .service files
```
