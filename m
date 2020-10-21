From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qutebrowser doesn't start
Date: Wed, 21 Oct 2020 14:02:07 +0000
Message-ID: <101186.c713600363@nixpkgs.nixlore.dev>
In-Reply-To: <101186@nixpkgs.nixlore.dev>
References: <101186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101186#issuecomment-713600363
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj Thanks for another data point.
How would I go about checking if the issue is with a mesa update?
I tried reverting https://github.com/NixOS/nixpkgs/commit/e991a1ea1f28b26b41cc5ad596ddbfc3750d5427 but that (of course) will rebuild the world, which is not fun on my aging laptop.

For completeness sake, this is my qutebrowser log:
```
qutebrowser   
libGL error: MESA-LOADER: failed to open i965 (search paths /run/opengl-driver/lib/dri)
libGL error: failed to load driver: i965
libGL error: MESA-LOADER: failed to open i965 (search paths /run/opengl-driver/lib/dri)
libGL error: failed to load driver: i965
libGL error: MESA-LOADER: failed to open swrast (search paths /run/opengl-driver/lib/dri)
libGL error: failed to load driver: swrast
15:13:27 WARNING: QGLXContext: Failed to create dummy context
15:13:27 WARNING: WebEngineContext used before QtWebEngine::initialize() or OpenGL context creation failed.
15:13:28 WARNING: /nix/store/mwp688w771cmq49f3k1hh0dr9hasxxvg-qutebrowser-1.14.0/lib/python3.8/site-packages/qutebrowser/mainwindow/tabwidget.py:646: DeprecationWarning: an integer is required (got type float).  Implicit conversion to integers using __int__ is deprecated, and may be removed in a future version of Python.
  size = QSize(width, height)

15:13:28 CRITICAL: Failed to create OpenGL context for format QSurfaceFormat(version 2.0, options QFlags<QSurfaceFormat::FormatOption>(), depthBufferSize 24, redBufferSize -1, greenBufferSize -1, blueBufferSize -1, alphaBufferSize -1, stencilBufferSize 8, samples 0, swapBehavior QSurfaceFormat::DefaultSwapBehavior, swapInterval 1, colorSpace QSurfaceFormat::DefaultColorSpace, profile  QSurfaceFormat::NoProfile) 
[1]    1845 IOT instruction (core dumped)  qutebrowser
```
I find it odd that it mentions i965, even though I have a i915, afaik:
```
lshw -C video
these paths will be fetched (1.46 MiB download, 7.20 MiB unpacked):
  /nix/store/rp6pkr7l9l12g2zqx9xfs55zsnv4chaf-lshw-02.18b
copying path '/nix/store/rp6pkr7l9l12g2zqx9xfs55zsnv4chaf-lshw-02.18b' from 'https://cache.nixos.org'...
  *-display                 
       physical id: 2
       bus info: pci@0000:00:02.0
       version: 09
       width: 64 bits
       clock: 33MHz
       capabilities: msi pm bus_master cap_list rom
       configuration: driver=i915 latency=0
       resources: irq:29 memory:f0000000-f03fffff memory:e0000000-efffffff ioport:4000(size=64) memory:c0000-dffff
 ```
