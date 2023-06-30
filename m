From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sddm: 0.19.0 -> 0.20.0
Date: Fri, 30 Jun 2023 18:05:22 +0000
Message-ID: <239389.c1614998826@nixpkgs.nixlore.dev>
In-Reply-To: <239389@nixpkgs.nixlore.dev>
References: <239389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239389#issuecomment-1614998826
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

works fine for me with x11. When in wayland mode (same config, just flipping the module switch that is introduced)  it fails on some error i just dont understand. 
(journal is grep'ed for sddm here)

```log
Jun 30 19:51:50 pointalpha sddm[2160]: Initializing...
Jun 30 19:51:50 pointalpha sddm[2160]: Starting...
Jun 30 19:51:50 pointalpha sddm[2160]: Logind interface found
Jun 30 19:51:50 pointalpha sddm[2160]: Adding new display...
Jun 30 19:51:50 pointalpha sddm[2160]: Loaded empty theme configuration
Jun 30 19:51:50 pointalpha sddm[2160]: Using VT 1
Jun 30 19:51:50 pointalpha sddm[2160]: Display server started.
Jun 30 19:51:50 pointalpha sddm[2160]: Socket server starting...
Jun 30 19:51:50 pointalpha sddm[2160]: Socket server started.
Jun 30 19:51:50 pointalpha sddm[2160]: Loading theme configuration from "/run/current-system/sw/share/sddm/themes/breeze/theme.conf"
Jun 30 19:51:50 pointalpha sddm[2160]: Greeter starting...
Jun 30 19:51:50 pointalpha sddm-helper[2182]: [PAM] Starting...
Jun 30 19:51:50 pointalpha sddm-helper[2182]: [PAM] Authenticating...
Jun 30 19:51:50 pointalpha sddm-helper[2182]: [PAM] returning.
Jun 30 19:51:50 pointalpha systemd-logind[1758]: New session c1 of user sddm.
Jun 30 19:51:50 pointalpha (systemd)[2185]: pam_unix(systemd-user:session): session opened for user sddm(uid=175) by (uid=0)
Jun 30 19:51:50 pointalpha systemd[1]: Started Session c1 of User sddm.
Jun 30 19:51:50 pointalpha sddm-helper[2199]: Jumping to VT 1
Jun 30 19:51:50 pointalpha sddm-helper[2199]: VT mode fixed
Jun 30 19:51:50 pointalpha sddm[2160]: Greeter session started successfully
Jun 30 19:51:50 pointalpha sddm-helper-start-wayland[2199]: Starting Wayland process "/nix/store/5gsmz961skh1p2cnqw2bqbinkdvgg167-kwin-5.27.6/bin/kwin_wayland --no-global-shortcuts --no-lockscreen --locale1" "sddm"
Jun 30 19:51:50 pointalpha sddm-helper-start-wayland[2199]: started succesfully "/nix/store/5gsmz961skh1p2cnqw2bqbinkdvgg167-kwin-5.27.6/bin/kwin_wayland --no-global-shortcuts --no-lockscreen --locale1"
Jun 30 19:51:51 pointalpha sddm-helper-start-wayland[2199]: "No backend specified, automatically choosing drm\n"
Jun 30 19:51:51 pointalpha sddm-helper-start-wayland[2199]: Directory "/run/user/175" has changed, checking for Wayland socket
Jun 30 19:51:51 pointalpha sddm-helper-start-wayland[2199]: Found Wayland socket "/run/user/175/wayland-0"
Jun 30 19:51:51 pointalpha sddm-greeter[2225]: High-DPI autoscaling Enabled
Jun 30 19:51:51 pointalpha sddm-helper-start-wayland[2199]: "OpenGL vendor string:                   AMD\nOpenGL renderer string:                 AMD Radeon RX 580 Series (polaris10, LLVM 15.0.7, DRM 3.49, 6.1.31-xanmod1)\nOpenGL version string:                  4.6 (Core Profile) Mesa 23.1.2\nOpenGL shading language version string: 4.60\nDriver:                                 Unknown\nGPU class:                              Unknown\nOpenGL version:                         4.6\nGLSL version:                           4.60\nMesa version:                           23.1.2\n"
Jun 30 19:51:51 pointalpha sddm-helper-start-wayland[2199]: "Linux kernel version:                   6.1.31\nRequires strict binding:                no\nGLSL shaders:                           yes\nTexture NPOT support:                   yes\nVirtual Machine:                        no\n"
Jun 30 19:51:52 pointalpha sddm-helper-start-wayland[2199]: "kwin_xkbcommon: XKB: Unrecognized RMLVO option \"r7qyzv5ggq58qsds6v2-xkeyboard-config-2.33/etc/X11/xkb/rules/evdev\" was ignored\n"
Jun 30 19:51:52 pointalpha sddm-helper-start-wayland[2199]: "kf.service.services: The desktop entry file \"/nix/store/401p2zkrlyqksb4nh9nyazsvsk08ajk7-xwayland-23.1.2/share/applications/org.freedesktop.Xwayland.desktop\" has Type= \"Application\" but no Exec line\nkf.service.sycoca: Invalid Service :  \"/nix/store/401p2zkrlyqksb4nh9nyazsvsk08ajk7-xwayland-23.1.2/share/applications/org.freedesktop.Xwayland.desktop\"\n"
Jun 30 19:51:52 pointalpha sddm-greeter[2225]: Reading from "/nix/store/iws96gh1d031zkbb61fwgswjbpvismvy-desktops/share/xsessions/plasma.desktop"
Jun 30 19:51:52 pointalpha sddm-greeter[2225]: Parsing xkb rules from "/nix/store/49q10zb18p9dyr7qyzv5ggq58qsds6v2-xkeyboard-config-2.33/share/X11/xkb/rules/evdev.xml"
Jun 30 19:51:52 pointalpha sddm-greeter[2225]: Loading theme configuration from "/run/current-system/sw/share/sddm/themes/breeze/theme.conf"
Jun 30 19:51:52 pointalpha sddm-greeter[2225]: Connected to the daemon.
Jun 30 19:51:52 pointalpha sddm[2160]: Message received from greeter: Connect
Jun 30 19:51:52 pointalpha sddm-greeter[2225]: Loading file:///run/current-system/sw/share/sddm/themes/breeze/Main.qml...
Jun 30 19:51:52 pointalpha sddm-greeter[2225]: QObject: Cannot create children for a parent that is in a different thread.
Jun 30 19:51:52 pointalpha sddm-greeter[2225]: QObject: Cannot create children for a parent that is in a different thread.
Jun 30 19:51:52 pointalpha sddm-greeter[2225]: QObject: Cannot create children for a parent that is in a different thread.
Jun 30 19:51:52 pointalpha sddm-greeter[2225]: QObject: Cannot create children for a parent that is in a different thread.
Jun 30 19:51:52 pointalpha sddm-greeter[2225]: QObject: Cannot create children for a parent that is in a different thread.
Jun 30 19:51:52 pointalpha sddm-greeter[2225]: QObject: Cannot create children for a parent that is in a different thread.
Jun 30 19:51:52 pointalpha sddm-greeter[2225]: QObject: Cannot create children for a parent that is in a different thread.
Jun 30 19:51:52 pointalpha sddm-greeter[2225]: QObject::installEventFilter(): Cannot filter events for objects in a different thread.
Jun 30 19:51:53 pointalpha dbus-daemon[1457]: [system] Activating via systemd: service name='org.freedesktop.UDisks2' unit='udisks2.service' requested by ':1.25' (uid=175 pid=2225 comm="/nix/store/ivqhsmr3phmj07wh68jr4c094li994w8-sddm-0" label="kernel")
Jun 30 19:51:53 pointalpha dbus-daemon[1457]: [system] Activating via systemd: service name='org.freedesktop.UPower' unit='upower.service' requested by ':1.25' (uid=175 pid=2225 comm="/nix/store/ivqhsmr3phmj07wh68jr4c094li994w8-sddm-0" label="kernel")
Jun 30 19:51:53 pointalpha sddm-greeter[2225]: Failed to find a Kirigami platform plugin
Jun 30 19:51:53 pointalpha sddm-greeter[2225]: Adding view for "DP-2" QRect(0,0 1920x1080)
Jun 30 19:51:53 pointalpha sddm-greeter[2225]: No shell integration named "layer-shell" found
Jun 30 19:51:53 pointalpha sddm-greeter[2225]: Loading shell integration failed.
Jun 30 19:51:53 pointalpha sddm-greeter[2225]: Attempted to load the following shells ("layer-shell")
Jun 30 19:51:53 pointalpha sddm-greeter[2225]: Wayland does not support QWindow::requestActivate()
Jun 30 19:51:53 pointalpha sddm-greeter[2225]: Wayland does not support QWindow::requestActivate()
Jun 30 19:51:53 pointalpha sddm-greeter[2225]: Loading file:///run/current-system/sw/share/sddm/themes/breeze/Main.qml...
Jun 30 19:51:54 pointalpha sddm-greeter[2225]: QQmlEngine::setContextForObject(): Object already has a QQmlContext
Jun 30 19:51:54 pointalpha sddm-greeter[2225]: QQmlEngine::setContextForObject(): Object already has a QQmlContext
Jun 30 19:51:54 pointalpha sddm-greeter[2225]: Failed to find a Kirigami platform plugin
Jun 30 19:51:54 pointalpha sddm-greeter[2225]: Adding view for "DP-3" QRect(1920,0 1920x1080)
Jun 30 19:51:54 pointalpha sddm-greeter[2225]: Wayland does not support QWindow::requestActivate()
Jun 30 19:51:54 pointalpha sddm-greeter[2225]: Qt Quick Layouts: Polish loop detected. Aborting after two iterations.
Jun 30 19:51:54 pointalpha sddm-greeter[2225]: Qt Quick Layouts: Polish loop detected. Aborting after two iterations.
Jun 30 19:51:54 pointalpha sddm-greeter[2225]: QDBusConnection: name 'org.freedesktop.UDisks2' had owner '' but we thought it was ':1.26'
Jun 30 19:51:54 pointalpha sddm-greeter[2225]: QDBusConnection: name 'org.freedesktop.UPower' had owner '' but we thought it was ':1.27'
Jun 30 19:51:54 pointalpha sddm-greeter[2225]: Message received from daemon: Capabilities
Jun 30 19:51:54 pointalpha sddm-greeter[2225]: Message received from daemon: HostName
Jun 30 19:51:55 pointalpha sddm-helper[2182]: [PAM] Closing session
Jun 30 19:51:55 pointalpha sddm-helper[2182]: [PAM] Ended.
Jun 30 19:51:55 pointalpha sddm[2160]: Auth: sddm-helper exited with 1
Jun 30 19:51:55 pointalpha sddm[2160]: Greeter stopped. SDDM::Auth::HELPER_AUTH_ERROR
Jun 30 19:52:06 pointalpha (sd-pam)[2186]: pam_unix(systemd-user:session): session closed for user sddm
Jun 30 19:52:20 pointalpha sddm[2160]: Signal received: SIGTERM
Jun 30 19:52:20 pointalpha sddm[2160]: Socket server stopping...
Jun 30 19:52:20 pointalpha sddm[2160]: Socket server stopped.
```

I kind of assume that the main error is either `No shell integration named "layer-shell" found` or `Auth: sddm-helper exited with 1.`

But as its on wayland only i suspect more the layer-shell thing to be breaking on my system.
Possibly i do need to add the layershell manually?
