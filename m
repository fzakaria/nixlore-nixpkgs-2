From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failing to start xdg-desktop-portal-gnome after logging on Gnome
Date: Fri, 26 May 2023 22:48:06 +0000
Message-ID: <206630.c1565041358@nixpkgs.nixlore.dev>
In-Reply-To: <206630@nixpkgs.nixlore.dev>
References: <206630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206630#issuecomment-1565041358
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For this this only was a problem after upgrading from 22.11 to 23.05.

Using work around in https://github.com/NixOS/nixpkgs/issues/206630#issuecomment-1518696676 fixed the problem for me using X/i3.

But still trying to find a solution on my wayland/sway box:

```
systemctl status --user xdg-desktop-portal-gnome.service |  cat
× xdg-desktop-portal-gnome.service - Portal service (GNOME implementation)
     Loaded: loaded (/etc/systemd/user/xdg-desktop-portal-gnome.service; static)
     Active: failed (Result: exit-code) since Sat 2023-05-27 08:47:05 AEST; 22s ago
    Process: 3976 ExecStart=/nix/store/gg457crh0i0mkp6kwa6rp5drfcba29pd-xdg-desktop-portal-gnome-44.1/libexec/xdg-desktop-portal-gnome (code=exited, status=1/FAILURE)
   Main PID: 3976 (code=exited, status=1/FAILURE)
        CPU: 20ms

May 27 08:47:05 silverfish systemd[1453]: Starting Portal service (GNOME implementation)...
May 27 08:47:05 silverfish xdg-desktop-portal-gnome[3976]: error: Failed to initialize display server connection: Cannot invoke method; proxy is for the well-known name org.gnome.Mutter.ServiceChannel without an owner, and proxy was constructed with the G_DBUS_PROXY_FLAGS_DO_NOT_AUTO_START flag
May 27 08:47:05 silverfish systemd[1453]: xdg-desktop-portal-gnome.service: Main process exited, code=exited, status=1/FAILURE
May 27 08:47:05 silverfish systemd[1453]: xdg-desktop-portal-gnome.service: Failed with result 'exit-code'.
May 27 08:47:05 silverfish systemd[1453]: Failed to start Portal service (GNOME implementation).```

Restarting it manually does not work.
