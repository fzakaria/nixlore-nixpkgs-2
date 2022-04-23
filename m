From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mauiki index-fm 2.1.1 segfault when trying to start
Date: Sat, 23 Apr 2022 12:03:53 +0000
Message-ID: <169936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169936
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Trying to run index-fm 2.1.1 from unstable 

### Steps To Reproduce
Steps to reproduce the behavior:
1. Clone `nixpkgs` and run `nix-build -E 'with import /home/onny/projects/nixpkgs { }; libsForQt5.callPackage ./pkgs/applications/misc/index-fm/default.nix {}'`
2. Run `result/bin/index`
```
QApplication: invalid style override 'adwaita-dark' passed, ignoring it.
	Available styles: Breeze, qt5ct-style, Windows, Fusion
CREATING INSTANCE OF MAUI APP
QCommandLineParser: option not defined: "author"
QCommandLineParser: option not defined: "license"
QCommandLineParser: option not defined: "desktopfile"
QFileSystemWatcher::addPaths: list is empty
kf.kirigami: Failed to find a Kirigami platform plugin
Setting PlacesList model (QVariant(int, 13), QVariant(int, 1), QVariant(int, 3), QVariant(int, 2))
fish: Job 1, '/nix/store/a5a6s2n434q4jv6vh5mk…' terminated by signal SIGSEGV (Address boundary error)
```

### Expected behavior
index-fm / index should run as it was already working with version 2.1.0.

### Notify maintainers
@dotlambda 

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.3-gnu, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.4`
 - channels(root): `"nixos-21.11.337177.692729210d0"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/169936
