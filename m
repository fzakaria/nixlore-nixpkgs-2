From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LD_LIBRARY_PATH not set correctly,causing plasmasession to not start
Date: Thu, 08 Apr 2021 16:32:20 +0000
Message-ID: <118802.c815968764@nixpkgs.nixlore.dev>
In-Reply-To: <118802@nixpkgs.nixlore.dev>
References: <118802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118802#issuecomment-815968764
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
journalctl --user
…
apr 07 21:10:50 nixos systemd[1934]: plasma-kactivitymanagerd.service: Succeeded.
apr 07 21:10:50 nixos systemd[1934]: plasma-kglobalaccel.service: Main process exited, code=exited, status=1/FAILURE
apr 07 21:10:50 nixos systemd[1934]: plasma-kglobalaccel.service: Failed with result 'exit-code'.
apr 07 21:10:50 nixos xsession[2049]: The X11 connection broke (error 1). Did the X11 server die?
apr 07 21:10:50 nixos xsession[1988]: Application::crashHandler() called with signal 11; recent crashes: 1
apr 07 21:10:50 nixos xsession[1988]: malloc_consolidate(): unaligned fastbin chunk detected
apr 07 21:10:50 nixos xsession[1988]: KCrash: Application 'kwin_x11' crashing...
apr 07 21:10:50 nixos systemd[1934]: plasma-kglobalaccel.service: Scheduled restart job, restart counter is at 1.
apr 07 21:10:50 nixos systemd[1934]: Stopped KDE Global Shortcuts Server.
apr 07 21:10:50 nixos systemd[1934]: Starting KDE Global Shortcuts Server...
apr 07 21:10:50 nixos obexd[2186]: OBEX daemon 5.56
apr 07 21:10:50 nixos dbus-daemon[1963]: [session uid=1001 pid=1963] Successfully activated service 'org.bluez.obex'
apr 07 21:10:50 nixos systemd[1934]: Started Bluetooth OBEX service.
apr 07 21:10:50 nixos obexd[2186]: stat(/home/paki/.cache/obexd): No such file or directory (2)
apr 07 21:10:50 nixos obexd[2186]: Unable to setup root folder /home/paki/.cache/obexd
apr 07 21:10:50 nixos systemd[1934]: obex.service: Main process exited, code=exited, status=1/FAILURE
apr 07 21:10:50 nixos systemd[1934]: obex.service: Failed with result 'exit-code'.
apr 07 21:10:51 nixos org.kde.kwalletd5[2192]: qt.qpa.xcb: could not connect to display :0
apr 07 21:10:51 nixos org.kde.kwalletd5[2192]: qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.
apr 07 21:10:51 nixos org.kde.kwalletd5[2192]: This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
apr 07 21:10:51 nixos org.kde.kwalletd5[2192]: Available platform plugins are: wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx, eglfs, linuxfb, minimal, minimalegl, offscreen, vnc, xcb.
apr 07 21:10:51 nixos kglobalaccel5[2201]: qt.qpa.xcb: could not connect to display :0
apr 07 21:10:51 nixos kglobalaccel5[2201]: qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.
apr 07 21:10:51 nixos kglobalaccel5[2201]: This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
apr 07 21:10:51 nixos kglobalaccel5[2201]: Available platform plugins are: wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx, eglfs, linuxfb, minimal, minimalegl, offscreen, vnc, xcb.
apr 07 21:10:52 nixos systemd-coredump[2225]: [🡕] Process 2192 (.kwalletd5-wrap) of user 1001 dumped core.
apr 07 21:10:52 nixos xsession[1983]: Couldn't start kwalletd:  QDBusError("org.freedesktop.DBus.Error.Spawn.ChildSignaled", "Process org.kde.kwalletd5 received signal 6")
apr 07 21:10:52 nixos dbus-daemon[1963]: [session uid=1001 pid=1963] Activated service 'org.kde.kwalletd5' failed: Process org.kde.kwalletd5 received signal 6
apr 07 21:11:09 nixos xsession[2063]: Fallimento: Inizializzazione del modulo non riuscita
apr 07 21:10:52 nixos dbus-daemon[1963]: [session uid=1001 pid=1963] Activating service name='org.kde.kwalletd5' requested by ':1.7' (uid=1001 pid=1983 comm="/run/current-system/sw/bin/kded5 ")
apr 07 21:11:09 nixos xsession[1983]: Couldn't start kwalletd:  QDBusError("org.freedesktop.DBus.Error.Spawn.ChildSignaled", "Process org.kde.kwalletd5 received signal 6")
apr 07 21:11:09 nixos org.kde.kwalletd5[2243]: Invalid MIT-MAGIC-COOKIE-1 keyqt.qpa.xcb: could not connect to display :0
apr 07 21:11:09 nixos org.kde.kwalletd5[2243]: qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.
apr 07 21:11:09 nixos org.kde.kwalletd5[2243]: This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
apr 07 21:11:09 nixos org.kde.kwalletd5[2243]: Available platform plugins are: wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx, eglfs, linuxfb, minimal, minimalegl, offscreen, vnc, xcb.
apr 07 21:11:09 nixos kglobalaccel5[2262]: Invalid MIT-MAGIC-COOKIE-1 keyqt.qpa.xcb: could not connect to display :0
apr 07 21:11:09 nixos kglobalaccel5[2262]: qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.
apr 07 21:11:09 nixos kglobalaccel5[2262]: This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
apr 07 21:11:09 nixos kglobalaccel5[2262]: Available platform plugins are: wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx, eglfs, linuxfb, minimal, minimalegl, offscreen, vnc, xcb.
apr 07 21:10:53 nixos pulseaudio[2075]: Module "module-suspend-on-idle" should be loaded once at most. Refusing to load.
apr 07 21:10:53 nixos systemd[1934]: Started Sound Service.
apr 07 21:11:09 nixos kglobalaccel5[2269]: Invalid MIT-MAGIC-COOKIE-1 keyqt.qpa.xcb: could not connect to display :0
apr 07 21:11:09 nixos kglobalaccel5[2269]: qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.
apr 07 21:11:09 nixos kglobalaccel5[2269]: This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
apr 07 21:11:09 nixos kglobalaccel5[2269]: Available platform plugins are: wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx, eglfs, linuxfb, minimal, minimalegl, offscreen, vnc, xcb.
apr 07 21:10:54 nixos systemd-coredump[2226]: [🡕] Process 2201 (.kglobalaccel5-) of user 1001 dumped core.
apr 07 21:11:10 nixos xsession[1983]: Couldn't start kwalletd:  QDBusError("org.freedesktop.DBus.Error.Spawn.ChildSignaled", "Process org.kde.kwalletd5 received signal 6")
apr 07 21:10:54 nixos systemd[1934]: plasma-kglobalaccel.service: Main process exited, code=dumped, status=6/ABRT
apr 07 21:11:10 nixos org.kde.kwalletd5[2276]: Invalid MIT-MAGIC-COOKIE-1 keyqt.qpa.xcb: could not connect to display :0
apr 07 21:11:10 nixos org.kde.kwalletd5[2276]: qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.
apr 07 21:11:10 nixos org.kde.kwalletd5[2276]: This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
apr 07 21:11:10 nixos org.kde.kwalletd5[2276]: Available platform plugins are: wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx, eglfs, linuxfb, minimal, minimalegl, offscreen, vnc, xcb.
apr 07 21:10:54 nixos systemd[1934]: plasma-kglobalaccel.service: Failed with result 'core-dump'.
apr 07 21:11:07 nixos dbus-daemon[1963]: [session uid=1001 pid=1963] Activated service 'org.kde.kwalletd5' failed: Process org.kde.kwalletd5 received signal 6
apr 07 21:10:54 nixos systemd[1934]: Failed to start KDE Global Shortcuts Server.
apr 07 21:11:07 nixos dbus-daemon[1963]: [session uid=1001 pid=1963] Activating service name='org.kde.kwalletd5' requested by ':1.7' (uid=1001 pid=1983 comm="/run/current-system/sw/bin/kded5 ")
apr 07 21:10:54 nixos systemd[1934]: plasma-kglobalaccel.service: Scheduled restart job, restart counter is at 2.
apr 07 21:11:10 nixos dbus-daemon[1963]: [session uid=1001 pid=1963] Activated service 'org.kde.kwalletd5' failed: Process org.kde.kwalletd5 received signal 6
apr 07 21:10:54 nixos systemd[1934]: Stopped KDE Global Shortcuts Server.
apr 07 21:11:10 nixos dbus-daemon[1963]: [session uid=1001 pid=1963] Activating service name='org.kde.kwalletd5' requested by ':1.7' (uid=1001 pid=1983 comm="/run/current-system/sw/bin/kded5 ")
apr 07 21:10:54 nixos systemd[1934]: Starting KDE Global Shortcuts Server...
apr 07 21:10:54 nixos pulseaudio[2075]: Failed to register as a handsfree audio agent with ofono: org.freedesktop.DBus.Error.ServiceUnknown: The name org.ofono was not provided by any .service files
apr 07 21:10:55 nixos pulseaudio[2075]: XOpenDisplay() failed
apr 07 21:10:55 nixos pulseaudio[2075]: Failed to load module "module-x11-publish" (argument: "display=:0 xauthority=/home/paki/.Xauthority"): initialization failed.
apr 07 21:10:59 nixos systemd[1934]: plasma-kglobalaccel.service: start operation timed out. Terminating.
apr 07 21:11:05 nixos systemd[1934]: plasma-kglobalaccel.service: State 'stop-sigterm' timed out. Killing.
apr 07 21:11:05 nixos systemd[1934]: plasma-kglobalaccel.service: Killing process 2262 (.kglobalaccel5-) with signal SIGKILL.
apr 07 21:11:05 nixos systemd[1934]: plasma-kglobalaccel.service: Main process exited, code=killed, status=9/KILL
apr 07 21:11:05 nixos systemd[1934]: plasma-kglobalaccel.service: Failed with result 'timeout'.
apr 07 21:11:05 nixos systemd[1934]: Failed to start KDE Global Shortcuts Server.
apr 07 21:11:05 nixos systemd[1934]: plasma-kglobalaccel.service: Scheduled restart job, restart counter is at 3.
apr 07 21:11:05 nixos systemd[1934]: Stopped KDE Global Shortcuts Server.
apr 07 21:11:05 nixos systemd[1934]: Starting KDE Global Shortcuts Server...
apr 07 21:11:07 nixos systemd-coredump[2258]: [🡕] Process 2243 (.kwalletd5-wrap) of user 1001 dumped core.
apr 07 21:11:09 nixos systemd-coredump[2264]: [🡕] Process 2262 (.kglobalaccel5-) of user 1001 dumped core.
apr 07 21:11:10 nixos org.kde.kwalletd5[2295]: Invalid MIT-MAGIC-COOKIE-1 keyqt.qpa.xcb: could not connect to display :0
apr 07 21:11:10 nixos org.kde.kwalletd5[2295]: qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.
apr 07 21:11:10 nixos org.kde.kwalletd5[2295]: This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
apr 07 21:11:10 nixos org.kde.kwalletd5[2295]: Available platform plugins are: wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx, eglfs, linuxfb, minimal, minimalegl, offscreen, vnc, xcb.
apr 07 21:11:11 nixos xsession[1983]: Couldn't start kwalletd:  QDBusError("org.freedesktop.DBus.Error.Spawn.ChildSignaled", "Process org.kde.kwalletd5 received signal 6")
apr 07 21:11:11 nixos dbus-daemon[1963]: [session uid=1001 pid=1963] Activated service 'org.kde.kwalletd5' failed: Process org.kde.kwalletd5 received signal 6
apr 07 21:11:11 nixos dbus-daemon[1963]: [session uid=1001 pid=1963] Activating service name='org.kde.kwalletd5' requested by ':1.7' (uid=1001 pid=1983 comm="/run/current-system/sw/bin/kded5 ")
apr 07 21:11:11 nixos kglobalaccel5[2301]: Invalid MIT-MAGIC-COOKIE-1 keyqt.qpa.xcb: could not connect to display :0
apr 07 21:11:11 nixos kglobalaccel5[2301]: qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.
apr 07 21:11:11 nixos kglobalaccel5[2301]: This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
apr 07 21:11:11 nixos kglobalaccel5[2301]: Available platform plugins are: wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx, eglfs, linuxfb, minimal, minimalegl, offscreen, vnc, xcb.
apr 07 21:11:10 nixos systemd-coredump[2278]: [🡕] Process 2276 (.kwalletd5-wrap) of user 1001 dumped core.
apr 07 21:11:10 nixos systemd-coredump[2200]: [🡕] Process 1988 (kwin_x11) of user 1001 dumped core.
apr 07 21:11:12 nixos org.kde.kwalletd5[2321]: Invalid MIT-MAGIC-COOKIE-1 keyqt.qpa.xcb: could not connect to display :0
apr 07 21:11:12 nixos org.kde.kwalletd5[2321]: qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.
apr 07 21:11:12 nixos org.kde.kwalletd5[2321]: This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
apr 07 21:11:12 nixos org.kde.kwalletd5[2321]: Available platform plugins are: wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx, eglfs, linuxfb, minimal, minimalegl, offscreen, vnc, xcb.
apr 07 21:11:10 nixos systemd-coredump[2271]: [🡕] Process 2269 (.kglobalaccel5-) of user 1001 dumped core.
apr 07 21:11:10 nixos systemd[1934]: plasma-kglobalaccel.service: Main process exited, code=dumped, status=6/ABRT
apr 07 21:11:10 nixos systemd[1934]: plasma-kglobalaccel.service: Failed with result 'core-dump'.
apr 07 21:11:10 nixos systemd[1934]: Failed to start KDE Global Shortcuts Server.
apr 07 21:11:12 nixos kglobalaccel5[2332]: Invalid MIT-MAGIC-COOKIE-1 keyqt.qpa.xcb: could not connect to display :0
apr 07 21:11:12 nixos kglobalaccel5[2332]: qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.
apr 07 21:11:12 nixos kglobalaccel5[2332]: This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
apr 07 21:11:12 nixos kglobalaccel5[2332]: Available platform plugins are: wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx, eglfs, linuxfb, minimal, minimalegl, offscreen, vnc, xcb.
apr 07 21:11:10 nixos systemd[1934]: plasma-kglobalaccel.service: Scheduled restart job, restart counter is at 4.
apr 07 21:11:10 nixos systemd[1934]: Stopped KDE Global Shortcuts Server.
apr 07 21:11:10 nixos systemd[1934]: Starting KDE Global Shortcuts Server...
apr 07 21:11:12 nixos dbus-daemon[1963]: [session uid=1001 pid=1963] Activated service 'org.kde.kwalletd5' failed: Process org.kde.kwalletd5 received signal 6
apr 07 21:11:12 nixos xsession[1983]: Couldn't start kwalletd:  QDBusError("org.freedesktop.DBus.Error.Spawn.ChildSignaled", "Process org.kde.kwalletd5 received signal 6")
apr 07 21:11:12 nixos dbus-daemon[1963]: [session uid=1001 pid=1963] Activating service name='org.kde.kwalletd5' requested by ':1.7' (uid=1001 pid=1983 comm="/run/current-system/sw/bin/kded5 ")
apr 07 21:11:11 nixos systemd-coredump[2302]: [🡕] Process 2295 (.kwalletd5-wrap) of user 1001 dumped core.
apr 07 21:11:13 nixos org.kde.kwalletd5[2338]: Invalid MIT-MAGIC-COOKIE-1 keyqt.qpa.xcb: could not connect to display :0
apr 07 21:11:13 nixos org.kde.kwalletd5[2338]: qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.
apr 07 21:11:13 nixos org.kde.kwalletd5[2338]: This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
apr 07 21:11:13 nixos org.kde.kwalletd5[2338]: Available platform plugins are: wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx, eglfs, linuxfb, minimal, minimalegl, offscreen, vnc, xcb.
apr 07 21:11:14 nixos xsession[1983]: Couldn't start kwalletd:  QDBusError("org.freedesktop.DBus.Error.Spawn.ChildSignaled", "Process org.kde.kwalletd5 received signal 6")
apr 07 21:11:13 nixos dbus-daemon[1963]: [session uid=1001 pid=1963] Activated service 'org.kde.kwalletd5' failed: Process org.kde.kwalletd5 received signal 6
apr 07 21:11:12 nixos systemd-coredump[2309]: [🡕] Process 2301 (.kglobalaccel5-) of user 1001 dumped core.
apr 07 21:11:13 nixos dbus-daemon[1963]: [session uid=1001 pid=1963] Activating service name='org.kde.kwalletd5' requested by ':1.7' (uid=1001 pid=1983 comm="/run/current-system/sw/bin/kded5 ")
apr 07 21:11:14 nixos dbus-daemon[1963]: [session uid=1001 pid=1963] Activated service 'org.kde.kwalletd5' failed: Process org.kde.kwalletd5 received signal 6
apr 07 21:11:15 nixos xsession[1983]: plasma-nm: Error opening kwallet.
apr 07 21:11:12 nixos systemd[1934]: plasma-kglobalaccel.service: Main process exited, code=dumped, status=6/ABRT
apr 07 21:11:15 nixos kglobalaccel5[2352]: Invalid MIT-MAGIC-COOKIE-1 keyqt.qpa.xcb: could not connect to display :0
apr 07 21:11:15 nixos kglobalaccel5[2352]: qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.
apr 07 21:11:15 nixos kglobalaccel5[2352]: This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
apr 07 21:11:15 nixos kglobalaccel5[2352]: Available platform plugins are: wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx, eglfs, linuxfb, minimal, minimalegl, offscreen, vnc, xcb.
apr 07 21:11:15 nixos org.kde.kwalletd5[2351]: Invalid MIT-MAGIC-COOKIE-1 keyqt.qpa.xcb: could not connect to display :0
apr 07 21:11:15 nixos org.kde.kwalletd5[2351]: qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.
apr 07 21:11:15 nixos org.kde.kwalletd5[2351]: This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
apr 07 21:11:15 nixos org.kde.kwalletd5[2351]: Available platform plugins are: wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx, eglfs, linuxfb, minimal, minimalegl, offscreen, vnc, xcb.
apr 07 21:11:12 nixos systemd[1934]: plasma-kglobalaccel.service: Failed with result 'core-dump'.
apr 07 21:11:12 nixos systemd[1934]: Failed to start KDE Global Shortcuts Server.
apr 07 21:11:12 nixos systemd[1934]: plasma-kglobalaccel.service: Scheduled restart job, restart counter is at 5.
apr 07 21:11:12 nixos systemd[1934]: Stopped KDE Global Shortcuts Server.
apr 07 21:11:12 nixos systemd[1934]: Starting KDE Global Shortcuts Server...
apr 07 21:11:12 nixos systemd-coredump[2326]: [🡕] Process 2321 (.kwalletd5-wrap) of user 1001 dumped core.
apr 07 21:11:15 nixos kglobalaccel5[2372]: Invalid MIT-MAGIC-COOKIE-1 keyqt.qpa.xcb: could not connect to display :0
apr 07 21:11:15 nixos kglobalaccel5[2372]: qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.
apr 07 21:11:15 nixos kglobalaccel5[2372]: This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
apr 07 21:11:15 nixos kglobalaccel5[2372]: Available platform plugins are: wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx, eglfs, linuxfb, minimal, minimalegl, offscreen, vnc, xcb.
apr 07 21:11:13 nixos systemd-coredump[2341]: [🡕] Process 2332 (.kglobalaccel5-) of user 1001 dumped core.
apr 07 21:11:13 nixos systemd[1934]: plasma-kglobalaccel.service: Main process exited, code=dumped, status=6/ABRT
apr 07 21:11:16 nixos kglobalaccel5[2380]: Invalid MIT-MAGIC-COOKIE-1 keyqt.qpa.xcb: could not connect to display :0
apr 07 21:11:16 nixos kglobalaccel5[2380]: qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.
apr 07 21:11:16 nixos kglobalaccel5[2380]: This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
apr 07 21:11:16 nixos kglobalaccel5[2380]: Available platform plugins are: wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx, eglfs, linuxfb, minimal, minimalegl, offscreen, vnc, xcb.
apr 07 21:11:13 nixos systemd[1934]: plasma-kglobalaccel.service: Failed with result 'core-dump'.
apr 07 21:11:13 nixos systemd[1934]: Failed to start KDE Global Shortcuts Server.
apr 07 21:11:13 nixos systemd-coredump[2343]: [🡕] Process 2338 (.kwalletd5-wrap) of user 1001 dumped core.
apr 07 21:11:17 nixos pulseaudio[2075]: Invalid MIT-MAGIC-COOKIE-1 key
apr 07 21:11:13 nixos systemd[1934]: plasma-kglobalaccel.service: Scheduled restart job, restart counter is at 6.
apr 07 21:11:17 nixos kglobalaccel5[2388]: Invalid MIT-MAGIC-COOKIE-1 keyqt.qpa.xcb: could not connect to display :0
apr 07 21:11:17 nixos kglobalaccel5[2388]: qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.
apr 07 21:11:17 nixos kglobalaccel5[2388]: This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
apr 07 21:11:17 nixos kglobalaccel5[2388]: Available platform plugins are: wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx, eglfs, linuxfb, minimal, minimalegl, offscreen, vnc, xcb.
apr 07 21:11:13 nixos systemd[1934]: Stopped KDE Global Shortcuts Server.
apr 07 21:11:13 nixos systemd[1934]: Starting KDE Global Shortcuts Server...
apr 07 21:11:14 nixos systemd-coredump[2354]: [🡕] Process 2351 (.kwalletd5-wrap) of user 1001 dumped core.
apr 07 21:11:15 nixos systemd-coredump[2356]: [🡕] Process 2352 (.kglobalaccel5-) of user 1001 dumped core.
apr 07 21:11:19 nixos kglobalaccel5[2398]: Invalid MIT-MAGIC-COOKIE-1 keyqt.qpa.xcb: could not connect to display :0
apr 07 21:11:19 nixos kglobalaccel5[2398]: qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.
apr 07 21:11:19 nixos kglobalaccel5[2398]: This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
apr 07 21:11:19 nixos kglobalaccel5[2398]: Available platform plugins are: wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx, eglfs, linuxfb, minimal, minimalegl, offscreen, vnc, xcb.
apr 07 21:11:15 nixos systemd[1934]: plasma-kglobalaccel.service: Main process exited, code=dumped, status=6/ABRT
apr 07 21:11:19 nixos kglobalaccel5[2404]: Invalid MIT-MAGIC-COOKIE-1 keyqt.qpa.xcb: could not connect to display :0
apr 07 21:11:19 nixos kglobalaccel5[2404]: qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.
apr 07 21:11:19 nixos kglobalaccel5[2404]: This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
apr 07 21:11:19 nixos kglobalaccel5[2404]: Available platform plugins are: wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx, eglfs, linuxfb, minimal, minimalegl, offscreen, vnc, xcb.
apr 07 21:11:15 nixos systemd[1934]: plasma-kglobalaccel.service: Failed with result 'core-dump'.
apr 07 21:11:15 nixos systemd[1934]: Failed to start KDE Global Shortcuts Server.
apr 07 21:11:15 nixos systemd[1934]: plasma-kglobalaccel.service: Scheduled restart job, restart counter is at 7.
apr 07 21:11:15 nixos systemd[1934]: Stopped KDE Global Shortcuts Server.
apr 07 21:11:15 nixos systemd[1934]: Starting KDE Global Shortcuts Server...
apr 07 21:11:15 nixos systemd-coredump[2374]: [🡕] Process 2372 (.kglobalaccel5-) of user 1001 dumped core.
apr 07 21:11:15 nixos systemd[1934]: plasma-kglobalaccel.service: Main process exited, code=dumped, status=6/ABRT
apr 07 21:11:15 nixos systemd[1934]: plasma-kglobalaccel.service: Failed with result 'core-dump'.
apr 07 21:11:15 nixos systemd[1934]: Failed to start KDE Global Shortcuts Server.
apr 07 21:11:16 nixos systemd[1934]: plasma-kglobalaccel.service: Scheduled restart job, restart counter is at 8.
apr 07 21:11:16 nixos systemd[1934]: Stopped KDE Global Shortcuts Server.
apr 07 21:11:16 nixos systemd[1934]: Starting KDE Global Shortcuts Server...
apr 07 21:11:16 nixos systemd-coredump[2382]: [🡕] Process 2380 (.kglobalaccel5-) of user 1001 dumped core.
apr 07 21:11:16 nixos systemd[1934]: plasma-kglobalaccel.service: Main process exited, code=dumped, status=6/ABRT
apr 07 21:11:16 nixos systemd[1934]: plasma-kglobalaccel.service: Failed with result 'core-dump'.
apr 07 21:11:20 nixos kglobalaccel5[2416]: Invalid MIT-MAGIC-COOKIE-1 keyqt.qpa.xcb: could not connect to display :0
apr 07 21:11:20 nixos kglobalaccel5[2416]: qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.
apr 07 21:11:20 nixos kglobalaccel5[2416]: This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
apr 07 21:11:20 nixos kglobalaccel5[2416]: Available platform plugins are: wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx, eglfs, linuxfb, minimal, minimalegl, offscreen, vnc, xcb.
apr 07 21:11:16 nixos systemd[1934]: Failed to start KDE Global Shortcuts Server.
apr 07 21:11:17 nixos systemd[1934]: plasma-kglobalaccel.service: Scheduled restart job, restart counter is at 9.
apr 07 21:11:17 nixos systemd[1934]: Stopped KDE Global Shortcuts Server.
apr 07 21:11:17 nixos systemd[1934]: Starting KDE Global Shortcuts Server...
apr 07 21:11:17 nixos systemd[1934]: pulseaudio.service: Succeeded.
apr 07 21:11:17 nixos systemd-coredump[2390]: [🡕] Process 2388 (.kglobalaccel5-) of user 1001 dumped core.
apr 07 21:11:17 nixos systemd[1934]: plasma-kglobalaccel.service: Main process exited, code=dumped, status=6/ABRT
apr 07 21:11:17 nixos systemd[1934]: plasma-kglobalaccel.service: Failed with result 'core-dump'.
apr 07 21:11:17 nixos systemd[1934]: Failed to start KDE Global Shortcuts Server.
apr 07 21:11:18 nixos systemd[1934]: plasma-kglobalaccel.service: Scheduled restart job, restart counter is at 10.
apr 07 21:11:18 nixos systemd[1934]: Stopped KDE Global Shortcuts Server.
apr 07 21:11:18 nixos systemd[1934]: Starting KDE Global Shortcuts Server...
apr 07 21:11:18 nixos systemd-coredump[2400]: [🡕] Process 2398 (.kglobalaccel5-) of user 1001 dumped core.
apr 07 21:11:18 nixos systemd[1934]: plasma-kglobalaccel.service: Main process exited, code=dumped, status=6/ABRT
apr 07 21:11:18 nixos systemd[1934]: plasma-kglobalaccel.service: Failed with result 'core-dump'.
apr 07 21:11:18 nixos systemd[1934]: Failed to start KDE Global Shortcuts Server.
apr 07 21:11:19 nixos systemd[1934]: plasma-kglobalaccel.service: Scheduled restart job, restart counter is at 11.
apr 07 21:11:19 nixos systemd[1934]: Stopped KDE Global Shortcuts Server.
apr 07 21:11:19 nixos systemd[1934]: Starting KDE Global Shortcuts Server...
apr 07 21:11:19 nixos systemd-coredump[2408]: [🡕] Process 2404 (.kglobalaccel5-) of user 1001 dumped core.
apr 07 21:11:20 nixos systemd[1934]: plasma-kglobalaccel.service: Main process exited, code=dumped, status=6/ABRT
apr 07 21:11:23 nixos xsession[1983]: Invalid MIT-MAGIC-COOKIE-1 keyInvalid MIT-MAGIC-COOKIE-1 keyInvalid MIT-MAGIC-COOKIE-1 keyThe X11 connection broke: I/O error (code 1)
apr 07 21:11:23 nixos xsession[1983]: X connection to :0 broken (explicit kill or server shutdown).
apr 07 21:11:20 nixos systemd[1934]: plasma-kglobalaccel.service: Failed with result 'core-dump'.
apr 07 21:11:20 nixos systemd[1934]: Failed to start KDE Global Shortcuts Server.
apr 07 21:11:20 nixos systemd[1934]: plasma-kglobalaccel.service: Scheduled restart job, restart counter is at 12.
apr 07 21:11:20 nixos systemd[1934]: Stopped KDE Global Shortcuts Server.
apr 07 21:11:20 nixos systemd[1934]: Starting KDE Global Shortcuts Server...
apr 07 21:11:21 nixos systemd-coredump[2418]: [🡕] Process 2416 (.kglobalaccel5-) of user 1001 dumped core.
apr 07 21:11:21 nixos systemd[1934]: plasma-kglobalaccel.service: Main process exited, code=dumped, status=6/ABRT
apr 07 21:11:21 nixos systemd[1934]: plasma-kglobalaccel.service: Failed with result 'core-dump'.
apr 07 21:11:21 nixos systemd[1934]: Failed to start KDE Global Shortcuts Server.
apr 07 21:11:21 nixos systemd[1934]: plasma-kglobalaccel.service: Scheduled restart job, restart counter is at 13.
apr 07 21:11:21 nixos systemd[1934]: Stopped KDE Global Shortcuts Server.
apr 07 21:11:21 nixos systemd[1934]: plasma-kglobalaccel.service: Start request repeated too quickly.
apr 07 21:11:21 nixos systemd[1934]: plasma-kglobalaccel.service: Failed with result 'core-dump'.
apr 07 21:11:21 nixos systemd[1934]: Failed to start KDE Global Shortcuts Server.
apr 07 21:11:28 nixos systemd-coredump[2432]: [🡕] Process 2102 (.ibus-daemon-wr) of user 1001 dumped core.
apr 07 21:11:29 nixos xsession[2047]: kf.plasma.quick: Applet preload policy set to 1
apr 07 21:11:30 nixos dbus-daemon[1963]: [session uid=1001 pid=1963] Activating via systemd: service name='org.kde.kglobalaccel' unit='plasma-kglobalaccel.service' requested by ':1.19' (uid=1001 pid=2047 comm="/nix/store/26h6vx2m25z23j51cgksi2m3szzdi7i8-plasma")
apr 07 21:11:30 nixos systemd[1934]: Starting KDE Global Shortcuts Server...
apr 07 21:11:30 nixos kglobalaccel5[2439]: Invalid MIT-MAGIC-COOKIE-1 keyqt.qpa.xcb: could not connect to display :0
apr 07 21:11:30 nixos kglobalaccel5[2439]: qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.
apr 07 21:11:30 nixos kglobalaccel5[2439]: This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
apr 07 21:11:30 nixos kglobalaccel5[2439]: Available platform plugins are: wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx, eglfs, linuxfb, minimal, minimalegl, offscreen, vnc, xcb.
apr 07 21:11:30 nixos systemd-coredump[2441]: [🡕] Process 2439 (.kglobalaccel5-) of user 1001 dumped core.
apr 07 21:11:30 nixos systemd[1934]: plasma-kglobalaccel.service: Main process exited, code=dumped, status=6/ABRT
apr 07 21:11:30 nixos systemd[1934]: plasma-kglobalaccel.service: Failed with result 'core-dump'.
apr 07 21:11:31 nixos kglobalaccel5[2447]: Invalid MIT-MAGIC-COOKIE-1 keyqt.qpa.xcb: could not connect to display :0
apr 07 21:11:31 nixos kglobalaccel5[2447]: qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.
apr 07 21:11:31 nixos kglobalaccel5[2447]: This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
apr 07 21:11:31 nixos kglobalaccel5[2447]: Available platform plugins are: wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx, eglfs, linuxfb, minimal, minimalegl, offscreen, vnc, xcb.
apr 07 21:11:30 nixos systemd[1934]: Failed to start KDE Global Shortcuts Server.
apr 07 21:11:31 nixos systemd[1934]: plasma-kglobalaccel.service: Scheduled restart job, restart counter is at 1.
apr 07 21:11:31 nixos systemd[1934]: Stopped KDE Global Shortcuts Server.
apr 07 21:11:31 nixos systemd[1934]: Starting KDE Global Shortcuts Server...
apr 07 21:11:31 nixos systemd-coredump[2449]: [🡕] Process 2447 (.kglobalaccel5-) of user 1001 dumped core.
apr 07 21:11:31 nixos systemd[1934]: plasma-kglobalaccel.service: Main process exited, code=dumped, status=6/ABRT
apr 07 21:11:31 nixos systemd[1934]: plasma-kglobalaccel.service: Failed with result 'core-dump'.
apr 07 21:11:32 nixos kglobalaccel5[2455]: Invalid MIT-MAGIC-COOKIE-1 keyqt.qpa.xcb: could not connect to display :0
apr 07 21:11:32 nixos kglobalaccel5[2455]: qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.
apr 07 21:11:32 nixos kglobalaccel5[2455]: This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
apr 07 21:11:32 nixos kglobalaccel5[2455]: Available platform plugins are: wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx, eglfs, linuxfb, minimal, minimalegl, offscreen, vnc, xcb.
apr 07 21:11:31 nixos systemd[1934]: Failed to start KDE Global Shortcuts Server.
apr 07 21:11:31 nixos systemd[1934]: plasma-kglobalaccel.service: Scheduled restart job, restart counter is at 2.
apr 07 21:11:31 nixos systemd[1934]: Stopped KDE Global Shortcuts Server.
apr 07 21:11:31 nixos systemd[1934]: Starting KDE Global Shortcuts Server...
apr 07 21:11:32 nixos xsession[2036]: QDBusConnection: name 'org.freedesktop.UDisks2' had owner '' but we thought it was ':1.27'
apr 07 21:11:32 nixos systemd-coredump[2457]: [🡕] Process 2455 (.kglobalaccel5-) of user 1001 dumped core.
apr 07 21:11:32 nixos systemd[1934]: plasma-kglobalaccel.service: Main process exited, code=dumped, status=6/ABRT
apr 07 21:11:32 nixos systemd[1934]: plasma-kglobalaccel.service: Failed with result 'core-dump'.
apr 07 21:11:33 nixos kglobalaccel5[2463]: Invalid MIT-MAGIC-COOKIE-1 keyqt.qpa.xcb: could not connect to display :0
apr 07 21:11:33 nixos kglobalaccel5[2463]: qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.
apr 07 21:11:33 nixos kglobalaccel5[2463]: This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
apr 07 21:11:33 nixos kglobalaccel5[2463]: Available platform plugins are: wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx, eglfs, linuxfb, minimal, minimalegl, offscreen, vnc, xcb.
apr 07 21:11:32 nixos systemd[1934]: Failed to start KDE Global Shortcuts Server.
apr 07 21:11:32 nixos systemd[1934]: plasma-kglobalaccel.service: Scheduled restart job, restart counter is at 3.
apr 07 21:11:32 nixos systemd[1934]: Stopped KDE Global Shortcuts Server.
apr 07 21:11:32 nixos systemd[1934]: Starting KDE Global Shortcuts Server...
apr 07 21:11:33 nixos systemd-coredump[2465]: [🡕] Process 2463 (.kglobalaccel5-) of user 1001 dumped core.
apr 07 21:11:33 nixos systemd[1934]: plasma-kglobalaccel.service: Main process exited, code=dumped, status=6/ABRT
apr 07 21:11:33 nixos systemd[1934]: plasma-kglobalaccel.service: Failed with result 'core-dump'.
apr 07 21:11:34 nixos kglobalaccel5[2471]: Invalid MIT-MAGIC-COOKIE-1 keyqt.qpa.xcb: could not connect to display :0
apr 07 21:11:34 nixos kglobalaccel5[2471]: qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.
apr 07 21:11:34 nixos kglobalaccel5[2471]: This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
apr 07 21:11:34 nixos kglobalaccel5[2471]: Available platform plugins are: wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx, eglfs, linuxfb, minimal, minimalegl, offscreen, vnc, xcb.
apr 07 21:11:33 nixos systemd[1934]: Failed to start KDE Global Shortcuts Server.
apr 07 21:11:33 nixos systemd[1934]: plasma-kglobalaccel.service: Scheduled restart job, restart counter is at 4.
apr 07 21:11:33 nixos systemd[1934]: Stopped KDE Global Shortcuts Server.
apr 07 21:11:33 nixos systemd[1934]: Starting KDE Global Shortcuts Server...
apr 07 21:11:34 nixos systemd-coredump[2473]: [🡕] Process 2471 (.kglobalaccel5-) of user 1001 dumped core.
apr 07 21:11:34 nixos systemd[1934]: plasma-kglobalaccel.service: Main process exited, code=dumped, status=6/ABRT
apr 07 21:11:34 nixos systemd[1934]: plasma-kglobalaccel.service: Failed with result 'core-dump'.
apr 07 21:11:34 nixos systemd[1934]: Failed to start KDE Global Shortcuts Server.
apr 07 21:11:34 nixos systemd[1934]: plasma-kglobalaccel.service: Scheduled restart job, restart counter is at 5.
apr 07 21:11:34 nixos systemd[1934]: Stopped KDE Global Shortcuts Server.
apr 07 21:11:34 nixos systemd[1934]: plasma-kglobalaccel.service: Start request repeated too quickly.
apr 07 21:11:34 nixos systemd[1934]: plasma-kglobalaccel.service: Failed with result 'core-dump'.
apr 07 21:11:34 nixos systemd[1934]: Failed to start KDE Global Shortcuts Server.
apr 07 21:11:35 nixos org.freedesktop.Notifications[2114]: org.kde.knotifications: WaitForName: Service was not registered within timeout
apr 07 21:11:35 nixos dbus-daemon[1963]: [session uid=1001 pid=1963] Activated service 'org.freedesktop.Notifications' failed: Process org.freedesktop.Notifications exited with status 1
apr 07 21:11:43 nixos xsession[2036]: Document not (yet) known, signaling newFile "/home/paki/.config/khotkeysrc"
apr 07 21:11:49 nixos org.kde.KSplash[2188]: org.kde.knotifications: WaitForName: Service was not registered within timeout
apr 07 21:11:49 nixos dbus-daemon[1963]: [session uid=1001 pid=1963] Activated service 'org.kde.KSplash' failed: Process org.kde.KSplash exited with status 1
apr 07 21:12:15 nixos sddm-helper[2490]: pam_kwallet5: final socket path: /run/user/1001/kwallet5.socket
apr 07 21:12:15 nixos sddm-helper[2492]: Adding cookie to "/home/paki/.Xauthority"
apr 07 21:12:17 nixos xsession[2489]: Qt: Session management error: Could not open network socket
apr 07 21:12:18 nixos xsession[2522]: Connecting to deprecated signal QDBusConnectionInterface::serviceOwnerChanged(QString,QString,QString)
apr 07 21:12:18 nixos xsession[2522]: kf.coreaddons: Failed to establish shared memory mapping, will fallback to private memory -- memory usage will increase
apr 07 21:12:19 nixos xsession[2514]: org.kde.plasma.session: process job  "kcminit_startup" finished with exit code  0
apr 07 21:12:19 nixos xsession[2530]: kf.service.sycoca: Couldn't lock "/home/paki/.cache/ksycoca5_it_wIVPHBt5Js2_6ZI_kLAL8NGV+3A=.lock"
apr 07 21:12:19 nixos xsession[2530]: kf.service.sycoca: Couldn't lock "/home/paki/.cache/ksycoca5_it_wIVPHBt5Js2_6ZI_kLAL8NGV+3A=.lock"
apr 07 21:12:19 nixos xsession[2530]: kf.service.sycoca: Couldn't lock "/home/paki/.cache/ksycoca5_it_wIVPHBt5Js2_6ZI_kLAL8NGV+3A=.lock"
apr 07 21:12:19 nixos xsession[2530]: Could not open sycoca database, you must run kbuildsycoca first!
apr 07 21:12:19 nixos xsession[2530]: kf.service.sycoca: No ksycoca database available! Tried running kbuildsycoca5 ?
apr 07 21:12:19 nixos xsession[2530]: kf.service.services: KServiceTypeTrader: serviceType "KDEDModule" not found
apr 07 21:12:19 nixos xsession[2530]: bluedevil: Created
apr 07 21:12:20 nixos xsession[2534]: Failed to create /home/paki/.cache/mesa_shader_cache for shader cache (Permission denied)---disabling.
apr 07 21:12:20 nixos xsession[2534]: kf.coreaddons: Failed to establish shared memory mapping, will fallback to private memory -- memory usage will increase
apr 07 21:12:20 nixos xsession[2534]: kwin_xkbcommon: XKB: /nix/store/cc2grj0c1hix1415iy2v42cpqhl9n7wk-libX11-1.7.0/share/X11/locale/en_US.UTF-8/Compose:5079:46: this compose sequence is a duplicate of another; skipping line
apr 07 21:12:20 nixos xsession[2534]: kwin_xkbcommon: XKB: /nix/store/cc2grj0c1hix1415iy2v42cpqhl9n7wk-libX11-1.7.0/share/X11/locale/en_US.UTF-8/Compose:5081:48: this compose sequence is a duplicate of another; skipping line
apr 07 21:12:20 nixos xsession[2534]: kwin_xkbcommon: XKB: /nix/store/cc2grj0c1hix1415iy2v42cpqhl9n7wk-libX11-1.7.0/share/X11/locale/en_US.UTF-8/Compose:5083:48: this compose sequence is a duplicate of another; skipping line
apr 07 21:12:20 nixos xsession[2534]: kwin_xkbcommon: XKB: /nix/store/cc2grj0c1hix1415iy2v42cpqhl9n7wk-libX11-1.7.0/share/X11/locale/en_US.UTF-8/Compose:5087:47: this compose sequence is a duplicate of another; skipping line
apr 07 21:12:20 nixos xsession[2534]: kwin_xkbcommon: XKB: /nix/store/cc2grj0c1hix1415iy2v42cpqhl9n7wk-libX11-1.7.0/share/X11/locale/en_US.UTF-8/Compose:5089:46: this compose sequence is a duplicate of another; skipping line
apr 07 21:12:20 nixos xsession[2534]: kwin_xkbcommon: XKB: /nix/store/cc2grj0c1hix1415iy2v42cpqhl9n7wk-libX11-1.7.0/share/X11/locale/en_US.UTF-8/Compose:5097:48: this compose sequence is a duplicate of another; skipping line
apr 07 21:12:20 nixos xsession[2534]: kwin_xkbcommon: XKB: /nix/store/cc2grj0c1hix1415iy2v42cpqhl9n7wk-libX11-1.7.0/share/X11/locale/en_US.UTF-8/Compose:5101:46: this compose sequence is a duplicate of another; skipping line
apr 07 21:12:20 nixos xsession[2534]: kwin_xkbcommon: XKB: /nix/store/cc2grj0c1hix1415iy2v42cpqhl9n7wk-libX11-1.7.0/share/X11/locale/en_US.UTF-8/Compose:5103:46: this compose sequence is a duplicate of another; skipping line
apr 07 21:12:20 nixos xsession[2534]: kwin_xkbcommon: XKB: /nix/store/cc2grj0c1hix1415iy2v42cpqhl9n7wk-libX11-1.7.0/share/X11/locale/en_US.UTF-8/Compose:5107:45: this compose sequence is a duplicate of another; skipping line
apr 07 21:12:20 nixos xsession[2534]: kwin_xkbcommon: XKB: /nix/store/cc2grj0c1hix1415iy2v42cpqhl9n7wk-libX11-1.7.0/share/X11/locale/en_US.UTF-8/Compose:5110:46: this compose sequence is a duplicate of another; skipping line
apr 07 21:12:20 nixos xsession[2534]: kwin_xkbcommon: XKB: Couldn't process include statement for 'it(\0)'
apr 07 21:12:20 nixos xsession[2534]: kwin_xkbcommon: XKB: Abandoning symbols file "(unnamed)"
apr 07 21:12:20 nixos xsession[2534]: kwin_xkbcommon: XKB: Failed to compile xkb_symbols
apr 07 21:12:20 nixos xsession[2534]: kwin_xkbcommon: XKB: Failed to compile keymap
apr 07 21:12:20 nixos dbus-daemon[1963]: [session uid=1001 pid=1963] Activating via systemd: service name='org.kde.ActivityManager' unit='plasma-kactivitymanagerd.service' requested by ':1.37' (uid=1001 pid=2534 comm="/run/current-system/sw/bin/kwin_x11 ")
…
```
