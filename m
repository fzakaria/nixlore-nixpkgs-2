From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GTK/Qt theme not working
Date: Sat, 22 Jul 2023 20:09:05 +0000
Message-ID: <244895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244895
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I've followed the instructions described in the [manual](https://nixos.org/manual/nixos/unstable/#sec-x11-gtk-and-qt-themes), but Qt applications are not using my GTK theme.

### Steps To Reproduce
```nix
qt.enable = true;
qt.platformTheme = "gtk2";
qt.style = "gtk2";
environment.systemPackages = [ pkgs.qalculate-qt ];
```

Running `qalculate-qt` will yield the following error:

```bash
QApplication: invalid style override 'gtk2' passed, ignoring it.
	Available styles: Windows, Fusion
```

### Expected behavior
Qt applications should properly detect the `gtk2` style.

### Notify maintainers

@romildo 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.39, NixOS, 23.11 (Tapir), 23.11.20230721.9ca7856`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - nixpkgs: `/nix/store/d1fspdh09fpk7dkl5s667vhpkgv12dsx-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/244895
