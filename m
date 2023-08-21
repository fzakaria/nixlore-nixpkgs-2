From: "tredeneo" <tredeneo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: flatpak no launch some apps after update
Date: Mon, 21 Aug 2023 01:32:41 +0000
Message-ID: <250451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250451
X-GitHub-Login: tredeneo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
after update flatpak (nix package), the desktop file is not update the new flatpak location. flatpaks apps after update works

### Steps To Reproduce
Steps to reproduce the behavior:
install flatpak apps in user
update flatpak package


### Expected behavior
open app via menu


### Additional context
example with filelight without update

```
$org.kde.filelight
/home/dnl/.local/share/flatpak/exports/bin/org.kde.filelight: linha 2: /nix/store/c26251y1a8ndncj92qjmx525m1vz1pjs-flatpak-1.14.4/bin/flatpak: No such file or directory
```
desktop file
```
#!/bin/sh
exec /nix/store/c26251y1a8ndncj92qjmx525m1vz1pjs-flatpak-1.14.4/bin/flatpak run --branch=stable --arch=x86_64 org.kde.filelight "$@"
```

steam (flatpak) after update

```
#!/bin/sh
exec flatpak run --branch=stable --arch=x86_64 com.valvesoftware.Steam "$@"
```


is there way update automatic desktop file without reinstall all not updated apps?
without ```flatpak repair --reinstall-all --user``` 



### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.4.1-zen1, NixOS, 23.05 (Stoat), 23.05.2918.4cdad15f34e6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - channels(dnl): `"home-manager, nixpkgs"`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/home/dnl/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/250451
