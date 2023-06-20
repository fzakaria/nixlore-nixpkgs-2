From: "MeTheFlea" <MeTheFlea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: appimage-run: Could not load the Qt platform plugin "xcb" in "" even though it was found.
Date: Tue, 20 Jun 2023 20:20:16 +0000
Message-ID: <238820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238820
X-GitHub-Login: MeTheFlea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Running certain AppImages, such as [Tahoma2d](https://tahoma2d.org/download.html) or [Yuzu](https://github.com/pineappleEA/pineapple-src/releases) fail to launch with the following error:
```console
Cannot load library /nix/store/0ixdrv8hand6fnalahyfm4bmzn6sx638-qtbase-5.15.9-bin/lib/qt-5.15.9/plugins/platforms/libqxcb.so: (/nix/store/0ixdrv8hand6fnalahyfm4bmzn6sx638-qtbase-5.15.9-bin/lib/qt-5.15.9/plugins/platforms/../../../../../cqyd8jhw3kipp2i6rgg38x64s9pvnplm-qtbase-5.15.9/lib/libQt5XcbQpa.so.5: undefined symbol: _ZTI27QPlatformServiceColorPicker, version Qt_5_PRIVATE_API)
QLibraryPrivate::loadPlugin failed on "/nix/store/0ixdrv8hand6fnalahyfm4bmzn6sx638-qtbase-5.15.9-bin/lib/qt-5.15.9/plugins/platforms/libqxcb.so" : "Cannot load library /nix/store/0ixdrv8hand6fnalahyfm4bmzn6sx638-qtbase-5.15.9-bin/lib/qt-5.15.9/plugins/platforms/libqxcb.so: (/nix/store/0ixdrv8hand6fnalahyfm4bmzn6sx638-qtbase-5.15.9-bin/lib/qt-5.15.9/plugins/platforms/../../../../../cqyd8jhw3kipp2i6rgg38x64s9pvnplm-qtbase-5.15.9/lib/libQt5XcbQpa.so.5: undefined symbol: _ZTI27QPlatformServiceColorPicker, version Qt_5_PRIVATE_API)"
qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx, eglfs, linuxfb, minimal, minimalegl, offscreen, vnc, xcb.
```
Interestingly, this only appears to happen when using the plasma5 DE, with:
```console
services.xserver.displayManager.sddm.enable = true;
services.xserver.desktopManager.plasma5.enable = true;
```
Using another DE like Gnome does not trigger this error.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable plasma5 DE
2. Download [Yuzu](https://github.com/pineappleEA/pineapple-src/releases) AppImage
3. Run `appimage-run ./<downloaded file>`

### Expected behavior
The application launches.

### Additional context
Edited:
It seems like this issue can be worked around by either using a different DE, or by prepending the `appimage-run` command with `QT_PLUGIN_PATH=`:
```console
QT_PLUGIN_PATH= appimage-run ./Tahoma2D.AppImage
```
### Notify maintainers
@eduarrrd @K900  @timokau

(Sorry if I've wrongly pinged someone, I'm trying to ping people who've touched the plasma5 package or the appimage-run)

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.34, NixOS, 23.05 (Stoat), 23.05.20230619.ad157fe`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - nixpkgs: `/nix/store/swbfb53ws0yjjl43n6nlv3gksyr34qlb-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/238820
