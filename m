From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Screensharing support in Wayland with Chromium/Chrome (tracking issue)
Date: Thu, 04 Mar 2021 17:11:44 +0000
Message-ID: <91218.c790779044@nixpkgs.nixlore.dev>
In-Reply-To: <91218@nixpkgs.nixlore.dev>
References: <91218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91218#issuecomment-790779044
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I briefly tested #114979 and it worked for me after the following hack (hope the other stuff that I've tried before isn't relevant...):
```console
$ xdg-desktop-portal --replace --verbose
$ # In my case:
$ # /nix/store/bmhnz3q8j61gbxpvm67vb41f2n6639j8-xdg-desktop-portal-1.8.1/libexec/xdg-desktop-portal -v -r
```

Anyway, that's a dirty hack and no proper solution but maybe it helps someone in the meantime.

The real problem should be in `nixos/modules/config/xdg/portal.nix` or `pkgs/development/libraries/xdg-desktop-portal/default.nix` as apparently at least the following DBus interface doesn't get installed/registered correctly:
```
/nix/store/bmhnz3q8j61gbxpvm67vb41f2n6639j8-xdg-desktop-portal-1.8.1/share/dbus-1/interfaces/org.freedesktop.impl.portal.ScreenCast.xml
```

Errors (journalctl, nixos-version: 0aeba64fb26e4defa0842a942757144659c6e29f):
```
Mar 04 17:23:58 quorra .xdg-desktop-po[4401]: A backend call failed: GDBus.Error:org.freedesktop.DBus.Error.UnknownMethod: No such interface “org.freedesktop.impl.portal.ScreenCast” on object at path /org/freedesktop/portal/desktop
Mar 04 17:23:58 quorra .xdg-desktop-po[4401]: Failed to close session implementation: GDBus.Error:org.freedesktop.DBus.Error.UnknownMethod: No such interface “org.freedesktop.impl.portal.Session” on object at path /org/freedesktop/portal/desktop/session/1_2/webrtc_session448426574
```

(cc @worldofpeace (module) @jtojnar (package): FYI, in case you have time and motivation.)
