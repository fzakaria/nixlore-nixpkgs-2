From: "orbistertius" <orbistertius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Celestia: wrong executable name in desktop file
Date: Mon, 22 Aug 2022 13:36:56 +0000
Message-ID: <187877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187877
X-GitHub-Login: orbistertius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The installed desktop file calls "celestia-gtk" while the installed binary is "celestia":

```
[emiliano@galactica:~]$ cat /nix/store/1n7hjw6q91l8806gc25lfhxz5bxky570-celestia-1.6.2.2/share/applications/celestia.de
sktop 
[Desktop Entry]
Encoding=UTF-8
Version=1.0
Type=Application
Exec=celestia-gtk
Icon=celestia
X-GNOME-DocPath=
Terminal=false
Name=Celestia (Gtk+)
GenericName=Space Simulator
Comment=Explore the Universe in this detailed space simulation
StartupNotify=true
Categories=Astronomy;Education;Application;
```

```
[emiliano@galactica:~]$ ls /nix/store/1n7hjw6q91l8806gc25lfhxz5bxky570-celestia-1.6.2.2/bin
celestia
```


### Steps To Reproduce
Add celestia to environment.systemPackages in /etc/configuration.nix

### Expected behavior
It should be possible to start celestia from dmenu or rofi with desktop file.

### Screenshots
![5_001](https://user-images.githubusercontent.com/1592773/185932455-3cf9d5a0-ea06-4905-a831-177094dc69d1.png)

![5_002](https://user-images.githubusercontent.com/1592773/185932462-b20f8473-4f1b-4358-8817-0ba9c3129a64.png)


### Additional context

### Notify maintainers
@hjones2199

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
[emiliano@galactica:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.60, NixOS, 22.05 (Quokka), 22.05.2583.00e376e3f3c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(emiliano): `"home-manager-22.05.tar.gz"`
 - channels(root): `"home-manager-22.05.tar.gz, nixos-22.05, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/187877
