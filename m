From: "akamaus" <akamaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: undefined symbol: __clock_nanosleep, version GLIBC_PRIVATE in glibc-2.30
Date: Sat, 24 Apr 2021 06:23:51 +0000
Message-ID: <117388.c826043121@nixpkgs.nixlore.dev>
In-Reply-To: <117388@nixpkgs.nixlore.dev>
References: <117388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117388#issuecomment-826043121
X-GitHub-Login: akamaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bgrieder 
I stumbled upon the same error in completely different context, namely, `nix-shell -p python3Packages.ipython  -p python3Packages.pyqt5 --run 'QT_DEBUG_PLUGINS=1  ipython --gui=qt'` fails due to 
```
...
QFactoryLoader::QFactoryLoader() looking at "/nix/store/1w243ivv23nsnvy7in8id0rasxx4gkwm-qtbase-5.12.7-bin/lib/qt-5.12.7/plugins/platforms/libqxcb.so"
Found metadata in lib /nix/store/1w243ivv23nsnvy7in8id0rasxx4gkwm-qtbase-5.12.7-bin/lib/qt-5.12.7/plugins/platforms/libqxcb.so, metadata=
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
    "version": 330752
}


Got keys from plugin meta data ("xcb")
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/d44wd6n98f93hjr6q1d1phhh1hw7a17d-python3-3.8.8/bin/platforms" ...
Cannot load library /nix/store/1w243ivv23nsnvy7in8id0rasxx4gkwm-qtbase-5.12.7-bin/lib/qt-5.12.7/plugins/platforms/libqxcb.so: (/nix/store/6m2k8kx8h216jlx9dg3lp4m90bz05yck-glibc-2.30/lib/librt.so.1: undefined symbol: __clock_nanosleep, version GLIBC_PRIVATE)
QLibraryPrivate::loadPlugin failed on "/nix/store/1w243ivv23nsnvy7in8id0rasxx4gkwm-qtbase-5.12.7-bin/lib/qt-5.12.7/plugins/platforms/libqxcb.so" : "Cannot load library /nix/store/1w243ivv23nsnvy7in8id0rasxx4gkwm-qtbase-5.12.7-bin/lib/qt-5.12.7/plugins/platforms/libqxcb.so: (/nix/store/6m2k8kx8h216jlx9dg3lp4m90bz05yck-glibc-2.30/lib/librt.so.1: undefined symbol: __clock_nanosleep, version GLIBC_PRIVATE)"
qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx, eglfs, linuxfb, minimal, minimalegl, offscreen, vnc, xcb.

Aborted (core dumped)
```

could you please elaborate a bit on your fix?
