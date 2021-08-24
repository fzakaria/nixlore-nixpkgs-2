From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Connection settings in Plasma's settings application is not working
Date: Tue, 24 Aug 2021 12:45:00 +0000
Message-ID: <135551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135551
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


### Describe the bug
When "Connections is selected" under the network settings of Plasma's settings application, one of the following occur
- The program crashes (segmentation fault). Here is a complete log
```
❯ systemsettings5 
Using fontconfig file: "/home/joshua/.fonts.conf"
kf.coreaddons: A plugin with the keyword "kwinoptions" was already registered. A keyword must be unique!
kf.coreaddons: Two plugins with the same interface( QObject ) were registered. Use keywords to identify the plugins.
kf.coreaddons: Two plugins with the same interface( QObject ) were registered. Use keywords to identify the plugins.
kf.runner: KRunner plugin "symbols" still uses a .desktop file ("plasma-runner-symbols.desktop"). Please port it to JSON metadata.
QQmlEngine::setContextForObject(): Object already has a QQmlContext
file:///nix/store/12d4k650dpi2h207yhvhgwrcbxkdfmdp-plasma-desktop-5.22.4/share/kpackage/kcms/kcm_landingpage/contents/ui/FeedbackControls.qml:28:1: module "org.kde.userfeedback" is not installed
[1]    4988 segmentation fault (core dumped)  systemsettings5
```
- A black box is present. Here is a complete log
```
❯ systemsettings5
Using fontconfig file: "/home/joshua/.fonts.conf"
kf.coreaddons: A plugin with the keyword "kwinoptions" was already registered. A keyword must be unique!
kf.coreaddons: Two plugins with the same interface( QObject ) were registered. Use keywords to identify the plugins.
kf.coreaddons: Two plugins with the same interface( QObject ) were registered. Use keywords to identify the plugins.
kf.runner: KRunner plugin "symbols" still uses a .desktop file ("plasma-runner-symbols.desktop"). Please port it to JSON metadata.
QQmlEngine::setContextForObject(): Object already has a QQmlContext
file:///nix/store/12d4k650dpi2h207yhvhgwrcbxkdfmdp-plasma-desktop-5.22.4/share/kpackage/kcms/kcm_landingpage/contents/ui/FeedbackControls.qml:28:1: module "org.kde.userfeedback" is not installed
QCommandLineParser: argument list cannot be empty, it should contain at least the executable name
QQmlEngine::setContextForObject(): Object already has a QQmlContext
qml: The item SubCategoryPage_QMLTYPE_114(0x1d8dc70) is already in the PageRow
kcm_touchpad: Using X11 backend
libpng warning: iCCP: known incorrect sRGB profile
qml: The item SubCategoryPage_QMLTYPE_114(0x1d8dc70) is already in the PageRow
file:///run/current-system/sw/share/kcm_networkmanagement/qml/main.qml:109:31: Header is not a type 
                             requestToChangeConnection(name, path) 
                                   ^
QObject::connect: Cannot connect (nullptr)::selectedConnectionChanged(QString) to KCMNetworkmanagement::onSelectedConnectionChanged(QString)
QObject::connect: Cannot connect (nullptr)::requestCreateConnection(int,QString,QString,bool) to KCMNetworkmanagement::onRequestCreateConnection(int,QString,QString,bool)
QObject::connect: Cannot connect (nullptr)::requestExportConnection(QString) to KCMNetworkmanagement::onRequestExportConnection(QString)
QObject::connect: Cannot connect (nullptr)::requestToChangeConnection(QString,QString) to KCMNetworkmanagement::onRequestToChangeConnection(QString,QString)
Selecting active connection: "165231fa-2211-4d84-b953-c92a9696f265"
plasma-nm: Requesting wifi scan on device "wlp0s20f0u6"
plasma-nm: Wireless scan on "wlp0s20f0u6" succeeded
plasma-nm: Requesting wifi scan on device "wlp0s20f0u6"
plasma-nm: Wireless scan on "wlp0s20f0u6" succeeded
```
The choice of which one occurs seems random to me.

All three approaches yield identical (random) effects
- launch from the terminal with `systemsettings5`
- Launch from plamsa's application lanucher
- Launch from the network widget

### Steps To Reproduce
Steps to reproduce the behavior:
1. Launch system settings in plasma
2. select the connections tab

### Expected behavior
A menu appears

### Screenshots
![Screenshot from 2021-08-24 08-33-27](https://user-images.githubusercontent.com/53281855/130617034-5f9b0678-d727-41a4-bc46-72edc9f5833c.png)

### Additional context
I am connected to a wireless network.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here 

- system: `"x86_64-linux"`
- host os: `Linux 5.10.57, NixOS, 21.11 (Porcupine)`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.4pre20210802_47e96bb`
- channels(root): `"nixos-21.11pre309670.253aecf69ed"`
- channels(joshua): `"home-manager"`
- nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/135551
