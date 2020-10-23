From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KDE network settings don't work in 20.09
Date: Fri, 23 Oct 2020 12:43:09 +0000
Message-ID: <101460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101460
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Entering Wi-Fi settings in KDE from Plasma taskbar on machines with Network Manager doesn't work. It works from System Settings however.

**To Reproduce**
Steps to reproduce the behavior:
1. Install Network Manager and KDE.
1. Click Wi-Fi icon
2. Click settings

**Expected behavior**
A window displaying configured Wi-Fi networks should appear. Instead a window with black rectangle appears.

**Screenshots**
![image](https://user-images.githubusercontent.com/1297598/97005114-4681cf00-153e-11eb-9152-791abbf66cba.png)

**Additional context**

From journalctl.
```
xsession[4336]: file:///run/current-system/sw/share/kcm_networkmanagement/qml/main.qml:197:5: Dialog is not a type
xsession[4336]:              }
xsession[4336]:          ^
xsession[4336]: QObject::connect: Cannot connect (null)::selectedConnectionChanged(QString) to KCMNetworkmanagement::onSelectedConnectionChanged(QString)
xsession[4336]: QObject::connect: Cannot connect (null)::requestCreateConnection(int,QString,QString,bool) to KCMNetworkmanagement::onRequestCreateConnection(int,QString,QString,bool)
xsession[4336]: QObject::connect: Cannot connect (null)::requestExportConnection(QString) to KCMNetworkmanagement::onRequestExportConnection(QString)
xsession[4336]: QObject::connect: Cannot connect (null)::requestToChangeConnection(QString,QString) to KCMNetworkmanagement::onRequestToChangeConnection(QString,QString)
xsession[4336]: Selecting active connection: "d9f2d2b0-2a0e-4133-a5a3-48092869e233"
```
**Notify maintainers**

@ttuegel @andir @edolstra @flokli

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.72, NixOS, 20.09beta1346.05334ad7852 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(xfix): `""`
 - channels(root): `"nixos-20.09beta1346.05334ad7852, home-manager-20.09"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: plasma5
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/101460
