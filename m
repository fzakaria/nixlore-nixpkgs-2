From: "cizra" <cizra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flatpak apps can't launch the default browser
Date: Tue, 06 Sep 2022 14:06:48 +0000
Message-ID: <189851.c1238201940@nixpkgs.nixlore.dev>
In-Reply-To: <189851@nixpkgs.nixlore.dev>
References: <189851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189851#issuecomment-1238201940
X-GitHub-Login: cizra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gio open https://jbdpbthere` - this works fine, when launched outside of `systemd-run`:
```
$ nix-shell -p glib
[nix-shell:~]$ gio open https://jbdpbthere
[nix-shell:~]$
(firefox:2): Gdk-WARNING **: 14:05:03.864: Failed to read portal settings: GDBus.Error:org.freedesktop.DBus.Error.UnknownMethod: No such interface “org.freedesktop.portal.Settings” on object at path /org/freedesktop/portal/desktop
// something's happening async here - the prompt is printed before the warning. The browser opens, though.
[nix-shell:~]$ systemd-run --user --pipe gio open https://jbdpbthere
Running as unit: run-u184.service
gio: https://jbdpbthere: Operation not supported
// Browser does not open.
```

Since I can't figure out how to upload the file into GitHub (drag/drop doesn't work), I'll just paste it here (I edited it to remove localized strings):
```
$ cat org.mozilla.firefox.desktop
[Desktop Entry]
Version=1.0
Name=Firefox
GenericName=Web Browser
Comment=Browse the Web
Exec=flatpak run --branch=stable --arch=x86_64 --command=firefox --file-forwarding org.mozilla.firefox @@u %u @@
Icon=org.mozilla.firefox
Terminal=false
Type=Application
MimeType=text/html;text/xml;application/xhtml+xml;application/vnd.mozilla.xul+xml;text/mml;x-scheme-handler/http;x-scheme-handler/https;
StartupNotify=true
Categories=Network;WebBrowser;
Keywords=web;browser;internet;
Actions=new-window;new-private-window;profile-manager-window;
StartupWMClass=firefox
X-Flatpak=org.mozilla.firefox

[Desktop Action new-window]
Name=Open a New Window
Exec=flatpak run --branch=stable --arch=x86_64 --command=firefox --file-forwarding org.mozilla.firefox --new-window @@u %u @@

[Desktop Action new-private-window]
Name=Open a New Private Window
Exec=flatpak run --branch=stable --arch=x86_64 --command=firefox --file-forwarding org.mozilla.firefox --private-window @@u %u @@

[Desktop Action profile-manager-window]
Name=Open the Profile Manager
Exec=flatpak run --branch=stable --arch=x86_64 --command=firefox org.mozilla.firefox --ProfileManager
```
