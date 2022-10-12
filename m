From: "cathaysia" <cathaysia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qtcreator cannot start in rhel9 by nix
Date: Wed, 12 Oct 2022 03:52:40 +0000
Message-ID: <195615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195615
X-GitHub-Login: cathaysia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I install nix on rhel9, and run qtcreator by:

> nix-shell -p qt5Full qtcreator --run qtcreator --pure

then qtcreator core dumped:
```
qt.glx: qglx_findConfig: Failed to finding matching FBConfig for QSurfaceFormat(version 2.0, options QFlags<QSurfaceFormat::FormatOption>(), depthBufferSize -1, redBufferSize 1, greenBufferSize 1, blueBufferSize 1, alphaBufferSize -1, stencilBufferSize -1, samples -1, swapBehavior QSurfaceFormat::SingleBuffer, swapInterval 1, colorSpace QSurfaceFormat::DefaultColorSpace, profile  QSurfaceFormat::NoProfile)
qt.glx: qglx_findConfig: Failed to finding matching FBConfig for QSurfaceFormat(version 2.0, options QFlags<QSurfaceFormat::FormatOption>(), depthBufferSize -1, redBufferSize 1, greenBufferSize 1, blueBufferSize 1, alphaBufferSize -1, stencilBufferSize -1, samples -1, swapBehavior QSurfaceFormat::SingleBuffer, swapInterval 1, colorSpace QSurfaceFormat::DefaultColorSpace, profile  QSurfaceFormat::NoProfile)
Could not initialize GLX
/tmp/nix-shell-25019-0/rc: line 3: 27562 Aborted                 (core dumped) qtcreator
```
I know I can make it work by set QT_XCB_GL_INTEGRATION=none, but in this way, QmlDesign and QmlProfiler plugin cannot work. Did there has a better way?

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.14.0-70.26.1.el9_0.x86_64, Red Hat Enterprise Linux, 9.0 (Plow), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(tea): `"nixpkgs-22.05"`
 - nixpkgs: `/home/tea/.nix-defexpr/channels/nixpkgs`
```
notes:

- Dell Inc. Dell G15 5511
- 11th Gen Intel® Core™ i7-11800H @ 2.30GHz × 16
- NVIDIA Corporation GA106M [GeForce RTX 3060 Mobile / Max-Q] / Mesa Intel® UHD Graphics (TGL GT1)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/195615
