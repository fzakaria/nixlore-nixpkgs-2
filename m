From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdm.service: Two services allocated for the same bus name org.gnome.DisplayManager, refusing operation
Date: Tue, 20 Jul 2021 08:08:45 +0000
Message-ID: <108672.c883191023@nixpkgs.nixlore.dev>
In-Reply-To: <108672@nixpkgs.nixlore.dev>
References: <108672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108672#issuecomment-883191023
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I almost never experience the issue where gdm doesn't start at all, but even when it's running and everything is OK, I see in `systemd status gdm.service` the error:

```
gdm.service: Two services allocated for the same bus name org.gnome.DisplayManager, refusing operation
``` 

Indeed both systemd files `gdm.service` and `display-manager.service` have the `BusName` deriviative:

```
/run/current-system/etc/systemd/system/gdm.service:BusName=org.gnome.DisplayManager
/run/current-system/etc/systemd/system/display-manager.service:BusName=org.gnome.DisplayManager
```

And we do add both of them with:

https://github.com/NixOS/nixpkgs/blob/5035f0924ce98788c63863f16ae0f1af3bceca5e/nixos/modules/services/x11/display-managers/gdm.nix#L164

And:

https://github.com/NixOS/nixpkgs/blob/5035f0924ce98788c63863f16ae0f1af3bceca5e/nixos/modules/services/x11/display-managers/gdm.nix#L201-L205

Where `gdm.service` brings the `BusName` derivative from the source package.

I think it should be fairly easy to remove the `BusName` derivative from one of the services, even from `gdm.service` - although it's from a package. I don't know how to decide which to remove, `systemd.services.display-manager` from `xserver.nix` seems redundant compared to upstream's `gdm.service`.

This issue is somewhat related to https://github.com/NixOS/nixpkgs/issues/53394 and https://github.com/NixOS/nixpkgs/issues/94799 .
