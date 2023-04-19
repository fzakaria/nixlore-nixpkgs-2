From: "cx405" <cx405@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE Plasma5 + xdg-user-dir: plasma5 xorg session does not autostart xdg-user-dirs.desktop
Date: Wed, 19 Apr 2023 04:24:12 +0000
Message-ID: <222925.c1514112861@nixpkgs.nixlore.dev>
In-Reply-To: <222925@nixpkgs.nixlore.dev>
References: <222925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222925#issuecomment-1514112861
X-GitHub-Login: cx405
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As per discourse discussion and thanks to [jtojnar](https://discourse.nixos.org/u/jtojnar), this is due a confirmed bug: https://github.com/systemd/systemd/issues/18791   Patch is already out. Bug affects only KDE and impacts all distributions. Until it lands, use either:

1) in ~/.config/autostart create a file “userdirs.desktop” with this content:
```
[Desktop Entry]
Exec=xdg-user-dirs-update
TryExec=xdg-user-dirs-update
NoDisplay=true
StartupNotify=false
Type=Application
X-KDE-AutostartScript=true
X-KDE-autostart-phase=1
```

or
2) add this to _configuration.nix_ to create systemd user service, which does the same:
```
systemd.user.services.xdg-user-dirs_workaround={
 description="(Workaround to 2a63d3f0) User folders update";
 documentation=["man:xdg-user-dirs-update(1)"];
 path=[pkgs.xdg-user-dirs];
 wantedBy=["graphical-session-pre.target"];
 unitConfig.RequiresMountsFor="/home";
 serviceConfig.Type="oneshot";
 script="${pkgs.bash}/bin/xdg-user-dirs-update";
};
```
there is no need to enable anything, its managed by NixOS, reboot and relogin should be enough.

Directories can be controlled from within _configuration.nix_ like this (example):
```
environment.etc."xdg/user-dirs.defaults".text=''
 DESKTOP=Desktop
 DOWNLOAD=Downloads
 TEMPLATES=Documents/Templates
 PUBLICSHARE=Documents/Public
 DOCUMENTS=Documents
 MUSIC=Documents/Music
 PICTURES=Documents/Photos
 VIDEOS=Documents/Movies
'';
```
Beware that directory localization is [extremely primitive](https://translationproject.org/domain/xdg-user-dirs.html), only few words allowed. Custom directory names are possible by editing the _~/.config/user-dirs.dirs_ after relogin, or write them as-is globally for every user into _configuration.nix_.
