From: "sigmonsays" <sigmonsays@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: joplin-desktop: Missing font on ubuntu 20.04 causes app to be unusable
Date: Thu, 06 Jul 2023 13:55:04 +0000
Message-ID: <241932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241932
X-GitHub-Login: sigmonsays
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

font seems garbled.

First I installed joplin-desktop via nix-shell and ran it and received this picture https://snipboard.io/6lGn7y.jpg
nix-shell -p joplin-desktop

second I tried installing via home-manager thinking it could be a nix-shell and it would not even launch. Just got an OK message with unreadable text.

### Steps To Reproduce

There are some errors about GPU messages which could be the culprit also
```

0 sig@desktop3:~ λ  joplin-desktop
xdg-settings: invalid application name
Try 'xdg-settings --help' for more information.
[2:0706/135036.542761:ERROR:bus.cc(398)] Failed to connect to the bus: Could not parse server address: Unknown address type (examples of valid types are "tcp" and on UNIX "unix")
[2:0706/135036.542788:ERROR:bus.cc(398)] Failed to connect to the bus: Could not parse server address: Unknown address type (examples of valid types are "tcp" and on UNIX "unix")
[47:0706/135036.549088:ERROR:angle_platform_impl.cc(43)] Display.cpp:977 (initialize): ANGLE Display::initialize error 12289: glXQueryExtensionsString returned NULL
[47:0706/135036.549208:ERROR:gl_surface_egl.cc(852)] EGL Driver message (Critical) eglInitialize: glXQueryExtensionsString returned NULL
[47:0706/135036.549236:ERROR:gl_surface_egl.cc(1489)] eglInitialize OpenGL failed with error EGL_NOT_INITIALIZED, trying next display type
[47:0706/135036.549382:ERROR:angle_platform_impl.cc(43)] Display.cpp:977 (initialize): ANGLE Display::initialize error 12289: glXQueryExtensionsString returned NULL
[47:0706/135036.549409:ERROR:gl_surface_egl.cc(852)] EGL Driver message (Critical) eglInitialize: glXQueryExtensionsString returned NULL
[47:0706/135036.549486:ERROR:gl_surface_egl.cc(1489)] eglInitialize OpenGLES failed with error EGL_NOT_INITIALIZED
[47:0706/135036.549593:ERROR:gl_ozone_egl.cc(21)] GLSurfaceEGL::InitializeOneOff failed.
[47:0706/135036.550329:ERROR:viz_main_impl.cc(186)] Exiting GPU process due to errors during initialization
[56:0706/135036.557059:ERROR:angle_platform_impl.cc(43)] Display.cpp:977 (initialize): ANGLE Display::initialize error 12289: glXQueryExtensionsString returned NULL
[56:0706/135036.557115:ERROR:gl_surface_egl.cc(852)] EGL Driver message (Critical) eglInitialize: glXQueryExtensionsString returned NULL
[56:0706/135036.557140:ERROR:gl_surface_egl.cc(1489)] eglInitialize OpenGL failed with error EGL_NOT_INITIALIZED, trying next display type
[56:0706/135036.557299:ERROR:angle_platform_impl.cc(43)] Display.cpp:977 (initialize): ANGLE Display::initialize error 12289: glXQueryExtensionsString returned NULL
[56:0706/135036.557360:ERROR:gl_surface_egl.cc(852)] EGL Driver message (Critical) eglInitialize: glXQueryExtensionsString returned NULL
[56:0706/135036.557440:ERROR:gl_surface_egl.cc(1489)] eglInitialize OpenGLES failed with error EGL_NOT_INITIALIZED
[56:0706/135036.557522:ERROR:gl_ozone_egl.cc(21)] GLSurfaceEGL::InitializeOneOff failed.
[56:0706/135036.558372:ERROR:viz_main_impl.cc(186)] Exiting GPU process due to errors during initialization
[2:0706/135036.565782:ERROR:bus.cc(398)] Failed to connect to the bus: Could not parse server address: Unknown address type (examples of valid types are "tcp" and on UNIX "unix")
[77:0706/135036.577115:ERROR:angle_platform_impl.cc(43)] Display.cpp:977 (initialize): ANGLE Display::initialize error 12289: glXQueryExtensionsString returned NULL
[77:0706/135036.577172:ERROR:gl_surface_egl.cc(852)] EGL Driver message (Critical) eglInitialize: glXQueryExtensionsString returned NULL
[77:0706/135036.577195:ERROR:gl_surface_egl.cc(1489)] eglInitialize OpenGL failed with error EGL_NOT_INITIALIZED, trying next display type
[77:0706/135036.577327:ERROR:angle_platform_impl.cc(43)] Display.cpp:977 (initialize): ANGLE Display::initialize error 12289: glXQueryExtensionsString returned NULL
[77:0706/135036.577368:ERROR:gl_surface_egl.cc(852)] EGL Driver message (Critical) eglInitialize: glXQueryExtensionsString returned NULL
[77:0706/135036.577394:ERROR:gl_surface_egl.cc(1489)] eglInitialize OpenGLES failed with error EGL_NOT_INITIALIZED
[77:0706/135036.577415:ERROR:gl_ozone_egl.cc(21)] GLSurfaceEGL::InitializeOneOff failed.
[77:0706/135036.578156:ERROR:viz_main_impl.cc(186)] Exiting GPU process due to errors during initialization
```

### Expected behavior

i should be able to see the text instead of what appears to be letters replaced with github icons

### Screenshots

 https://snipboard.io/6lGn7y.jpg


### Notify maintainers
@hugoreeves
@qjoly


### Metadata
```

1 sig@desktop3:~ λ  nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.13.0-37-generic, Ubuntu, 20.04.4 LTS (Focal Fossa), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.16.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/241932
