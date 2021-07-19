From: "skogsbrus" <skogsbrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdm.service: Two services allocated for the same bus name org.gnome.DisplayManager, refusing operation
Date: Mon, 19 Jul 2021 22:14:29 +0000
Message-ID: <108672.c882896586@nixpkgs.nixlore.dev>
In-Reply-To: <108672@nixpkgs.nixlore.dev>
References: <108672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108672#issuecomment-882896586
X-GitHub-Login: skogsbrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting hit by this now and again on 21.05. So far it's always worked on boot, but the gui crashes every few hours.

Thanks @piegamesde for the temp fix of killing the other instance of gdm.

Looking in journalctl:

```
journalctl -u gdm.service
-- Journal begins at Mon 2021-07-19 10:45:21 CEST, ends at Tue 2021-07-20 00:12:02 CEST. --
Jul 19 16:23:24 voidm systemd[1]: gdm.service: Two services allocated for the same bus name org.gnome.DisplayManager,>
Jul 19 16:23:33 voidm systemd[1]: gdm.service: Two services allocated for the same bus name org.gnome.DisplayManager,>
-- Boot f4d9631633ad411c83de312db077405a --
Jul 19 23:58:16 voidm systemd[1]: gdm.service: Two services allocated for the same bus name org.gnome.DisplayManager,>
Jul 20 00:03:23 voidm systemd[1]: gdm.service: Two services allocated for the same bus name org.gnome.DisplayManager,>
lines 1-6/6 (END)

```

```
journalctl -u display-manager -b
-- Journal begins at Mon 2021-07-19 10:45:21 CEST, ends at Tue 2021-07-20 00:06:02 CEST. --
Jul 19 18:52:08 voidm systemd[1]: Starting X11 Server...
Jul 19 18:52:08 voidm systemd[1]: Started X11 Server.
Jul 19 18:52:14 voidm gdm-password][1769]: gkr-pam: unable to locate daemon control file
Jul 19 18:52:14 voidm gdm-password][1769]: gkr-pam: stashed password to try later in open session
Jul 19 18:52:14 voidm gdm-password][1769]: pam_unix(gdm-password:session): session opened for user johanan(uid=1000) >
Jul 19 18:52:14 voidm gdm-password][1769]: gkr-pam: gnome-keyring-daemon started properly and unlocked keyring
Jul 19 18:52:18 voidm gdm[1432]: Gdm: Child process -1474 was already dead.
Jul 19 23:55:00 voidm gdm[1432]: GLib: g_hash_table_foreach: assertion 'version == hash_table->version' failed
Jul 19 23:55:00 voidm systemd[1]: display-manager.service: Succeeded.
Jul 19 23:55:00 voidm systemd[1]: display-manager.service: Scheduled restart job, restart counter is at 1.
Jul 19 23:55:00 voidm systemd[1]: Stopped X11 Server.
Jul 19 23:55:00 voidm systemd[1]: Starting X11 Server...
Jul 19 23:55:00 voidm systemd[1]: Started X11 Server.
Jul 19 23:55:06 voidm gdm-password][39898]: gkr-pam: unable to locate daemon control file
Jul 19 23:55:06 voidm gdm-password][39898]: gkr-pam: stashed password to try later in open session
Jul 19 23:55:06 voidm gdm-password][39898]: pam_unix(gdm-password:session): session opened for user johanan(uid=1000)>
Jul 19 23:55:06 voidm gdm-password][39898]: gkr-pam: gnome-keyring-daemon started properly and unlocked keyring
Jul 19 23:55:09 voidm gdm[39642]: Gdm: Child process -39660 was already dead.
lines 1-19/19 (END)


```



Some other configs:

```
$ echo $XDG_SESSION_TYPE
wayland
```

```
systemctl status gdm.service
● gdm.service - GNOME Display Manager
     Loaded: error (Reason: Unit gdm.service failed to load properly: File exists.)
     Active: inactive (dead)

Jul 19 23:58:16 voidm systemd[1]: gdm.service: Two services allocated for the same bus name org.gnome.DisplayManager,>
Jul 20 00:03:23 voidm systemd[1]: gdm.service: Two services allocated for the same bus name org.gnome.DisplayManager,>
lines 1-6/6 (END)
```

```
{ config, pkgs, ... }:

{
  services.xserver = {
    # Enable the X11 windowing system.
    enable = true;

    # Enable touchpad support (enabled default in most desktopManager).
    libinput.enable = true;

    # Enable the GNOME 3 Desktop Environment.
    displayManager.gdm.enable = true;
    desktopManager.gnome.enable = true;

    # Add custom keyboard layout
    extraLayouts.us-swedish = {
      description = "US layout with alt-gr Swedish";
      languages = [ "eng" ];
      symbolsFile = ./keyboard/symbols/us-swedish;
    };

    # Configure keymap in X11
    layout = "us-swedish";
    xkbOptions = "caps:escape";

  };
}

```
