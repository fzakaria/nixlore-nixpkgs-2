From: "viperML" <viperML@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: restartTriggers doesn't work for user services
Date: Sun, 28 Sep 2025 07:23:28 +0000
Message-ID: <246611.c3342453760@nixpkgs.nixlore.dev>
In-Reply-To: <246611@nixpkgs.nixlore.dev>
References: <246611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246611#issuecomment-3342453760
X-GitHub-Login: viperML
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just faced this when implementing nix-maid (a home-manager alternative). I'd expect NixOS to restart the maid-activation service with a restartTriggers, but that's not the case. (See https://github.com/viperML/nix-maid/issues/34)

Reading the previous comments, I don't think we should rely on home-manager and sd-switch being installed by the user. For the desktop environments, we do install a lot of user services:

```
$ systemctl --user list-units --type service | grep plasma
  plasma-gmenudbusmenuproxy.service                 loaded active running Proxies GTK DBus menus to a Plasma readable format
  plasma-kaccess.service                            loaded active running KAccess
  plasma-kactivitymanagerd.service                  loaded active running KActivityManager Activity manager Service
  plasma-kded6.service                              loaded active running KDE Daemon 6
  plasma-ksmserver.service                          loaded active running KDE Session Management Server
  plasma-kwin_wayland.service                       loaded active running KDE Window Manager
  plasma-plasmashell.service                        loaded active running KDE Plasma Workspace
  plasma-polkit-agent.service                       loaded active running KDE PolicyKit Authentication Agent
  plasma-powerdevil.service                         loaded active running Powerdevil
  plasma-xdg-desktop-portal-kde.service             loaded active running Xdg Desktop Portal For KDE
  plasma-xembedsniproxy.service                     loaded active running Handle legacy xembed system tray icons
```

`switch-to-configuration` doesn't touch these, so switching isn't actually switching, and we just have to expect that either:

- These services don't change.
- The user reboots after switching.

Both of them, with the fingers crossed. I don't think that's the spirit of NixOS, but rather what we are collectively working on to avoid.
