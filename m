From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: 1.6.1 -> 1.7
Date: Tue, 28 Dec 2021 16:25:31 +0000
Message-ID: <151902.c1002183965@nixpkgs.nixlore.dev>
In-Reply-To: <151902@nixpkgs.nixlore.dev>
References: <151902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151902#issuecomment-1002183965
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Synthetica9 thanks for the testing and feedback! :) Unfortunately I'm currently quite behind with testing as I wanted for Hydra to build more of staging-next but it's progressing slowly / will take a while (I might switch to cherry-picking for now).

> I'm this close 🤏🏻 to suggesting we just add a `sway_default_terminal`
symlink and patch the config to use that instead of keeping all old
terminals around for ~5 releases

That would also be an option. But then again I'm hoping that this'll be the last change of the default terminal emulator for a while. Last time we dropped `rxvt-unicode` quite late but already mentioned that `foot` will become the new default: https://github.com/NixOS/nixpkgs/commit/eb8a694d92332b62769e5b880a93b9ba96883e26

Given that `sway_default_terminal` won't help with copied/adapted configurations I'd suggest we simply make the change right away this time. It isn't ideal but then again every Sway user should have no issue figuring the problem out (it'll likely be a bit annoying and especially unexpected that `$mod+Enter` will likely be broken but usually everyone should use some sort of `dmenu` program to quickly investigate without even having to leave the Sway session; it's quite convenient that most Sway users should be power-users :D).

> Test also broke, see here:

I've added it to the TODOs, thanks. The full (debug) output should hopefully contain enough information to find a fix/workaround.

> vscod{e,ium} with ozone platform wayland also seem broken, but I assume that's a wlroots thing rather than a Sway thing

Oh, that doesn't sound good... :o Hopefully it doesn't affect the current Chromium as well. Unfortunately Ozone/Wayland is still far from stable (I forgot the official status but IIRC Igalia still considers it alpha or beta).

# Edit: VM test output

```
machine # [   13.256664] systemd[874]: Started D-Bus User Message Bus.
machine # [   15.563809] systemd[1]: Created slice Slice /system/systemd-coredump.
machine # [   15.572926] systemd[1]: Started Process Core Dump (PID 979/UID 0).
machine # [   16.034810] systemd-coredump[980]: Process 926 (sway) of user 1000 dumped core.
machine #
[...]
machine # Found module sway without build-id.
machine # Stack trace of thread 926:
machine # #0  0x00007f0f67b8bbaa raise (libc.so.6 + 0x3bbaa)
machine # #1  0x000000000045d1ba _sway_assert (sway + 0x5d1ba)
machine # #2  0x000000000045787d view_map (sway + 0x5787d)
machine # #3  0x000000000045b361 handle_map (sway + 0x5b361)
machine # #4  0x00007f0f67e255ec wlr_signal_emit_safe (libwlroots.so.10 + 0x8b5ec)
machine # #5  0x00007f0f67e2baa4 xwayland_surface_role_commit (libwlroots.so.10 + 0x91aa4)
machine # #6  0x00007f0f67e1b676 surface_commit_state (libwlroots.so.10 + 0x81676)
machine # #7  0x00007f0f6747286a ffi_call_unix64 (libffi.so.8 + 0x786a)
machine # #8  0x00007f0f674719c2 ffi_call_int (libffi.so.8 + 0x69c2)
machine # #9  0x00007f0f67e826a2 wl_closure_invoke (libwayland-server.so.0 + 0xd6a2)
machine # #10 0x00007f0f67e7db92 wl_client_connection_data (libwayland-server.so.0 + 0x8b92)
machine # #11 0x00007f0f67e80632 wl_event_loop_dispatch (libwayland-server.so.0 + 0xb632)
machine # #12 0x00007f0f67e7e2b5 wl_display_run (libwayland-server.so.0 + 0x92b5)
machine # #13 0x0000000000410cc5 main (sway + 0x10cc5)
machine # #14 0x00007f0f67b77780 __libc_start_main (libc.so.6 + 0x27780)
machine # #15 0x0000000000410e8a _start (sway + 0x10e8a)
machine #
machine # Stack trace of thread 928:
machine # #0  0x00007f0f67b42cf5 __futex_abstimed_wait_common64 (libpthread.so.0 + 0x14cf5)
machine # #1  0x00007f0f67b3cc22 pthread_cond_wait@@GLIBC_2.3.2 (libpthread.so.0 + 0xec22)
machine # #2  0x00007f0f651206bb util_queue_thread_func (kms_swrast_dri.so + 0x1cf6bb)
machine # #3  0x00007f0f65120317 impl_thrd_routine (kms_swrast_dri.so + 0x1cf317)
machine # #4  0x00007f0f67b36d40 start_thread (libpthread.so.0 + 0x8d40)
machine # #5  0x00007f0f67c4a43f __clone (libc.so.6 + 0xfa43f)
machine #
machine # [   16.233414] systemd[1]: systemd-coredump@0-979-0.service: Deactivated successfully.
```

Sway (normal output):
```
libEGL warning: DRI2: failed to create dri screen
00:00:00.079 [ERROR] [wlr] [EGL] command: eglInitialize, error: EGL_NOT_INITIALIZED (0x3001), message: "DRI2: failed to create screen"
libEGL warning: NEEDS EXTENSION: falling back to kms_swrast
00:00:00.901 [ERROR] [wlr] [render/allocator/gbm.c:114] gbm_bo_create failed
00:00:00.901 [ERROR] [wlr] [render/swapchain.c:109] Failed to allocate buffer
[...] // Repeats many times
00:00:00.904 [ERROR] [sway/config/output.c:501] Failed to commit output Virtual-1
00:00:00.006 [INFO] [swaybar/tray/icon.c:348] Warning: no icon themes loaded
libEGL warning: DRI2: failed to create dri screen
libEGL warning: NEEDS EXTENSION: falling back to kms_swrast
glamor: No eglstream capable devices found
Refusing to try glamor on llvmpipe
EGL setup failed, disabling glamor
Failed to initialize glamor, falling back to sw
00:00:05.633 [ERROR] [sway/tree/view.c:590] select_workspace:Expected to find a workspace
(EE) failed to read Wayland events: Broken pipe
X connection to :0 broken (explicit kill or server shutdown).
```
