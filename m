From: "Lerrrtaste" <Lerrrtaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: No GSettings schemas are installed on the system (pkgs.onlykey)
Date: Thu, 14 Jul 2022 19:07:53 +0000
Message-ID: <181500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181500
X-GitHub-Login: Lerrrtaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The onlykey package crashes when a file dialog should open ("Save as" / "Choose file")

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install onlykey
2. Go to the Firmware / Backup Tab
3. Click "Choose file" or "Save as"

### Expected behavior
A select file window should open, not crash.

### Screenshots
![onlykey1](https://user-images.githubusercontent.com/22920627/179063013-a4b7c074-025b-4008-abc5-35cbc22a9aed.png)

![onlykey2](https://user-images.githubusercontent.com/22920627/179063056-41ce144c-8818-4e33-9d68-d10657dc311c.png)

### Additional context
I have nautilus and LF installed, which is successfully used by other programs (firefox etc).
Already tried installing gsettings-desktop-schemas and setting XDG_DATA_DIRS as described [here](https://github.com/NixOS/nixpkgs/issues/72282#issuecomment-549651957).
I use dwm and no Gnome and no Gnome Packages except nautilus.
I would guess it needs to use wrapGAppsHook as nativeBuildInputs but I have no idea how/where to add that.

### Notify maintainers

@kalbasit

### Metadata
[username@host:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.53, NixOS, 22.05 (Quokka), 22.05.1627.4aceab3cadf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05"`
 - channels(username): `"home-manager-22.05.tar.gz"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/181500
