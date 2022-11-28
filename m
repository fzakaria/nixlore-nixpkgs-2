From: "baronleonardo" <baronleonardo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: missing desktop actions for firefox
Date: Mon, 28 Nov 2022 08:15:51 +0000
Message-ID: <203419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203419
X-GitHub-Login: baronleonardo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`firefox.desktop` file misses desktop actions like "Open a New Window" or "Open a New Private Window"

### Steps To Reproduce
Steps to reproduce the behavior:
1. use `plank` app or "dash to dock" extension for gnome
2. add or open firefox
3. right click on its icon

### Expected behavior
I expect something like that in "firefox.desktop"

```
[Desktop Entry]
Version=1.0
Name=Firefox
GenericName=Web Browser
Comment=Browse the Web
Exec=firefox %U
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
Exec=firefox --new-window %U

[Desktop Action new-private-window]
Name=Open a New Private Window
Exec=firefox --private-window %U

[Desktop Action profile-manager-window]
Name=Open the Profile Manager
Exec=firefox --ProfileManager
```

### Notify maintainers
@mweinelt  @vcunat 

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"

 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.79, NixOS, 22.05 (Quokka), 22.05.4338.695b3515251`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/203419
