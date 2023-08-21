From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qgis: 3.28.3 -> 3.30.1
Date: Mon, 21 Aug 2023 15:56:17 +0000
Message-ID: <224805.c1686594980@nixpkgs.nixlore.dev>
In-Reply-To: <224805@nixpkgs.nixlore.dev>
References: <224805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224805#issuecomment-1686594980
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to build with 

```
  preBuild = ''
    export QT_QPA_PLATFORM_PLUGIN_PATH=${qtbase.bin}/lib/qt-*/plugins/platforms
  '';
```

now.


Failed with

```
[11104/11129] Generating pap file for console auto-completion
FAILED: python/qsci_apis/PyQGIS.pap /build/source/build/python/qsci_apis/PyQGIS.pap
cd /build/source/build && /nix/store/syz2y6j53y5hpzbs7l0965zwxshi8iyl-python3-3.10.10/bin/python3.10 /build/source/python/qsci_apis/generate_console_pap.py -platform offscreen /build/source/build/python/qsci_apis/PyQGIS.pap /build/source/python/qsci_apis /build/source/build/python/qsci_apis
qt.qpa.plugin: Could not find the Qt platform plugin "offscreen" in "/nix/store/vjpm4nyl36fvw8pswzfzlfayw1c06135-qtbase-5.15.8-bin/lib/qt-*/plugins/platforms"
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx.
```


But ` libqoffscreen.so` exists on this path
```
ls /nix/store/vjpm4nyl36fvw8pswzfzlfayw1c06135-qtbase-5.15.8-bin/lib/qt-*/plugins/platforms
libqeglfs.so  libqlinuxfb.so  libqminimalegl.so  libqminimal.so  libqoffscreen.so  libqvnc.so  libqxcb.so
```
