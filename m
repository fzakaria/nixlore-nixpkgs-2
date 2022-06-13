From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOs: Can't connect to a WEP network: failure to add network: invalid message format
Date: Mon, 13 Jun 2022 10:40:46 +0000
Message-ID: <177501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177501
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I'm visiting regularly someone, and their wifi is configured with WEP (I know, it's not secure). I never had any troubles to connect before, but since my recent upgrade from `a4bf4434570` to `1ffba9f2f68`, I get an error when I try to connect (while my phone has no issues):
```
$ journalctl -f
juin 13 09:59:35 bestos xsession[7440]: org.kde.plasma.nm.kded: Unhandled active connection state change:  1
juin 13 09:59:35 bestos xsession[941263]: "L’objet n’existe pas à l’emplacement « /org/freedesktop/NetworkManager/ActiveConnection/11 »"
juin 13 09:59:35 bestos kdeconnectd[1234149]: "L’objet n’existe pas à l’emplacement « /org/freedesktop/NetworkManager/ActiveConnection/20 »"
juin 13 09:59:35 bestos kglobalaccel5[2553441]: "L’objet n’existe pas à l’emplacement « /org/freedesktop/NetworkManager/ActiveConnection/36 »"
juin 13 09:59:35 bestos NetworkManager[2467]: <warn>  [1655107175.5729] sup-iface[992330d66c8b9655,31,wlo1]: assoc[ef72268068c9b073]: failure to add network: invalid message format
juin 13 09:59:35 bestos NetworkManager[2467]: <warn>  [1655107175.5735] device (wlo1): Activation: failed for connection 'FREEBOX_NAME'
```
(`L’objet n’existe pas à l’emplacement ` means `the object does not exist at path`)

### Steps To Reproduce
Steps to reproduce the behavior:
1. Connect with the Network Manager applet (KDE plasma) to a WEP network (not sure if it's the same for all WEP networks). See that it won't connect.

### Notify maintainers

@NixOS/freedesktop @NixOS/qt-kde @domenkozar @obadz @maxeaubrey

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

My system is based on commit `1ffba9f2f68`, hardcoded in a shell script.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.34, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.0pre20220411_f7276bc`
 - channels(me): `"home-manager, local-nixos-unstable, local-nixpkgs-unstable, nixgl, nixos-20-03-20.03, nixos-unstable, test"`
 - channels(root): `"nixos-21.11pre325514.a4bf4434570"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/177501
