From: "cizra" <cizra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flatpak apps can't launch the default browser
Date: Tue, 06 Sep 2022 12:14:41 +0000
Message-ID: <189851.c1238066472@nixpkgs.nixlore.dev>
In-Reply-To: <189851@nixpkgs.nixlore.dev>
References: <189851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189851#issuecomment-1238066472
X-GitHub-Login: cizra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ systemd-run --user --pipe env | grep XDG_
Running as unit: run-u94.service
XDG_CONFIG_DIRS=/home/user/.local/share/flatpak/exports/etc/xdg:/var/lib/flatpak/exports/etc/xdg:/home/user/.nix-profile/etc/xdg:/etc/profiles/per-user/user/etc/xdg:/nix/var/nix/profiles/default/etc/xdg:/run/current-system/sw/etc/xdg
XDG_DATA_DIRS=/nix/store/3bcmfxgns1a143m9lmsmn7qv29wkfilq-desktops/share:/home/user/.local/share/flatpak/exports/share:/var/lib/flatpak/exports/share:/home/user/.nix-profile/share:/etc/profiles/per-user/user/share:/nix/var/nix/profiles/default/share:/run/current-system/sw/share
XDG_DESKTOP_PORTAL_DIR=/nix/store/1lvg8hqlbi5ii45klplpxjlbqadsfh5r-xdg-portals/share/xdg-desktop-portal/portals
XDG_RUNTIME_DIR=/run/user/1000
XDG_CURRENT_DESKTOP=sway
```

```
$ systemd-run --user --pipe grep Mime /home/user/.local/share/flatpak/exports/share/applications/org.mozilla.firefox.desktop
Running as unit: run-u97.service
MimeType=text/html;text/xml;application/xhtml+xml;application/vnd.mozilla.xul+xml;text/mml;x-scheme-handler/http;x-scheme-handler/https;
```

Seems to be present... What else could I check?
