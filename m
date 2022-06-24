From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't change screen resolutions in Plasma
Date: Fri, 24 Jun 2022 03:35:19 +0000
Message-ID: <178393.c1165159051@nixpkgs.nixlore.dev>
In-Reply-To: <178393@nixpkgs.nixlore.dev>
References: <178393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178393#issuecomment-1165159051
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried and I **can** change the resolution but I **also** get the message that you do:
```
$ systemsettings
kf.service.services: The desktop entry file "/run/current-system/sw/share/applications/kcm_krunnersettings.desktop" has Type= "Application" but no Exec line
kf.service.sycoca: Invalid Service :  "/run/current-system/sw/share/applications/kcm_krunnersettings.desktop"
QQmlEngine::setContextForObject(): Object already has a QQmlContext
qt.qpa.wayland: Wayland does not support QWindow::requestActivate()
kf.coreaddons: "Could not load plugin from kcm_kscreen: The shared library was not found."
QQmlEngine::setContextForObject(): Object already has a QQmlContext
qml: The item SubCategoryPage_QMLTYPE_103(0xe53140) is already in the PageRow
kf.coreaddons: "Could not load plugin from kcm_kscreen: The shared library was not found."
```

Both `$ kscreen-console config` and `$ kscreen-console outputs` give me lots of output.

Could you try to run this:
```
$ rm $HOME/.cache/systemsettings/qmlcache
```

And then try again?
