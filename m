From: "m2kz" <m2kz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Genymotion package issues related to download and run
Date: Sat, 01 Jan 2022 20:36:04 +0000
Message-ID: <153102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153102
X-GitHub-Login: m2kz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I'll try to describe two issues related to single packages, because I tried to solve problem on my own and I was partially successful, but couldn't move it to the working finish. 
First: trying to install genymotion fails with 
``` console
trying https://dl.genymotion.com/releases/genymotion-3.2.1/genymotion-3.2.1-linux_x64.bin
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 403
error: cannot download genymotion-3.2.1-linux_x64.bin from any mirror
```

Second: after replacing url address with local package, running `nixos-rebuild`, and running `genymotion` program failed with output:
```console
Logging activities to file: /home/michal/.Genymobile/genymotion.log
2022-01-01T21:16:36+01:00 [Genymotion:22898] [fatal] Failed to load the component: qrc:/Launchpad/main.qml:10 Type ApplicationWindow unavailable
file:///nix/store/c87z3gm1f3rbcpk5j3xn0fx64y0w7lcf-qtquickcontrols2-5.15.3-bin/lib/qt-5.15.3/qml/QtQuick/Controls.2/Material/qmldir:-1 plugin cannot be loaded for module "QtQuick.Controls.Material": The plugin '/nix/store/c87z3gm1f3rbcpk5j3xn0fx64y0w7lcf-qtquickcontrols2-5.15.3-bin/lib/qt-5.15.3/qml/QtQuick/Controls.2/Material/libqtquickcontrols2materialstyleplugin.so' uses incompatible Qt library. (5.15.0) [release]

Aborted (core dumped)
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add `genymotion` to `environment.systemPackages` list in `/etc/nixos/configuration.nix` 
2. Run `sudo nixos-rebuild switch --upgrade`
--- after successfully replacement url with local
3. Run `genymotion`

### Expected behavior
Working `genymotion` program 

### Notify maintainers
@puffnfresh 

### Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.88, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11.334934.8a053bc2255"`
 - channels(michal): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/153102
