From: "mhwombat" <mhwombat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't launch sway in a vmware virtual machine.
Date: Thu, 25 Nov 2021 18:30:37 +0000
Message-ID: <147392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147392
X-GitHub-Login: mhwombat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Can't launch sway in a vmware virtual machine. I'm using nixos-unstable.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Try to log into "sway + wayland" session, or alternatively, use `sway >sway.log 2>&1`.
The goes dark and the system hangs.

### Expected behavior
I expect sway to launch.

### Screenshots
Not applicable

### Additional context

Contents of sway.log:
```
VMware: No 3D enabled (0, Success).
VMware: No 3D enabled (0, Success).
00:00:00.108 [ERROR] [wlr] [render/egl.c:281] Software rendering detected, please use the WLR_RENDERER_ALLOW_SOFTWARE environment variable to proceed
00:00:00.108 [ERROR] [wlr] [EGL] command: eglMakeCurrent, error: EGL_BAD_DISPLAY (0x3008), message: "Invalid display (nil)"
00:00:00.108 [ERROR] [wlr] [render/gles2/renderer.c:742] Could not initialize EGL
00:00:00.109 [ERROR] [wlr] [backend/headless/backend.c:238] Failed to get DRM device FD from parent renderer
00:00:00.147 [ERROR] [wlr] [xwayland/sockets.c:63] Failed to bind socket @/tmp/.X11-unix/X0: Address already in use
00:00:00.242 [ERROR] [wlr] [render/drm_dumb_allocator.c:103] Failed to get PRIME handle from GEM handle: Operation not permitted
00:00:00.242 [ERROR] [wlr] [render/swapchain.c:109] Failed to allocate buffer
00:00:00.242 [ERROR] [wlr] [backend/drm/renderer.c:108] Failed to acquire swapchain buffer
00:00:00.242 [ERROR] [wlr] [backend/drm/drm.c:725] connector Virtual-1: Failed to initialize renderer: initial page-flip failed
00:00:00.242 [ERROR] [wlr] [backend/drm/drm.c:813] connector Virtual-1: Failed to initialize renderer for plane
00:00:00.242 [ERROR] [sway/config/output.c:417] Failed to commit output Virtual-1
00:00:00.243 [ERROR] [wlr] [render/drm_dumb_allocator.c:103] Failed to get PRIME handle from GEM handle: Operation not permitted
00:00:00.243 [ERROR] [wlr] [render/swapchain.c:109] Failed to allocate buffer
00:00:00.243 [ERROR] [wlr] [backend/drm/renderer.c:108] Failed to acquire swapchain buffer
00:00:00.243 [ERROR] [wlr] [backend/drm/drm.c:725] connector Virtual-1: Failed to initialize renderer: initial page-flip failed
00:00:00.243 [ERROR] [wlr] [backend/drm/drm.c:813] connector Virtual-1: Failed to initialize renderer for plane
VMware: No 3D enabled (0, Success).
libEGL warning: DRI2: failed to create dri screen
VMware: No 3D enabled (0, Success).
libEGL warning: DRI2: failed to create dri screen
glamor: No eglstream capable devices found
glamor: 'wl_drm' not supported
Missing Wayland requirements for glamor GBM backend
Missing Wayland requirements for glamor EGLStream backend
Failed to initialize glamor, falling back to sw
The XKEYBOARD keymap compiler (xkbcomp) reports:
> Warning:          Could not resolve keysym XF86BrightnessAuto
> Warning:          Could not resolve keysym XF86DisplayOff
> Warning:          Could not resolve keysym XF86Info

...more of the same; these warnings are OK

> Warning:          Could not resolve keysym XF86KbdLcdMenu5
Errors from xkbcomp are not fatal to the X server
The XKEYBOARD keymap compiler (xkbcomp) reports:
> Warning:          Unsupported maximum keycode 708, clipping.
>                   X11 cannot support keycodes above 255.
> Warning:          Could not resolve keysym XF86BrightnessAuto
> Warning:          Could not resolve keysym XF86DisplayOff

...more of the same; these warnings are OK

> Warning:          Could not resolve keysym XF86KbdLcdMenu5
Errors from xkbcomp are not fatal to the X server
[2021-11-25 17:38:21.022] [info] Resources files: /home/amy/.config/waybar/config, /home/amy/.config/waybar/style.css
The XKEYBOARD keymap compiler (xkbcomp) reports:
> Warning:          Unsupported maximum keycode 708, clipping.
>                   X11 cannot support keycodes above 255.
> Warning:          Could not resolve keysym XF86BrightnessAuto
> Warning:          Could not resolve keysym XF86DisplayOff

...more of the same; these warnings are OK

> Warning:          Could not resolve keysym XF86KbdLcdMenu5
Errors from xkbcomp are not fatal to the X server
00:01:17.894 [ERROR] [wlr] [libseat] [libseat/backend/logind.c:76] Ping failed: org.freedesktop.DBus.Error.NoReply: Method call timed out
00:02:45.741 [ERROR] [wlr] [backend/drm/drm.c:1594] drmHandleEvent failed
00:02:45.741 [ERROR] [wlr] [backend/drm/atomic.c:35] connector Virtual-1: Atomic commit failed (modeset): Permission denied
00:02:45.741 [ERROR] [wlr] [backend/drm/drm.c:1132] connector Virtual-1: Failed to disable CRTC 38
(EE) failed to read Wayland events: Broken pipe
wl_display_dispatch: Broken pipe
Gdk-Message: 17:41:05.323: Error reading events from display: Broken pipe

```
Add any other context about the problem here.

I can run KDE Plasma + Wayland, so I don't think it's a wayland issue per se. However, KDE Plasma + Wayland is *very, very* slow (much slower than Xmonad + X), so maybe that's related.

This virtual machine is configured **identically** to a physical machine of mine, apart from networking stuff. Sway works fine on the physical machine.

### Notify maintainers

@Synthetica9 
@yu-re-ka 
@primeos 

### Metadata

```console
$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.06 MiB download, 0.30 MiB unpacked):
  /nix/store/0wxn3wnk6qiv5kzl0w8abv9jzh8szgqz-bash-interactive-5.1-p8-dev
copying path '/nix/store/0wxn3wnk6qiv5kzl0w8abv9jzh8szgqz-bash-interactive-5.1-p8-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.81, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5pre20211007_844dd90`
 - channels(root): `"nixos-22.05pre333780.39cb89ef2ff"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: sway
# a list of nixos modules affected by the problem
module: sway
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/147392
