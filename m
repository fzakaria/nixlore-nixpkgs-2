From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild switch` crashes/quits DE/WM
Date: Sun, 28 Nov 2021 19:11:26 +0000
Message-ID: <146727.c981136090@nixpkgs.nixlore.dev>
In-Reply-To: <146727@nixpkgs.nixlore.dev>
References: <146727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146727#issuecomment-981136090
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing I am wondering is what the exact conditions are to trigger this issue. We've been running this change on close to 70 different system configurations deployed to a couple of hundred devices that are headless, using i3, or a full KDE environment and nothing ever happened. I'm not saying these problem's don't exist, I'm just curious why they show up. Does anyone have the `switch-to-configuration` output for an affected system? If not there's not really a lot I can do because I am unable to reproduce this.

**Edit** the systemd-logind assumption from discourse seems to be wrong. When I change my logind unit, no logind and hence no i3 is restarted:
```
stopping the following units: cups.service, systemd-networkd.service
Warning: Stopping systemd-networkd.service, but it can still be activated by:
  systemd-networkd.socket
activating the configuration...
setting up /etc...
reloading user units for janne...
setting up tmpfiles
reloading the following units: dbus.service, nftables.service
restarting the following units: polkit.service
the following new units were started: libvirtd.service
