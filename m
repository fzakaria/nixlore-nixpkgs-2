From: "Galagora" <Galagora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: maestral-qt and others: qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.
Date: Wed, 16 Sep 2020 13:28:34 +0000
Message-ID: <98067.c693405337@nixpkgs.nixlore.dev>
In-Reply-To: <98067@nixpkgs.nixlore.dev>
References: <98067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98067#issuecomment-693405337
X-GitHub-Login: Galagora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue with `calibre`
```
$ QT_DEBUG_PLUGINS=1 calibre
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/bqg8xfijzr2rs31m2sq8ckzwqwmsqz7n-poppler-utils-20.08.0/lib/qt-5.15.0/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/home/ao/doom-emacs/lib/qt-5.15.0/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/a6m8gph3qc5cq0jg1mrp11w6l3603jfh-swaybg-1.0/lib/qt-5.15.0/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/run/wrappers/lib/qt-5.15.0/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/home/ao/.nix-profile/lib/qt-5.15.0/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/etc/profiles/per-user/ao/lib/qt-5.15.0/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/var/nix/profiles/default/lib/qt-5.15.0/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/run/current-system/sw/lib/qt-5.15.0/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() looking at "/run/current-system/sw/lib/qt-5.15.0/plugins/platforms/libqwayland-egl.so"
Found metadata in lib /nix/store/q8sika34x6g080a0d9pkk6zlcld5grdl-qtwayland-5.15.0-bin/lib/qt-5.15.0/plugins/platforms/libqwayland-egl.so, metadata=
{
    "IID": "org.qt-project.Qt.QPA.QPlatformIntegrationFactoryInterface.5.3",
    "MetaData": {
        "Keys": [
            "wayland-egl"
        ]
    },
    "archreq": 0,
    "className": "QWaylandEglPlatformIntegrationPlugin",
    "debug": false,
    "version": 331520
}


Got keys from plugin meta data ("wayland-egl")
QFactoryLoader::QFactoryLoader() looking at "/run/current-system/sw/lib/qt-5.15.0/plugins/platforms/libqwayland-generic.so"
Found metadata in lib /nix/store/q8sika34x6g080a0d9pkk6zlcld5grdl-qtwayland-5.15.0-bin/lib/qt-5.15.0/plugins/platforms/libqwayland-generic.so, metadata=
{
    "IID": "org.qt-project.Qt.QPA.QPlatformIntegrationFactoryInterface.5.3",
    "MetaData": {
        "Keys": [
            "wayland"
        ]
    },
    "archreq": 0,
    "className": "QWaylandIntegrationPlugin",
    "debug": false,
    "version": 331520
}


Got keys from plugin meta data ("wayland")
QFactoryLoader::QFactoryLoader() looking at "/run/current-system/sw/lib/qt-5.15.0/plugins/platforms/libqwayland-xcomposite-egl.so"
Found metadata in lib /nix/store/q8sika34x6g080a0d9pkk6zlcld5grdl-qtwayland-5.15.0-bin/lib/qt-5.15.0/plugins/platforms/libqwayland-xcomposite-egl.so, metadata=
{
    "IID": "org.qt-project.Qt.QPA.QPlatformIntegrationFactoryInterface.5.3",
    "MetaData": {
        "Keys": [
            "wayland-xcomposite-egl"
        ]
    },
    "archreq": 0,
    "className": "QWaylandXCompositeEglPlatformIntegrationPlugin",
    "debug": false,
    "version": 331520
}


Got keys from plugin meta data ("wayland-xcomposite-egl")
QFactoryLoader::QFactoryLoader() looking at "/run/current-system/sw/lib/qt-5.15.0/plugins/platforms/libqwayland-xcomposite-glx.so"
Found metadata in lib /nix/store/q8sika34x6g080a0d9pkk6zlcld5grdl-qtwayland-5.15.0-bin/lib/qt-5.15.0/plugins/platforms/libqwayland-xcomposite-glx.so, metadata=
{
    "IID": "org.qt-project.Qt.QPA.QPlatformIntegrationFactoryInterface.5.3",
    "MetaData": {
        "Keys": [
            "wayland-xcomposite-glx"
        ]
    },
    "archreq": 0,
    "className": "QWaylandXCompositeGlxPlatformIntegrationPlugin",
    "debug": false,
    "version": 331520
}


Got keys from plugin meta data ("wayland-xcomposite-glx")
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/wy7cj276rxhil4wkxmmlpgqvk5x8cdkh-qtwayland-5.14.2-bin/lib/qt-5.14.2/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() looking at "/nix/store/wy7cj276rxhil4wkxmmlpgqvk5x8cdkh-qtwayland-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/libqwayland-egl.so"
Found metadata in lib /nix/store/wy7cj276rxhil4wkxmmlpgqvk5x8cdkh-qtwayland-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/libqwayland-egl.so, metadata=
{
    "IID": "org.qt-project.Qt.QPA.QPlatformIntegrationFactoryInterface.5.3",
    "MetaData": {
        "Keys": [
            "wayland-egl"
        ]
    },
    "archreq": 0,
    "className": "QWaylandEglPlatformIntegrationPlugin",
    "debug": false,
    "version": 331264
}


Got keys from plugin meta data ("wayland-egl")
QFactoryLoader::QFactoryLoader() looking at "/nix/store/wy7cj276rxhil4wkxmmlpgqvk5x8cdkh-qtwayland-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/libqwayland-generic.so"
Found metadata in lib /nix/store/wy7cj276rxhil4wkxmmlpgqvk5x8cdkh-qtwayland-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/libqwayland-generic.so, metadata=
{
    "IID": "org.qt-project.Qt.QPA.QPlatformIntegrationFactoryInterface.5.3",
    "MetaData": {
        "Keys": [
            "wayland"
        ]
    },
    "archreq": 0,
    "className": "QWaylandIntegrationPlugin",
    "debug": false,
    "version": 331264
}


Got keys from plugin meta data ("wayland")
QFactoryLoader::QFactoryLoader() looking at "/nix/store/wy7cj276rxhil4wkxmmlpgqvk5x8cdkh-qtwayland-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/libqwayland-xcomposite-egl.so"
Found metadata in lib /nix/store/wy7cj276rxhil4wkxmmlpgqvk5x8cdkh-qtwayland-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/libqwayland-xcomposite-egl.so, metadata=
{
    "IID": "org.qt-project.Qt.QPA.QPlatformIntegrationFactoryInterface.5.3",
    "MetaData": {
        "Keys": [
            "wayland-xcomposite-egl"
        ]
    },
    "archreq": 0,
    "className": "QWaylandXCompositeEglPlatformIntegrationPlugin",
    "debug": false,
    "version": 331264
}


Got keys from plugin meta data ("wayland-xcomposite-egl")
QFactoryLoader::QFactoryLoader() looking at "/nix/store/wy7cj276rxhil4wkxmmlpgqvk5x8cdkh-qtwayland-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/libqwayland-xcomposite-glx.so"
Found metadata in lib /nix/store/wy7cj276rxhil4wkxmmlpgqvk5x8cdkh-qtwayland-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/libqwayland-xcomposite-glx.so, metadata=
{
    "IID": "org.qt-project.Qt.QPA.QPlatformIntegrationFactoryInterface.5.3",
    "MetaData": {
        "Keys": [
            "wayland-xcomposite-glx"
        ]
    },
    "archreq": 0,
    "className": "QWaylandXCompositeGlxPlatformIntegrationPlugin",
    "debug": false,
    "version": 331264
}


Got keys from plugin meta data ("wayland-xcomposite-glx")
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/hmaq5b8hj3hk7xdgknj2h58qknrbxb23-qtdeclarative-5.14.2-bin/lib/qt-5.14.2/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/s7vbwk79awc5m0dpl13c8gyaik1l9h4q-qtsvg-5.14.2-bin/lib/qt-5.14.2/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() looking at "/nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/libqeglfs.so"
Found metadata in lib /nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/libqeglfs.so, metadata=
{
    "IID": "org.qt-project.Qt.QPA.QPlatformIntegrationFactoryInterface.5.3",
    "MetaData": {
        "Keys": [
            "eglfs"
        ]
    },
    "archreq": 0,
    "className": "QEglFSIntegrationPlugin",
    "debug": false,
    "version": 331264
}


Got keys from plugin meta data ("eglfs")
QFactoryLoader::QFactoryLoader() looking at "/nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/libqlinuxfb.so"
Found metadata in lib /nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/libqlinuxfb.so, metadata=
{
    "IID": "org.qt-project.Qt.QPA.QPlatformIntegrationFactoryInterface.5.3",
    "MetaData": {
        "Keys": [
            "linuxfb"
        ]
    },
    "archreq": 0,
    "className": "QLinuxFbIntegrationPlugin",
    "debug": false,
    "version": 331264
}


Got keys from plugin meta data ("linuxfb")
QFactoryLoader::QFactoryLoader() looking at "/nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/libqminimal.so"
Found metadata in lib /nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/libqminimal.so, metadata=
{
    "IID": "org.qt-project.Qt.QPA.QPlatformIntegrationFactoryInterface.5.3",
    "MetaData": {
        "Keys": [
            "minimal"
        ]
    },
    "archreq": 0,
    "className": "QMinimalIntegrationPlugin",
    "debug": false,
    "version": 331264
}


Got keys from plugin meta data ("minimal")
QFactoryLoader::QFactoryLoader() looking at "/nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/libqminimalegl.so"
Found metadata in lib /nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/libqminimalegl.so, metadata=
{
    "IID": "org.qt-project.Qt.QPA.QPlatformIntegrationFactoryInterface.5.3",
    "MetaData": {
        "Keys": [
            "minimalegl"
        ]
    },
    "archreq": 0,
    "className": "QMinimalEglIntegrationPlugin",
    "debug": false,
    "version": 331264
}


Got keys from plugin meta data ("minimalegl")
QFactoryLoader::QFactoryLoader() looking at "/nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/libqoffscreen.so"
Found metadata in lib /nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/libqoffscreen.so, metadata=
{
    "IID": "org.qt-project.Qt.QPA.QPlatformIntegrationFactoryInterface.5.3",
    "MetaData": {
        "Keys": [
            "offscreen"
        ]
    },
    "archreq": 0,
    "className": "QOffscreenIntegrationPlugin",
    "debug": false,
    "version": 331264
}


Got keys from plugin meta data ("offscreen")
QFactoryLoader::QFactoryLoader() looking at "/nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/libqvnc.so"
Found metadata in lib /nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/libqvnc.so, metadata=
{
    "IID": "org.qt-project.Qt.QPA.QPlatformIntegrationFactoryInterface.5.3",
    "MetaData": {
        "Keys": [
            "vnc"
        ]
    },
    "archreq": 0,
    "className": "QVncIntegrationPlugin",
    "debug": false,
    "version": 331264
}


Got keys from plugin meta data ("vnc")
QFactoryLoader::QFactoryLoader() looking at "/nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/libqxcb.so"
Found metadata in lib /nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/libqxcb.so, metadata=
{
    "IID": "org.qt-project.Qt.QPA.QPlatformIntegrationFactoryInterface.5.3",
    "MetaData": {
        "Keys": [
            "xcb"
        ]
    },
    "archreq": 0,
    "className": "QXcbIntegrationPlugin",
    "debug": false,
    "version": 331264
}


Got keys from plugin meta data ("xcb")
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/bs03sg8b0gq2zr4v252hh9psp780qj5q-python3-3.8.5/bin/platforms" ...
Cannot load library /nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/libqxcb.so: (/nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/../../../../../p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib/libQt5XcbQpa.so.5: undefined symbol: _ZN22QWindowSystemInterface16handleMouseEventINS_15DefaultDeliveryEEEvP7QWindowmRK7QPointFS6_6QFlagsIN2Qt11MouseButtonEES9_N6QEvent4TypeES7_INS8_16KeyboardModifierEENS8_16MouseEventSourceE, version Qt_5_PRIVATE_API)
QLibraryPrivate::loadPlugin failed on "/nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/libqxcb.so" : "Cannot load library /nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/libqxcb.so: (/nix/store/gm1s9lnk2xkii2gj3qwddb93ss8gcg38-qtbase-5.14.2-bin/lib/qt-5.14.2/plugins/platforms/../../../../../p0xr68q9fiixq7jnbd7vc2xyilckiz5s-qtbase-5.14.2/lib/libQt5XcbQpa.so.5: undefined symbol: _ZN22QWindowSystemInterface16handleMouseEventINS_15DefaultDeliveryEEEvP7QWindowmRK7QPointFS6_6QFlagsIN2Qt11MouseButtonEES9_N6QEvent4TypeES7_INS8_16KeyboardModifierEENS8_16MouseEventSourceE, version Qt_5_PRIVATE_API)"
qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx, eglfs, linuxfb, minimal, minimalegl, offscreen, vnc, xcb.

[1]    3176 abort (core dumped)  calibre
```

You should leave this issue open; make it a tracking issue for the bug.
