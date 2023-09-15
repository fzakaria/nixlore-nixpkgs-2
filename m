From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Krita fails to open, errors with Segmentation fault
Date: Fri, 15 Sep 2023 22:01:28 +0000
Message-ID: <255372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255372
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Krita suddenly won't open anymore, in the terminal it shows "SEGMENTATION FAULT" and when I run `journalctl -xe`, it shows the following in the logs below. Additionally, I noticed I can only get the program to actually run when I run it with `sudo krita`.

```
Sep 15 16:59:00 ryzennova systemd[1]: Started Process Core Dump (PID 23211/UID 0).
░░ Subject: A start job for unit systemd-coredump@6-23211-0.service has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░
░░ A start job for unit systemd-coredump@6-23211-0.service has finished successfully.
░░
░░ The job identifier is 2445.
Sep 15 16:59:00 ryzennova systemd-coredump[23212]: [🡕] Process 23084 (.krita-wrapped) of user 1000 dumped core.

                                                   Module libdrm.so.2 without build-id.
                                                   Module libxcb-glx.so.0 without build-id.
                                                   Module libqxcb-glx-integration.so without build-id.
                                                   Module libcomposeplatforminputcontextplugin.so without build-id.
                                                   Module liblzma.so.5 without build-id.
                                                   Module libKF5Archive.so.5 without build-id.
                                                   Module libKF5GlobalAccel.so.5 without build-id.
                                                   Module libKF5DBusAddons.so.5 without build-id.
                                                   Module libQt5QuickTemplates2.so.5 without build-id.
                                                   Module libdbusmenu-qt5.so.2 without build-id.
                                                   Module libphonon4qt5.so.4 without build-id.
                                                   Module libattr.so.1 without build-id.
                                                   Module libacl.so.1 without build-id.
                                                   Module libKF5Solid.so.5 without build-id.
                                                   Module libKF5Codecs.so.5 without build-id.
                                                   Module libKF5AuthCore.so.5 without build-id.
                                                   Module libKF5Auth.so.5 without build-id.
                                                   Module libKF5ConfigWidgets.so.5 without build-id.
                                                   Module libKF5IconThemes.so.5 without build-id.
                                                   Module libKF5XmlGui.so.5 without build-id.
                                                   Module libKF5Bookmarks.so.5 without build-id.
                                                   Module libKF5Service.so.5 without build-id.
                                                   Module libKF5JobWidgets.so.5 without build-id.
                                                   Module libKF5KIOCore.so.5 without build-id.
                                                   Module libKF5KIOGui.so.5 without build-id.
                                                   Module libQt5Qml.so.5 without build-id.
                                                   Module libQt5QmlModels.so.5 without build-id.
                                                   Module libQt5Quick.so.5 without build-id.
                                                   Module libQt5QuickControls2.so.5 without build-id.
                                                   Module libKF5Notifications.so.5 without build-id.
                                                   Module libKF5KIOWidgets.so.5 without build-id.
                                                   Module libKF5KIOFileWidgets.so.5 without build-id.
                                                   Module KDEPlasmaPlatformTheme.so without build-id.
                                                   Module libXrender.so.1 without build-id.
                                                   Module libXcursor.so.1 without build-id.
                                                   Module libxcb-util.so.1 without build-id.
                                                   Module libxkbcommon-x11.so.0 without build-id.
                                                   Module libICE.so.6 without build-id.
                                                   Module libSM.so.6 without build-id.
                                                   Module libxcb-xinput.so.0 without build-id.
                                                   Module libxcb-xkb.so.1 without build-id.
                                                   Module libxcb-xinerama.so.0 without build-id.
                                                   Module libxcb-xfixes.so.0 without build-id.
                                                   Module libxcb-sync.so.1 without build-id.
                                                   Module libxcb-shape.so.0 without build-id.
                                                   Module libxcb-render.so.0 without build-id.
                                                   Module libxcb-render-util.so.0 without build-id.
                                                   Module libxcb-randr.so.0 without build-id.
                                                   Module libxcb-shm.so.0 without build-id.
                                                   Module libxcb-image.so.0 without build-id.
                                                   Module libxcb-icccm.so.4 without build-id.
                                                   Module libX11-xcb.so.1 without build-id.
                                                   Module libQt5XcbQpa.so.5 without build-id.
                                                   Module libqxcb.so without build-id.
                                                   Module libmp3lame.so.0 without build-id.
                                                   Module libmpg123.so.0 without build-id.
                                                   Module libogg.so.0 without build-id.
                                                   Module libopus.so.0 without build-id.
                                                   Module libvorbisenc.so.2 without build-id.
                                                   Module libvorbis.so.0 without build-id.
                                                   Module libFLAC.so.12 without build-id.
                                                   Module libbrotlicommon.so.1 without build-id.
                                                   Module libsndfile.so.1 without build-id.
                                                   Module libexpat.so.1 without build-id.
                                                   Module libbrotlidec.so.1 without build-id.
                                                   Module libgraphite2.so.3 without build-id.
                                                   Module libsystemd.so.0 without build-id.
                                                   Module libcap.so.2 without build-id.
                                                   Module libkeyutils.so.1 without build-id.
                                                   Module libkrb5support.so.0 without build-id.
                                                   Module libcom_err.so.3 without build-id.
                                                   Module libk5crypto.so.3 without build-id.
                                                   Module libkrb5.so.3 without build-id.
                                                   Module libpcre2-8.so.0 without build-id.
                                                   Module libpulsecommon-16.1.so without build-id.
                                                   Module libXdmcp.so.6 without build-id.
                                                   Module libXau.so.6 without build-id.
                                                   Module libffi.so.8 without build-id.
                                                   Module libxkbcommon.so.0 without build-id.
                                                   Module libfreetype.so.6 without build-id.
                                                   Module libfontconfig.so.1 without build-id.
                                                   Module libxcb-keysyms.so.1 without build-id.
                                                   Module libXfixes.so.3 without build-id.
                                                   Module libGLdispatch.so.0 without build-id.
                                                   Module libGLX.so.0 without build-id.
                                                   Module libzstd.so.1 without build-id.
                                                   Module libpcre2-16.so.0 without build-id.
                                                   Module libicudata.so.73 without build-id.
                                                   Module libicuuc.so.73 without build-id.
                                                   Module libicui18n.so.73 without build-id.
                                                   Module libharfbuzz.so.0 without build-id.
                                                   Module libdbus-1.so.3 without build-id.
                                                   Module libudev.so.1 without build-id.
                                                   Module libgssapi_krb5.so.2 without build-id.
                                                   Module libpulse.so.0 without build-id.
                                                   Module libpulse-mainloop-glib.so.0 without build-id.
                                                   Module libbz2.so.1 without build-id.
                                                   Module libquazip1-qt5.so.1.4.0 without build-id.
                                                   Module libxcb.so.1 without build-id.
                                                   Module libQt5WaylandClient.so.5 without build-id.
                                                   Module libKF5WindowSystem.so.5 without build-id.
                                                   Module libGL.so.1 without build-id.
                                                   Module libfftw3.so.3 without build-id.
                                                   Module libgcc_s.so.1 without build-id.
                                                   Module libstdc++.so.6 without build-id.
                                                   Module libQt5Core.so.5 without build-id.
                                                   Module libQt5Gui.so.5 without build-id.
                                                   Module libQt5X11Extras.so.5 without build-id.
                                                   Module libQt5DBus.so.5 without build-id.
                                                   Module libKF5CoreAddons.so.5 without build-id.
                                                   Module libXext.so.6 without build-id.
                                                   Module libX11.so.6 without build-id.
                                                   Module libIex-2_5.so.25 without build-id.
                                                   Module libIlmThread-2_5.so.25 without build-id.
                                                   Module libIexMath-2_5.so.25 without build-id.
                                                   Module libHalf-2_5.so.25 without build-id.
                                                   Module libImath-2_5.so.25 without build-id.
                                                   Module libIlmImf-2_5.so.26 without build-id.
                                                   Module libXi.so.6 without build-id.
                                                   Module libQt5Network.so.5 without build-id.
                                                   Module libQt5Multimedia.so.5 without build-id.
                                                   Module libz.so.1 without build-id.
                                                   Module libpng16.so.16 without build-id.
                                                   Module libKF5ConfigCore.so.5 without build-id.
                                                   Module libgslcblas.so.0 without build-id.
                                                   Module libgsl.so.27 without build-id.
                                                   Module libkritaversion.so.18 without build-id.
                                                   Module libKF5I18n.so.5 without build-id.
                                                   Module libQt5Concurrent.so.5 without build-id.
                                                   Module libQt5Xml.so.5 without build-id.
                                                   Module libQt5Widgets.so.5 without build-id.
                                                   Module libkritaglobal.so.18 without build-id.
                                                   Module libkritastore.so.18 without build-id.
                                                   Module libkritaplugin.so.18 without build-id.
                                                   Module libQt5Sql.so.5 without build-id.
                                                   Module libkritaresources.so.18 without build-id.
                                                   Module libKF5WidgetsAddons.so.5 without build-id.
                                                   Module libKF5GuiAddons.so.5 without build-id.
                                                   Module libKF5ConfigGui.so.5 without build-id.
                                                   Module libKF5ItemViews.so.5 without build-id.
                                                   Module libQt5PrintSupport.so.5 without build-id.
                                                   Module libkritawidgetutils.so.18 without build-id.
                                                   Module libkritaresourcewidgets.so.18 without build-id.
                                                   Module libkritacommand.so.18 without build-id.
                                                   Module libkritapigment.so.18 without build-id.
                                                   Module libQt5Svg.so.5 without build-id.
                                                   Module libkritaflake.so.18 without build-id.
                                                   Module libKF5Completion.so.5 without build-id.
                                                   Module libkritawidgets.so.18 without build-id.
                                                   Module libboost_system.so.1.81.0 without build-id.
                                                   Module libkritametadata.so.18 without build-id.
                                                   Module libkritapsdutils.so.18 without build-id.
                                                   Module libkritaimage.so.18 without build-id.
                                                   Module libkritalibbrush.so.18 without build-id.
                                                   Module libkritacolord.so.18 without build-id.
                                                   Module libkritacolor.so.18 without build-id.
                                                   Module libkritaimpex.so.18 without build-id.
                                                   Module libKF5Crash.so.5 without build-id.
                                                   Module libkritaui.so.18 without build-id.
                                                   Module .krita-wrapped without build-id.
                                                   Stack trace of thread 23084:
                                                   #0  0x00007fdf0657b1b7 _ZN14QOpenGLContext6createEv (libQt5Gui.so.5 + 0x17b1b7)
                                                   #1  0x00007fdf00c8747c _Z26initializeRendererSessionsv (KDEPlasmaPlatformTheme.so + 0x4747c)
                                                   #2  0x00007fdf060d1b7a _ZN23QCoreApplicationPrivate4initEv (libQt5Core.so.5 + 0x2d1b7a)
                                                   #3  0x00007fdf060d22ba _ZN16QCoreApplicationC2ERiPPci (libQt5Core.so.5 + 0x2d22ba)
                                                   #4  0x0000000000407a27 main (.krita-wrapped + 0x7a27)
                                                   #5  0x00007fdf0583dace __libc_start_call_main (libc.so.6 + 0x23ace)
                                                   #6  0x00007fdf0583db89 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x23b89)
                                                   #7  0x000000000040b195 _start (.krita-wrapped + 0xb195)
                                                   ELF object binary architecture: AMD x86-64
░░ Subject: Process 23084 (.krita-wrapped) dumped core
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ Documentation: man:core(5)
░░
░░ Process 23084 (.krita-wrapped) crashed and dumped core.
░░
░░ This usually indicates a programming error in the crashing program and
░░ should be reported to its vendor as a bug.
Sep 15 16:59:00 ryzennova systemd[1]: systemd-coredump@6-23211-0.service: Deactivated successfully.
░░ Subject: Unit succeeded
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░
░░ The unit systemd-coredump@6-23211-0.service has successfully entered the 'dead' state.

```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install Krita
2. Try to open Krita either via the desktop icon or terminal command
3. Error occurs (in terminal it says segmentation fault, on graphical it just doesn't open).

### Expected behavior
The application should open like normal

### Notify maintainers
@abbradar 
@sifmelcara
@nek0

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.52, NixOS, 23.11 (Tapir), 23.11.20230915.ace5093`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/6s86padm2iikrwhlq8nwfv0lw9d1sbvq-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/255372
