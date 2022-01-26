From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME Shell is slow to start
Date: Wed, 26 Jan 2022 15:41:18 +0000
Message-ID: <156830.c1022322718@nixpkgs.nixlore.dev>
In-Reply-To: <156830@nixpkgs.nixlore.dev>
References: <156830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156830#issuecomment-1022322718
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I've found the culprits:
```
› systemd-analyze blame --user
51.418s org.gnome.Shell@wayland.service
51.286s xdg-desktop-portal.service
50.965s xdg-desktop-portal-gnome.service
25.118s evolution-source-registry.service
25.006s gvfs-goa-volume-monitor.service
```
`systemctl --user status <unit>`:

  org.gnome.Shell@wayland
● org.gnome.Shell@wayland.service - GNOME Shell on Wayland
         Loaded: loaded (/etc/systemd/user/org.gnome.Shell@wayland.service; linked-runtime; vendor preset: enabled)
         Active: active (running) since Wed 2022-01-26 16:42:32 EET; 56min ago
        Process: 2582 ExecCondition=/bin/sh -c test "$XDG_SESSION_TYPE" = "wayland" || exit 2 (code=exited, status=0/SUCCESS)
       Main PID: 2584 (.gnome-shell-wr)
          Tasks: 57 (limit: 14151)
         Memory: 316.4M
            CPU: 2min 15.741s
         CGroup: /user.slice/user-1000.slice/user@1000.service/session.slice/org.gnome.Shell@wayland.service
                 ├─ 2584 /nix/store/zqybvl4a2sp4lylzqm4fn8fakmd1v23l-gnome-shell-41.2/bin/gnome-shell
                 └─25526 /nix/store/9408hkxn38x145flsxgkasl4dbjl6xfp-xwayland-21.1.4/bin/Xwayland :1 -rootless -noreset -accessx -core -auth /run/user/1000/.mutter-Xwaylandauth.3TLQG1 -listenfd 4 -listenfd 5 -displayfd 6 -listenfd 7

    ian 26 17:36:31 io gnome-shell[2584]: Window manager warning: META_CURRENT_TIME used to choose focus window; focus window may not be correct.
    ian 26 17:36:52 io gnome-shell[2584]: Window manager warning: META_CURRENT_TIME used to choose focus window; focus window may not be correct.
    ian 26 17:36:53 io gnome-shell[2584]: Window manager warning: META_CURRENT_TIME used to choose focus window; focus window may not be correct.
    ian 26 17:37:07 io gnome-shell[2584]: Window manager warning: META_CURRENT_TIME used to choose focus window; focus window may not be correct.
    ian 26 17:37:35 io gnome-shell[2584]: Window manager warning: META_CURRENT_TIME used to choose focus window; focus window may not be correct.
    ian 26 17:38:15 io gnome-shell[2584]: Window manager warning: META_CURRENT_TIME used to choose focus window; focus window may not be correct.
    ian 26 17:38:30 io gnome-shell[2584]: Window manager warning: META_CURRENT_TIME used to choose focus window; focus window may not be correct.
    ian 26 17:39:00 io gnome-shell[2584]: Window manager warning: META_CURRENT_TIME used to choose focus window; focus window may not be correct.
    ian 26 17:39:11 io gnome-shell[2584]: Window manager warning: META_CURRENT_TIME used to choose focus window; focus window may not be correct.
    ian 26 17:39:13 io gnome-shell[2584]: Window manager warning: META_CURRENT_TIME used to choose focus window; focus window may not be correct.

    xdg-desktop-portal
