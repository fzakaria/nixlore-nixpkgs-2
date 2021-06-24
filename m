From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sway: 1.6 -> 1.6.1
Date: Thu, 24 Jun 2021 19:12:43 +0000
Message-ID: <128036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128036
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Depends on #127897.
TODO: Fix the test (segfaults on exit).

Sway debug output without `WLR_RENDERER_ALLOW_SOFTWARE`
```
00:00:00.034 [DEBUG] [sway/server.c:47] Preparing Wayland server initialization
00:00:00.044 [INFO] [wlr] [libseat] [libseat/libseat.c:67] Seat opened with backend 'logind'
00:00:00.044 [INFO] [wlr] [backend/session/session.c:110] Successfully loaded libseat session
00:00:00.045 [INFO] [wlr] [backend/backend.c:223] Found 1 GPUs
00:00:00.045 [INFO] [wlr] [backend/drm/backend.c:183] Initializing DRM backend for /dev/dri/card0 (virtio_gpu)
00:00:00.045 [DEBUG] [wlr] [backend/drm/drm.c:85] Using atomic DRM interface
00:00:00.045 [DEBUG] [wlr] [backend/drm/drm.c:98] ADDFB2 modifiers unsupported
00:00:00.045 [INFO] [wlr] [backend/drm/drm.c:260] Found 1 DRM CRTCs
00:00:00.045 [INFO] [wlr] [backend/drm/drm.c:187] Found 2 DRM planes
00:00:00.163 [ERROR] [wlr] [render/egl.c:281] Software rendering detected, please use the WLR_RENDERER_ALLOW_SOFTWARE environment variable to proceed
00:00:00.163 [ERROR] [wlr] [EGL] command: eglMakeCurrent, error: EGL_BAD_DISPLAY (0x3008), message: "Invalid display (nil)"
00:00:00.163 [ERROR] [wlr] [render/gles2/renderer.c:743] Could not initialize EGL
00:00:00.164 [DEBUG] [wlr] [render/wlr_renderer.c:281] Failed to create GLES2 renderer
00:00:00.164 [INFO] [wlr] [render/pixman/renderer.c:550] Creating pixman renderer
00:00:00.164 [DEBUG] [wlr] [render/allocator.c:50] Trying to create drm dumb allocator
00:00:00.164 [DEBUG] [wlr] [render/drm_dumb_allocator.c:246] Created DRM dumb allocator with node /dev/dri/card0
00:00:00.164 [INFO] [sway/main.c:396] Starting sway version 1.6.1
00:00:00.164 [DEBUG] [sway/server.c:60] Initializing Wayland server
00:00:00.164 [DEBUG] [wlr] [types/wlr_idle.c:247] idle manager created
00:00:00.164 [INFO] [wlr] [backend/noop/backend.c:59] Creating noop backend
00:00:00.164 [INFO] [wlr] [backend/headless/backend.c:228] Creating headless backend with parent renderer
00:00:00.164 [ERROR] [wlr] [backend/headless/backend.c:239] Failed to get DRM device FD from parent renderer
00:00:00.164 [DEBUG] [wlr] [render/allocator.c:40] Trying to create shm allocator
00:00:00.164 [DEBUG] [wlr] [render/shm_allocator.c:115] Created shm allocator
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Relase notes)](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/128036
base-commit: 1c8bc6c2f175093919adef92a25bcb975b6c11fa
