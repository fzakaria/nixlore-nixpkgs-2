From: "Coda-Coda" <Coda-Coda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Stretchly is out of date
Date: Thu, 15 Apr 2021 01:20:03 +0000
Message-ID: <119283.c819950743@nixpkgs.nixlore.dev>
In-Reply-To: <119283@nixpkgs.nixlore.dev>
References: <119283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119283#issuecomment-819950743
X-GitHub-Login: Coda-Coda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Firstly, thanks for your help on this relatively minor issue 🙂

> @Coda-Coda was it working in v1.2.0? 

Yes, the tray icon and associated UI work for me in v1.2.0

> Do you use GNOME, what tray extension do you use?

Yes, I'm using GNOME 3.36.5 with the defaults that come with 20.09 (which is Wayland too as far as I'm aware).
```
$ gnome-shell --version
GNOME Shell 3.36.5
```
For tray extension I use `gnomeExtensions.appindicator` (usually from nixpkgs-unstable but I also tried 20.09) and it appears in the Extensions list as "KStatusNotifierItem/AppIndicator Support".

> I've had these problems right from the start (no tray icon), but I don't use a tray extension - other than that, it's been working ok - other people reported that tray icon works fine for them, so I didn't dig any deeper than I needed to (core functionality was working and I haven't had the time).

Fair enough, though I do find it useful to be able to click "Pause Breaks" > x hours in particular. And for settings tweaks, I realise modifying the `~/.config/Stretchly/config.json` file is not too bad but the UI for some settings is nice too.

> Testing both old and new versions with https://search.nixos.org/packages?channel=20.09&from=0&size=50&sort=relevance&query=gnomeExtensions.appindicator seems to work fine.

By this ^ do you mean the icon was working with 1.5.0?
I tried the following (as I'm usually on nixpkgs-unstable) (dec334 is the HEAD of nixos-20.09 as of now):
```
let pkgsPinned = import (fetchTarball https://github.com/nixos/nixpkgs/archive/dec334fa196a4aeedb1b60d8f7d61aa00d327499.tar.gz) {}; in
home.packages = with pkgs; [
    pkgsPinned.gnomeExtensions.appindicator # Needed for tray icons, such as for stretchly
   ...
];
```

> So, does this sound familiar? Is this the problem you're currently facing (stretchly running, no tray icon / UI available)?

Yes, stretchly is running but no tray icon is available.

> What about running `rm -rf ~/.config/Stretchly/` ?

It still does not show the icon 🙁. It does show the UI the first time it runs (to choose language etc) but after that is done and closed there is no UI or icon.