● xdg-desktop-portal.service - Portal service
         Loaded: loaded (/etc/systemd/user/xdg-desktop-portal.service; static)
         Active: active (running) since Wed 2022-01-26 16:42:33 EET; 46min ago
       Main PID: 2708 (.xdg-desktop-po)
          Tasks: 6 (limit: 14151)
         Memory: 4.7M
            CPU: 187ms
         CGroup: /user.slice/user-1000.slice/user@1000.service/app.slice/xdg-desktop-portal.service
                 └─2708 /nix/store/zlzkq9chxaclmq77bgz9k28a8m246fw6-xdg-desktop-portal-1.10.1/libexec/xdg-desktop-portal

    ian 26 16:41:40 io systemd[2270]: Starting Portal service...
    ian 26 16:42:32 io .xdg-desktop-po[2708]: Failed to create settings proxy: Error calling StartServiceByName for org.freedesktop.impl.portal.desktop.gnome: Timeout was reached
    ian 26 16:42:32 io .xdg-desktop-po[2708]: No skeleton to export
    ian 26 16:42:33 io systemd[2270]: Started Portal service.

    xdg-desktop-portal-gnome
● xdg-desktop-portal-gnome.service - Portal service (GNOME implementation)
         Loaded: loaded (/etc/systemd/user/xdg-desktop-portal-gnome.service; static)
         Active: active (running) since Wed 2022-01-26 16:42:32 EET; 50min ago
       Main PID: 2729 (.xdg-desktop-po)
          Tasks: 4 (limit: 14151)
         Memory: 5.7M
            CPU: 239ms
         CGroup: /user.slice/user-1000.slice/user@1000.service/app.slice/xdg-desktop-portal-gnome.service
                 └─2729 /nix/store/3vsy2sd22i641a9b6ix83kdjqbffds19-xdg-desktop-portal-gnome-41.1/libexec/xdg-desktop-portal-gnome

    ian 26 16:41:40 io systemd[2270]: Starting Portal service (GNOME implementation)...
    ian 26 16:42:32 io systemd[2270]: Started Portal service (GNOME implementation).

  evolution-source-registry
● evolution-source-registry.service - Evolution source registry
         Loaded: loaded (/etc/systemd/user/evolution-source-registry.service; linked-runtime; vendor preset: enabled)
         Active: active (running) since Wed 2022-01-26 16:42:06 EET; 55min ago
       Main PID: 2681 (.evolution-sour)
          Tasks: 4 (limit: 14151)
         Memory: 40.0M
            CPU: 286ms
         CGroup: /user.slice/user-1000.slice/user@1000.service/app.slice/evolution-source-registry.service
                 └─2681 /nix/store/wnqx0560nh9ra0f10ki4dpln085wq4is-evolution-with-plugins/libexec/.evolution-source-registry-wrapped_

    ian 26 16:41:40 io systemd[2270]: Starting Evolution source registry...
    ian 26 16:42:06 io .evolution-sour[2681]: Unable to connect to the GNOME Online Accounts service: Eroare la apelul StartServiceByName pentru org.gnome.OnlineAccounts: Limita de timp a fost atinsă
    ian 26 16:42:06 io systemd[2270]: Started Evolution source registry.

  gvfs-goa-volume-monitor
● gvfs-goa-volume-monitor.service - Virtual filesystem service - GNOME Online Accounts monitor
         Loaded: loaded (/etc/systemd/user/gvfs-goa-volume-monitor.service; linked-runtime; vendor preset: enabled)
         Active: active (running) since Wed 2022-01-26 16:42:07 EET; 56min ago
       Main PID: 2769 (.gvfs-goa-volum)
          Tasks: 3 (limit: 14151)
         Memory: 1.4M
            CPU: 13ms
         CGroup: /user.slice/user-1000.slice/user@1000.service/app.slice/gvfs-goa-volume-monitor.service
                 └─2769 /nix/store/y3slgij3mg56gwx87lr429vj0vdlmv7h-gvfs-1.48.1/libexec/gvfs-goa-volume-monitor

    ian 26 16:41:41 io systemd[2270]: Starting Virtual filesystem service - GNOME Online Accounts monitor...
    ian 26 16:42:07 io systemd[2270]: Started Virtual filesystem service - GNOME Online Accounts monitor.
