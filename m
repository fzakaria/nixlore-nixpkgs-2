From: "laikq" <laikq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nextcloud-client 3.0.2: crash when clicking systray icon
Date: Tue, 15 Jun 2021 10:51:26 +0000
Message-ID: <126929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126929
X-GitHub-Login: laikq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
nextcloud-client crashes when I click the systray icon.

**To Reproduce**
Steps to reproduce the behavior:
1. System: NixOS 21.05, nextcloud-client from 20.09 (!) (so, this is version 3.0.2)
2. Run `nextcloud`
3. Sync works, and I can access the settings menu by right-clicking on the systray icon, but when I click the systray icon with the left mouse button it crashes

**Expected behavior**
The systray menu should open when I click the systray icon.

**Additional context**
Reason why I switched to nextcloud-client from nixos 20.09: When starting nextcloud-client 3.2.1 (nixos 20.09 version), it gives me the error

> **Unsupported Server Version**
> The server on account XXXXXXXX@cloudstore.zih.tu-dresden.de runs an unsupported version 18.0.9.1. Using this client with unsupported server versions is untested and potentially dangerous. Proceed at your own risk.

as a notification, and crashes immediately after. So I switched to nextcloud-client 3.0.2.

Console output of running 3.0.2:
```bash
❯ nextcloud
libGL error: MESA-LOADER: failed to open iris: /nix/store/0c7c96gikmzv87i7lv3vq5s1cmfjd6zf-glibc-2.31-74/lib/libc.so.6: version `GLIBC_2.32' not found (required by /run/opengl-driver/lib/dri/iris_dri.so) (search paths /run/opengl-driver/lib/dri)
libGL error: failed to load driver: iris
libGL error: MESA-LOADER: failed to open iris: /nix/store/0c7c96gikmzv87i7lv3vq5s1cmfjd6zf-glibc-2.31-74/lib/libc.so.6: version `GLIBC_2.32' not found (required by /run/opengl-driver/lib/dri/iris_dri.so) (search paths /run/opengl-driver/lib/dri)
libGL error: failed to load driver: iris
libGL error: MESA-LOADER: failed to open swrast: /nix/store/0c7c96gikmzv87i7lv3vq5s1cmfjd6zf-glibc-2.31-74/lib/libc.so.6: version `GLIBC_2.32' not found (required by /run/opengl-driver/lib/dri/swrast_dri.so) (search paths /run/opengl-driver/lib/dri)
libGL error: failed to load driver: swrast
2021-06-15 12:22:10:548 [ debug default ]	[ unknown ]:	static bool LibSecretKeyring::findPassword(const QString&, const QString&, QKeychain::JobPrivate*)
2021-06-15 12:22:10:910 [ debug default ]	[ unknown ]:	static bool LibSecretKeyring::findPassword(const QString&, const QString&, QKeychain::JobPrivate*)
2021-06-15 12:22:10:913 [ debug default ]	[ unknown ]:	static bool LibSecretKeyring::findPassword(const QString&, const QString&, QKeychain::JobPrivate*)
2021-06-15 12:22:10:914 [ debug default ]	[ unknown ]:	static bool LibSecretKeyring::findPassword(const QString&, const QString&, QKeychain::JobPrivate*)
2021-06-15 12:22:10:916 [ debug default ]	[ unknown ]:	static bool LibSecretKeyring::findPassword(const QString&, const QString&, QKeychain::JobPrivate*)
2021-06-15 12:22:10:917 [ debug default ]	[ unknown ]:	static bool LibSecretKeyring::findPassword(const QString&, const QString&, QKeychain::JobPrivate*)
2021-06-15 12:22:10:918 [ debug default ]	[ unknown ]:	static bool LibSecretKeyring::findPassword(const QString&, const QString&, QKeychain::JobPrivate*)
2021-06-15 12:22:10:919 [ debug default ]	[ unknown ]:	static bool LibSecretKeyring::findPassword(const QString&, const QString&, QKeychain::JobPrivate*)
2021-06-15 12:22:10:921 [ debug default ]	[ unknown ]:	static bool LibSecretKeyring::findPassword(const QString&, const QString&, QKeychain::JobPrivate*)
2021-06-15 12:22:11:029 [ debug default ]	[ unknown ]:	static bool LibSecretKeyring::writePassword(const QString&, const QString&, const QString&, QKeychain::JobPrivate::Mode, const QByteArray&, QKeychain::JobPrivate*)
2021-06-15 12:22:11:098 [ debug default ]	[ unknown ]:	static bool LibSecretKeyring::writePassword(const QString&, const QString&, const QString&, QKeychain::JobPrivate::Mode, const QByteArray&, QKeychain::JobPrivate*)
# clicked on the nextcloud systray icon...
2021-06-15 12:29:47:246 [ debug nextcloud.gui.systray ]	[ OCC::Systray::computeWindowReferencePoint ]:	screenRect: QRect(0,0 1920x1080)
2021-06-15 12:29:47:246 [ debug nextcloud.gui.systray ]	[ OCC::Systray::computeWindowReferencePoint ]:	taskbarRect: QRect(0,0 1920x32)
2021-06-15 12:29:47:246 [ debug nextcloud.gui.systray ]	[ OCC::Systray::computeWindowReferencePoint ]:	taskbarScreenEdge: OCC::Systray::TaskBarPosition::Top
2021-06-15 12:29:47:246 [ debug nextcloud.gui.systray ]	[ OCC::Systray::computeWindowReferencePoint ]:	trayIconCenter: QPoint(1854,12)
2021-06-15 12:29:47:246 [ debug nextcloud.gui.systray ]	[ OCC::Systray::computeWindowPosition ]:	taskbarScreenEdge: OCC::Systray::TaskBarPosition::Top
2021-06-15 12:29:47:246 [ debug nextcloud.gui.systray ]	[ OCC::Systray::computeWindowPosition ]:	screenRect: QRect(0,0 1920x1080)
2021-06-15 12:29:47:246 [ debug nextcloud.gui.systray ]	[ OCC::Systray::computeWindowPosition ]:	windowRect (reference) QRect(1654,36 401x511)
2021-06-15 12:29:47:246 [ debug nextcloud.gui.systray ]	[ OCC::Systray::computeWindowPosition ]:	windowRect (adjusted ) QRect(1515,36 401x511)
2021-06-15 12:29:47:260 [ fatal default ]:	Failed to create OpenGL context for format QSurfaceFormat(version 2.0, options QFlags<QSurfaceFormat::FormatOption>(), depthBufferSize 24, redBufferSize -1, greenBufferSize -1, blueBufferSize -1, alphaBufferSize 8, stencilBufferSize 8, samples -1, swapBehavior QSurfaceFormat::DoubleBuffer, swapInterval 1, colorSpace QSurfaceFormat::DefaultColorSpace, profile  QSurfaceFormat::NoProfile) 
zsh: IOT instruction (core dumped)  nextcloud
```
Related issues: https://github.com/nextcloud/desktop/issues/2636, https://github.com/NixOS/nixpkgs/issues/103680

I removed `~/.cache/Nextcloud` once and tried starting nextcloud-client 3.0.2, but still the same error occurs (crash on click, similar command line output).

**Notify maintainers**
@caugner

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.42, NixOS, 21.05.961.1f91fd10406 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210601_5985b8b`
 - channels(root): `"emacs, nixos-21.05.961.1f91fd10406, nixos-hardware, nixos-old-20.09.4321.115dbbe82eb, nixos-unstable-21.11pre294801.432fc2d9a67, nixos-unstable-small-21.11pre295283.6aa2bb6a818"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - nextcloud-client
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/126929
