From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] GNOME 3.38
Date: Tue, 13 Oct 2020 07:38:31 +0000
Message-ID: <98316.c707553999@nixpkgs.nixlore.dev>
In-Reply-To: <98316@nixpkgs.nixlore.dev>
References: <98316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98316#issuecomment-707553999
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It now starts.

g-i-s seems to work but the following appears in logs:

- [x] does not seem to affect functionality but opened upstream bug https://gitlab.gnome.org/GNOME/gnome-initial-setup/-/issues/114:
    ```
    Oct 13 07:29:25 nixos .gnome-initial-[1453]: Could not find signal handler 'webcam_icon_selected'.  Did you compile with -rdynamic?
    ```

Various stuff spawned by search providers is buggy:

- [ ] :
    ```
    Oct 13 07:32:08 nixos gnome-terminal-server[1616]: Display does not support owner-change; copy/paste will be broken!
    ```

- [x] does not seem to be regression and the calculator still works when entering mathematical expressions:
    ```
    Oct 13 07:32:08 nixos dbus-daemon[1074]: [session uid=1000 pid=1074] Successfully activated service 'org.gnome.Calculator.SearchProvider'
    Oct 13 07:32:08 nixos dbus-daemon[1074]: [session uid=1000 pid=1074] Successfully activated service 'org.gnome.Nautilus'
    Oct 13 07:32:08 nixos .gnome-calculat[1603]: search-provider.vala:117: Failed to spawn Calculator: Child process killed by signal 9
    ```

- [ ] :
    ```
    Oct 13 07:32:09 nixos org.gnome.Epiphany.SearchProvider[1615]: WaylandCompositor requires eglBindWaylandDisplayWL, eglUnbindWaylandDisplayWL and eglQueryWaylandBuffer.
    Oct 13 07:32:09 nixos org.gnome.Epiphany.SearchProvider[1615]: Nested Wayland compositor could not initialize EGL
    ```

- [ ] Photos need tracker2 service:
    ```
    Oct 13 07:32:10 nixos .gnome-photos-w[1612]: Unable to create PhotosTrackerQueue: Failed to load SPARQL backend: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.Tracker1 was not provided by any .service files
    ```

- [ ] ¿D-Bus activated? Nautilus shell search provider does not see `tracker3`, even though it is in environmetn:
    ```
    Oct 13 07:32:11 nixos .nautilus-wrapp[1601]: Tracker 2 migration: Couldn't run `tracker3`: Failed to execute child process “tracker3” (No such file or directory)
    Oct 13 07:32:11 nixos .nautilus-wrapp[1601]: Connecting to org.freedesktop.Tracker3.Miner.Filesiles
    Oct 13 07:32:12 nixos .gnome-photos-w[1612]: Unable to create PhotosTrackerQueue: Failed to load SPARQL backend: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.Tracker1 was not provided by any .service files
    ```

- [x] :
    ```
    Oct 13 07:32:12 nixos .tracker-miner-[1739]: Unable to find default domain ontology rule /nix/store/myhplz8b34gnvrv06cb6m1584hwhc0fn-tracker-3.0.0/share/tracker3-miners/domain-ontologies/default.rule
    Oct 13 07:32:12 nixos kernel: traps: .tracker-miner-[1739] trap int3 ip:7f464feb3bb5 sp:7ffe47d91150 error:0 in libglib-2.0.so.0.6600.1[7f464fe79000+85000]000]
    ```

- [ ]: `Oct 13 19:47:14 nixos .xdg-desktop-po[2296]: org.gnome.Mutter.ScreenCast API version not compatible`

- [x] gpaste warnings, known issue https://github.com/Keruspe/GPaste/issues/301
