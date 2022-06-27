From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] firefox: 101.0.1 -> 102.0; firefox-esr-102: init at 102.0; firefox-esr-91: 91.10.0esr -> 91.11.0esr, spidermonkey: 91.10.0 -> 91.11.0; and more
Date: Mon, 27 Jun 2022 14:05:28 +0000
Message-ID: <179322.c1167396960@nixpkgs.nixlore.dev>
In-Reply-To: <179322@nixpkgs.nixlore.dev>
References: <179322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179322#issuecomment-1167396960
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't been able to get geolocation via geoclue to work. On dbus I see a permissions error from the portal.

```
$ dbus_monitor
method call time=1656338705.983319 sender=:1.2475 -> destination=org.freedesktop.DBus serial=17 path=/org/freedesktop/DBus; interface=org.freedesktop.DBus; member=AddMatch
   string "type='signal',sender='org.freedesktop.portal.Desktop',interface='org.freedesktop.DBus.Properties',member='PropertiesChanged',path='/org/freedesktop/portal/desktop',arg0='org.freedesktop.portal.Location'"
method return time=1656338705.983368 sender=org.freedesktop.DBus -> destination=:1.2475 serial=13 reply_serial=17
method call time=1656338705.983444 sender=:1.2475 -> destination=org.freedesktop.DBus serial=18 path=/org/freedesktop/DBus; interface=org.freedesktop.DBus; member=AddMatch
   string "type='signal',sender='org.freedesktop.portal.Desktop',interface='org.freedesktop.portal.Location',path='/org/freedesktop/portal/desktop'"
method return time=1656338705.983476 sender=org.freedesktop.DBus -> destination=:1.2475 serial=14 reply_serial=18
method call time=1656338705.984026 sender=:1.2475 -> destination=org.freedesktop.DBus serial=19 path=/org/freedesktop/DBus; interface=org.freedesktop.DBus; member=StartServiceByName
   string "org.freedesktop.portal.Desktop"
   uint32 0
method return time=1656338705.984105 sender=org.freedesktop.DBus -> destination=:1.2475 serial=15 reply_serial=19
   uint32 2
method call time=1656338705.984892 sender=:1.2475 -> destination=org.freedesktop.DBus serial=20 path=/org/freedesktop/DBus; interface=org.freedesktop.DBus; member=GetNameOwner
   string "org.freedesktop.portal.Desktop"
method return time=1656338705.984953 sender=org.freedesktop.DBus -> destination=:1.2475 serial=16 reply_serial=20
   string ":1.4"
method call time=1656338705.986935 sender=:1.2475 -> destination=:1.4 serial=21 path=/org/freedesktop/portal/desktop; interface=org.freedesktop.DBus.Properties; member=GetAll
   string "org.freedesktop.portal.Location"
method return time=1656338705.987611 sender=:1.4 -> destination=:1.2475 serial=2283 reply_serial=21
   array [
      dict entry(
         string "version"
         variant             uint32 1
      )
   ]
method call time=1656338705.988838 sender=:1.2475 -> destination=:1.4 serial=22 path=/org/freedesktop/portal/desktop; interface=org.freedesktop.portal.Location; member=CreateSession
   array [
      dict entry(
         string "session_handle_token"
         variant             string "firefox"
      )
   ]
error time=1656338705.989789 sender=:1.4 -> destination=:1.2475 error_name=org.freedesktop.portal.Error.NotAllowed reply_serial=22
   string "Location services disabled"
```

And this is my configuration:

```nix
{
  services.geoclue2 = {
    enable = true;
  };
  xdg = {
    portal = {
      enable = true;
      extraPortals = with pkgs; [
        xdg-desktop-portal-wlr
        xdg-desktop-portal-gtk
      ];
      gtkUsePortal = true;
      wlr = {
        settings = {
          screencast = {
            "chooser_type" = "dmenu";
            "chooser_cmd" = "${pkgs.wofi}/bin/wofi --show=dmenu";
          };
        };
      };
    };
  };
}
```

The request does not even reach the `geoclue.service`, which therefore doesn't even start up. Probably a problem at my end.
