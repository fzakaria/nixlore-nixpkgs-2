From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: makeDesktopItem files aren't executable
Date: Sat, 25 Dec 2021 04:31:22 +0000
Message-ID: <152059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152059
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

KDE won't run .desktop files that aren't executable, but this usually doesn't matter because it also allows running files owned by root and these are.

https://github.com/KDE/kdelibs/blob/1c5b25966136b6099665477616fb4d38a98fd7ef/kdecore/config/kdesktopfile.cpp#L170-L174

Unfortunately if you are using a buildFHSUserEnv which uses bubblewrap, it will show files owned by root as being owned by nobody.

So if you launch a game inside lutris or steam-run, and then that game runs xdg-open to open a web browser, and the .desktop entry for that browser is not executable but is owned by root KDE will no longer be able to tell it's owned by root and will pop up this error.

![image](https://user-images.githubusercontent.com/782440/147321139-4d4cfbc9-2fad-4e7c-847a-c3142846302b.png)

Clicking yes can't work as it's in the nix store.

![image](https://user-images.githubusercontent.com/782440/147321290-4657d5ed-f8d1-42a6-a38e-ade5ef677ce4.png)

### Steps To Reproduce
Steps to reproduce the behavior:
Use pkgs.makeDesktopItem to make a .desktop file, check its executable bit.
```
$ ls -l /nix/store/dk0rv65i41kzsh991s2cj0v8wkkdg5vs-firefox.desktop/share/applications/firefox.desktop
-r--r--r-- 2 root root 203 Dec 31  1969 /nix/store/dk0rv65i41kzsh991s2cj0v8wkkdg5vs-firefox.desktop/share/applications/firefox.desktop
```
### Expected behavior
$ ls -l /nix/store/dk0rv65i41kzsh991s2cj0v8wkkdg5vs-firefox.desktop/share/applications/firefox.desktop
-r-xr-xr-x 2 root root 203 Dec 31  1969 /nix/store/dk0rv65i41kzsh991s2cj0v8wkkdg5vs-firefox.desktop/share/applications/firefox.desktop

A `#!/usr/bin/env xdg-open` shebang [should probably also be added.](https://unix.stackexchange.com/questions/373239/what-is-the-advantage-of-desktop-files-without-executable-bit-set)

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
lun@hisame ~ ./rw
$ nix-info -m
 - system: `0`
 - host os: `Linux 5.15.10, NixOS, 22.05 (Quokka)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.6.0pre20211217_6e6e998`
 - channels(root): `"nixos-22.05pre336298.bc5d68306b4"`
 - nixpkgs: `0`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/152059
