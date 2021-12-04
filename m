From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME 41 starts in X11 by default
Date: Sat, 04 Dec 2021 12:37:29 +0000
Message-ID: <142882.c986020660@nixpkgs.nixlore.dev>
In-Reply-To: <142882@nixpkgs.nixlore.dev>
References: <142882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142882#issuecomment-986020660
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @alexeymuranov can you check GDM logs? `journalctl -eu display-manager.service` In my case the display-manager starts the X server for some reason, so I suspect the problem lies with GDM itself rather than Gnome Shell.

@fufexan, the issue is sporadic, i have it again. Here is a tail of the output of `journalctl -eu display-manager.service` after trying to log in with GNOME on Xorg and ending up in Wayland:
```
-- Boot c1924e4e235e461b82ae46e243c2a495 --
Dec 04 13:26:10 Alexey-BU403UA-NixOS systemd[1]: Starting X11 Server...
Dec 04 13:26:10 Alexey-BU403UA-NixOS systemd[1]: Started X11 Server.
Dec 04 13:26:24 Alexey-BU403UA-NixOS gdm-password][1599]: gkr-pam: unable to locate daemon control file
Dec 04 13:26:24 Alexey-BU403UA-NixOS gdm-password][1599]: gkr-pam: stashed password to try later in open session
Dec 04 13:26:24 Alexey-BU403UA-NixOS gdm-password][1599]: pam_unix(gdm-password:session): session opened for user alexey(uid=1000) by (uid=0)
Dec 04 13:26:25 Alexey-BU403UA-NixOS gdm-password][1599]: gkr-pam: gnome-keyring-daemon started properly and unlocked keyring
Dec 04 13:26:41 Alexey-BU403UA-NixOS gdm[1047]: Gdm: Child process -1217 was already dead.
```
