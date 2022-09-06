From: "cizra" <cizra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flatpak apps can't launch the default browser
Date: Tue, 06 Sep 2022 11:05:12 +0000
Message-ID: <189851.c1238001668@nixpkgs.nixlore.dev>
In-Reply-To: <189851@nixpkgs.nixlore.dev>
References: <189851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189851#issuecomment-1238001668
X-GitHub-Login: cizra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

![image](https://user-images.githubusercontent.com/2131991/188618621-74103e6c-81e1-4dd8-878f-a44fa4f708d8.png)
^ This is what xdg-desktop-portal-pantheon shows.

How do I get it registered? The .desktop file sure thinks it's supported:
```
$ grep x-scheme-handler/https .local/share/flatpak/exports/share/applications/org.mozilla.firefox.desktop
MimeType=text/html;text/xml;application/xhtml+xml;application/vnd.mozilla.xul+xml;text/mml;x-scheme-handler/http;x-scheme-handler/https;
```

Also:
```
$ gio mime x-scheme-handler/https
Default application for “x-scheme-handler/https”: org.mozilla.firefox.desktop
No registered applications
No recommended applications

$ systemd-run --user --pipe gio mime x-scheme-handler/https
Running as unit: run-u33.service
No default applications for “x-scheme-handler/https”
```

It seems something's missing... Though what? the XDG_DATA_DIRS seems to be set, according to /proc/`pidof ... the portal`/environ. Also it can access the file itself:
```
$ systemd-run --user --pipe cat /home/user/.local/share/flatpak/exports/share/applications/org.mozilla.firefox.desktop
```
