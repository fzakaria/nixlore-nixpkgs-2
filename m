From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 21.0.3 -> 21.1.1
Date: Thu, 06 May 2021 17:23:40 +0000
Message-ID: <119558.c833703726@nixpkgs.nixlore.dev>
In-Reply-To: <119558@nixpkgs.nixlore.dev>
References: <119558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119558#issuecomment-833703726
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From my perspective it doesn't seem like a good idea for NixOS 21.05.

Interestingly the VM test for Sway (https://github.com/NixOS/nixpkgs/pull/119558/checks?check_run_id=2519144774) did succeed and reports:
```
GL_VERSION: 3.1 Mesa 21.1.0
GL_RENDERER: llvmpipe (LLVM 11.1.0, 256 bits)
GL_VENDOR: Mesa/X.org
```

So I gave it another go on my system and `glinfo` as well as `glxgears` worked as expected in my running Sway session (using Mesa 21.1.0) but after quitting Sway I couldn't launch it anymore (with the same errors as above). I could really use some help on this as I'm out of ideas (don't even know a good way to debug/analyze this without a lot of effort).

If someone in this thread could test this update as well that would be helpful (doesn't have to be Sway - it'd be useful to see if other Wayland/X11 software is affected by this as well).

I'm using something like `hardware.opengl.package = (import /srv/nixpkgs/mesa { }).pkgs.mesa.drivers;` to test updates where `/srv/nixpkgs/mesa` points to a Git worktree with the 4 commits of this PR applied on top of `nixos-unstable`. So far that has worked fine for testing.

**Edit:**
I've just noticed that wlroots error now mentions DRI3 instead of DRI2 (likely simply due to the recent update to wlroots 0.13):
```
libEGL warning: MESA-LOADER: failed to open V: /run/opengl-driver/lib/dri/V_dri.so: cannot open shared object file: No such file or directory (search paths /run/opengl-driver/lib/dri)

00:00:00.070 [wlr] [EGL] command: eglInitialize, error: EGL_NOT_INITIALIZED (0x3001), message: "DRI3: failed to load driver"
libEGL warning: MESA-LOADER: failed to open V: /run/opengl-driver/lib/dri/V_dri.so: cannot open shared object file: No such file or directory (search paths /run/opengl-driver/lib/dri)

00:00:00.070 [wlr] [EGL] command: eglInitialize, error: EGL_NOT_INITIALIZED (0x3001), message: "DRI3: failed to load driver"
00:00:00.070 [wlr] [EGL] command: eglInitialize, error: EGL_NOT_INITIALIZED (0x3001), message: "eglInitialize"
00:00:00.070 [wlr] [render/egl.c:217] Failed to initialize EGL
00:00:00.070 [wlr] [EGL] command: eglMakeCurrent, error: EGL_BAD_DISPLAY (0x3008), message: "Invalid display (nil)"
00:00:00.070 [wlr] [render/wlr_renderer.c:263] Could not initialize EGL
00:00:00.070 [wlr] [backend/headless/backend.c:127] Failed to create renderer
00:00:00.071 [wlr] [backend/backend.c:245] failed to start backend 'headless'
00:00:00.071 [sway/server.c:55] Unable to create backend
```

I haven't really payed attention to the DRI part before but now I'm actually a bit confused why DRI is even used here. I thought the Direct Rendering Infrastructure (DRI) would only be relevant for X11 and that Wayland would use EGL directly:
- https://en.wikipedia.org/wiki/Direct_Rendering_Infrastructure
- https://dri.freedesktop.org/wiki/

But I guess EGL and DRI are just not that clearly separated for function names, messages, etc. (possibly due to function overlap but I'm not a graphics expert by any means so this is beyond me anyway).
