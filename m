From: "dminuoso" <dminuoso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xfce4-notifyd is not started by dbus
Date: Wed, 09 Dec 2020 23:56:56 +0000
Message-ID: <106494.c742139303@nixpkgs.nixlore.dev>
In-Reply-To: <106494@nixpkgs.nixlore.dev>
References: <106494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106494#issuecomment-742139303
X-GitHub-Login: dminuoso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interestingly, if I explicitly put in `services.dbus.packages = [ pkgs.xfce.xfce4-notifyd ];` the /etc/dbus-1/session.conf contains the right reference, but dbus still cant start the notifyd service:
```
Dec 10 00:56:41 Verleihnix dbus-daemon[2070]: [session uid=1000 pid=2070] Activating via systemd: service name='org.freedesktop.Notifications' unit='xfce4-notifyd.service' requested by ':1.33' (uid=1000 pid=7971 comm="notify-send It works! " label="kernel")
Dec 10 00:56:41 Verleihnix dbus-daemon[2070]: [session uid=1000 pid=2070] Activation via systemd failed for unit 'xfce4-notifyd.service': Unit xfce4-notifyd.service not found.
Dec 10 00:56:41 Verleihnix dbus-daemon[2070]: [session uid=1000 pid=2070] Activating via systemd: service name='org.freedesktop.Notifications' unit='xfce4-notifyd.service' requested by ':1.34' (uid=1000 pid=7971 comm="notify-send It works! " label="kernel")
Dec 10 00:56:41 Verleihnix dbus-daemon[2070]: [session uid=1000 pid=2070] Activation via systemd failed for unit 'xfce4-notifyd.service': Unit xfce4-notifyd.service not found.
```
