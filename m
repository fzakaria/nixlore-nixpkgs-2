From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME Session Crashes with Auto-Login
Date: Sun, 09 Jul 2023 09:59:17 +0000
Message-ID: <103746.c1627665707@nixpkgs.nixlore.dev>
In-Reply-To: <103746@nixpkgs.nixlore.dev>
References: <103746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103746#issuecomment-1627665707
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~This looks like a possible smoking gun. Everything begins to stop following an error relating to dbus and `resolve1`, `Unit dbus-org.freedesktop.resolve1.service not found`. If I set `gdm.settings.debug.enable = true;`, in an effort to debug whats happening it is less likely to happen for some reason.~

I now doubt this analysis; please disregard. The workaround [above](https://github.com/NixOS/nixpkgs/issues/103746#issuecomment-945091229) works well.

Log fragment
```
Jul 08 10:12:09  <everything is fine>, no messages follow
Jul 08 10:12:11 monster dbus-daemon[1770]: [system] Activating via systemd: service name='org.freedesktop.resolve1' unit='dbus-org.freedesktop.resolve1.service' requested by ':1.7' (uid=0 pid=1795 comm="/nix/store/9p8dxnsfnbk6ffrxqrm5q0fhm735vcwg-networ" label="kernel")
Jul 08 10:12:11 monster dbus-daemon[1770]: [system] Activation via systemd failed for unit 'dbus-org.freedesktop.resolve1.service': Unit dbus-org.freedesktop.resolve1.service not found.
Jul 08 10:12:11 monster systemd[1]: Stopped target Host and Network Name Lookups.
Jul 08 10:12:11 monster systemd[1]: Stopping Host and Network Name Lookups...
Jul 08 10:12:11 monster systemd[1]: Stopped target User and Group Name Lookups.
Jul 08 10:12:11 monster systemd[1]: Stopping User and Group Name Lookups...
Jul 08 10:12:11 monster systemd[1]: Stopping Name Service Cache Daemon (nsncd)...
Jul 08 10:12:11 monster systemd[1]: nscd.service: Deactivated successfully.
Jul 08 10:12:11 monster avahi-daemon[1697]: Got SIGHUP, reloading.
Jul 08 10:12:11 monster avahi-daemon[1697]: No service file found in /etc/avahi/services.
Jul 08 10:12:11 monster avahi-daemon[1697]: Joining mDNS multicast group on interface eno1.IPv4 with address 192.168.1.60.
Jul 08 10:12:11 monster avahi-daemon[1697]: New relevant interface eno1.IPv4 for mDNS.
Jul 08 10:12:11 monster systemd[1]: Stopped Name Service Cache Daemon (nsncd).
Jul 08 10:12:11 monster systemd[1]: Starting Name Service Cache Daemon (nsncd)...
Jul 08 10:12:11 monster systemd[1]: Started Name Service Cache Daemon (nsncd).
Jul 08 10:12:11 monster nsncd[2847]: Jul 08 10:12:11.323 INFO started, handoff_timeout: 3s, worker_count: 8, path: "/var/run/nscd/socket"
Jul 08 10:12:11 monster systemd[1]: Reached target Host and Network Name Lookups.
Jul 08 10:12:11 monster systemd[1]: Reached target User and Group Name Lookups.
Jul 08 10:12:11 monster gdm-autologin][2121]: pam_unix(gdm-autologin:session): session closed for user pwaller
Jul 08 10:12:11 monster systemd[2145]: Stopped target GNOME X11 Session (session: gnome).
```
