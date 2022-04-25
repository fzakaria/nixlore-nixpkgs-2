From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Thunar segfault after a background process finishes
Date: Mon, 25 Apr 2022 00:41:02 +0000
Message-ID: <170167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170167
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Simple operations happen fine without problem but if an operation spawns a progress bar like a copy of a lot of files or a big file then after the process complete thunar just quits and segfaults.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `dd if=/dev/zero of=somefile.img bs=1M count=10000 status=progress`
2. Browse to where you created that img file using thunar
3. Ctrl+C Ctrl+V -- Just copy and paste the file, can be anywhere.
4. The process will happen nicely with a progress bar but right after it's done thunar will just commit die

### Expected behavior
Thunar keeps working after a long (not trivial) operation

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Segfault information obtained via `journalctl -f` while the tests were happening.
```
abr 24 21:27:40 acer-nix kernel: traps: .thunar-wrapped[409861] general protection fault ip:7f724268b023 sp:7ffd325238c0 error:0 in libgtk-3.so.0.2404.29[7f7242316000+379000]
abr 24 21:27:40 acer-nix systemd[1]: Started Process Core Dump (PID 411723/UID 0).
abr 24 21:27:40 acer-nix dhcpcd[2266]: enp2s0f1: requesting DHCPv6 information
abr 24 21:27:42 acer-nix systemd-coredump[411724]: [🡕] Process 409861 (.thunar-wrapped) of user 1000 dumped core.
                                                   
                                                   Module linux-vdso.so.1 with build-id d91820235c8ef3c8490cfd1b8717b77385bf8b90
                                                   Module thunar-wallpaper-plugin.so without build-id.
                                                   Module thunar-archive-plugin.so without build-id.
                                                   Module librsvg-2.so.2 without build-id.
                                                   Module libpixbufloader-svg.so without build-id.
                                                   Module libgioremote-volume-monitor.so without build-id.
                                                   Module libxfce4kbd-private-3.so.0 without build-id.
                                                   Module thunar-uca.so without build-id.
                                                   Module libgvfscommon.so without build-id.
                                                   Module libgvfsdbus.so without build-id.
                                                   Module libxfconfgsettingsbackend.so without build-id.
                                                   Module libgpg-error.so.0 without build-id.
                                                   Module libgcrypt.so.20 without build-id.
                                                   Module libcap.so.2 without build-id.
                                                   Module liblz4.so.1 without build-id.
                                                   Module libzstd.so.1 without build-id.
                                                   Module liblzma.so.5 without build-id.
                                                   Module libgcc_s.so.1 without build-id.
                                                   Module libstdc++.so.6 without build-id.
                                                   Module libicudata.so.70 without build-id.
                                                   Module libsystemd.so.0 without build-id.
                                                   Module libblkid.so.1 with build-id 61b22bf07a841dc9ed49f9765bc91e0e71267f7e
                                                   Module libdatrie.so.1 without build-id.
                                                   Module libGLX.so.0 without build-id.
                                                   Module libXdmcp.so.6 without build-id.
                                                   Module libXau.so.6 without build-id.
                                                   Module libGLdispatch.so.0 without build-id.
                                                   Module libxml2.so.2 without build-id.
                                                   Module libjson-glib-1.0.so.0 without build-id.
                                                   Module libsqlite3.so.0 with build-id 6ad9ac43fd4fcec64b7b6dfebe021eef03f898ca
                                                   Module libicui18n.so.70 without build-id.
                                                   Module libicuuc.so.70 without build-id.
                                                   Module libatspi.so.0 without build-id.
                                                   Module libdbus-1.so.3 without build-id.
                                                   Module libexpat.so.1 without build-id.
                                                   Module libbz2.so.1 without build-id.
                                                   Module libX11-xcb.so.1 without build-id.
                                                   Module libxcb-util.so.1 without build-id.
                                                   Module libgraphite2.so.3 without build-id.
                                                   Module ld-linux-x86-64.so.2 with build-id 30c57076927b082f79b8e0307c2ade477e78866b
                                                   Module libpcre.so.1 without build-id.
                                                   Module libffi.so.8 without build-id.
                                                   Module libselinux.so.1 without build-id.
                                                   Module libmount.so.1 with build-id f09895bf7359bf6b31be1dd2d8b7f0cc54a78ed7
                                                   Module libthai.so.0 without build-id.
                                                   Module libgthread-2.0.so.0 with build-id b4f5c65b985bccbd6328480e35fb1b525c4168fd
                                                   Module libjpeg.so.62 without build-id.
                                                   Module libpthread.so.0 with build-id 7e1bb32908f70cf0fc00d66c983160c7b115f188
                                                   Module librt.so.1 with build-id f610c78fef64474570c8ba2b5c00427c340d1e84
                                                   Module libGL.so.1 without build-id.
                                                   Module libXrender.so.1 without build-id.
                                                   Module libxcb-render.so.0 without build-id.
                                                   Module libxcb.so.1 without build-id.
                                                   Module libxcb-shm.so.0 without build-id.
                                                   Module libpng16.so.16 without build-id.
                                                   Module libdl.so.2 with build-id c06f3da244980c9a6e8e2a1e4d8990a085103471
                                                   Module libEGL.so.1 without build-id.
                                                   Module libfreetype.so.6 without build-id.
                                                   Module libpixman-1.so.0 with build-id e543e4db693226a37e0c1af6b6ee9224c1b47b63
                                                   Module libXinerama.so.1 without build-id.
                                                   Module libXrandr.so.2 without build-id.
                                                   Module libXcomposite.so.1 without build-id.
                                                   Module libXcursor.so.1 without build-id.
                                                   Module libXext.so.6 without build-id.
                                                   Module libwayland-egl.so.1 with build-id a13b79b32a09a96f5df69cc5acadbfda6a509b0f
                                                   Module libwayland-cursor.so.0 with build-id 524fd5133c3a6674f347e2c4aa584acc511fcbde
                                                   Module libwayland-client.so.0 with build-id 45e2076feb37f91b15990758f811e5e0338a2fb3
                                                   Module libxkbcommon.so.0 without build-id.
                                                   Module libXfixes.so.3 without build-id.
                                                   Module libtracker-sparql-3.0.so.0 without build-id.
                                                   Module libatk-bridge-2.0.so.0 without build-id.
                                                   Module libXi.so.6 without build-id.
                                                   Module libepoxy.so.0 without build-id.
                                                   Module libfribidi.so.0 without build-id.
                                                   Module libfontconfig.so.1 without build-id.
                                                   Module libpangoft2-1.0.so.0 without build-id.
                                                   Module libstartup-notification-1.so.0 without build-id.
                                                   Module libuuid.so.1 with build-id 5e3c36f16c9a47e9311eb52ca3becf4a885cda3c
                                                   Module libudev.so.1 without build-id.
                                                   Module libm.so.6 with build-id bb1ad44ec0afbc9acf56402168c25a629dfd7adb
                                                   Module libX11.so.6 without build-id.
                                                   Module libcairo-gobject.so.2 with build-id 05c4ef277157c7284df9fef6c182cea2d364822a
                                                   Module libharfbuzz.so.0 without build-id.
                                                   Module libpangocairo-1.0.so.0 without build-id.
                                                   Module libz.so.1 without build-id.
                                                   Module libgmodule-2.0.so.0 with build-id 4080e7e72c752ae8ab4331f44f085a685a744094
                                                   Module libc.so.6 with build-id b2073195a02092e5988e0c88ddbe22da749f69ac
                                                   Module libglib-2.0.so.0 with build-id 24d88f2adb3db24c34f9ad621f772b856c7d4a11
                                                   Module libgobject-2.0.so.0 with build-id 00e12bb4b861118cda92b66a299d308a69360f3b
                                                   Module libgio-2.0.so.0 with build-id a68fb56a72583f7f51403d6ef1e485a4a72a7ced
                                                   Module libpango-1.0.so.0 without build-id.
                                                   Module libxfconf-0.so.3 without build-id.
                                                   Module libxfce4util.so.7 without build-id.
                                                   Module libgdk_pixbuf-2.0.so.0 with build-id 2479465a0d6b9071753c6883b013ed7283db85e8
                                                   Module libcairo.so.2 with build-id c2905b7a90de8e2d0df5cf44e3efead78eb4e607
                                                   Module libatk-1.0.so.0 without build-id.
                                                   Module libgdk-3.so.0 with build-id aec011cbef7b06ae5e37135e4742f9f0ae4285ed
                                                   Module libgtk-3.so.0 with build-id 0af3db8336812ba0d6360bad8de517c02a49d1b8
                                                   Module libxfce4ui-2.so.0 without build-id.
                                                   Module libICE.so.6 without build-id.
                                                   Module libSM.so.6 without build-id.
                                                   Module libnotify.so.4 without build-id.
                                                   Module libgudev-1.0.so.0 without build-id.
                                                   Module libexo-2.so.0 without build-id.
                                                   Module libthunarx-3.so.0 without build-id.
                                                   Module .thunar-wrapped without build-id.
                                                   Stack trace of thread 409861:
                                                   #0  0x00007f724268b023 gtk_tray_icon_manager_filter (libgtk-3.so.0 + 0x408023)
                                                   #1  0x00007f724220e11f gdk_event_apply_filters (libgdk-3.so.0 + 0x9511f)
                                                   #2  0x00007f724220e452 _gdk_x11_display_queue_events (libgdk-3.so.0 + 0x95452)
                                                   #3  0x00007f72421b2660 gdk_display_get_event (libgdk-3.so.0 + 0x39660)
                                                   #4  0x00007f724220e1b2 gdk_event_source_dispatch (libgdk-3.so.0 + 0x951b2)
                                                   #5  0x00007f7241c26e3b g_main_context_dispatch (libglib-2.0.so.0 + 0x56e3b)
                                                   #6  0x00007f7241c270e8 g_main_context_iterate.constprop.0 (libglib-2.0.so.0 + 0x570e8)
                                                   #7  0x00007f7241c2719f g_main_context_iteration (libglib-2.0.so.0 + 0x5719f)
                                                   #8  0x00007f7241e4a605 g_application_run (libgio-2.0.so.0 + 0xe2605)
                                                   #9  0x0000000000423932 main (.thunar-wrapped + 0x23932)
                                                   #10 0x00007f72419fe1d7 __libc_start_call_main (libc.so.6 + 0x2d1d7)
                                                   #11 0x00007f72419fe297 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2d297)
                                                   #12 0x00000000004239c1 _start (.thunar-wrapped + 0x239c1)
                                                   
                                                   Stack trace of thread 411363:
                                                   #0  0x00007f7241ad5cb9 syscall (libc.so.6 + 0x104cb9)
                                                   #1  0x00007f7241c7af42 g_cond_wait_until (libglib-2.0.so.0 + 0xaaf42)
                                                   #2  0x00007f7241bf5761 g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x25761)
                                                   #3  0x00007f7241c51dea g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x81dea)
                                                   #4  0x00007f7241c513cd g_thread_proxy (libglib-2.0.so.0 + 0x813cd)
                                                   #5  0x00007f7241a5aeb2 start_thread (libc.so.6 + 0x89eb2)
                                                   #6  0x00007f7241add31c __clone3 (libc.so.6 + 0x10c31c)
                                                   
                                                   Stack trace of thread 409862:
                                                   #0  0x00007f7241ad0f89 __poll (libc.so.6 + 0xfff89)
                                                   #1  0x00007f7241c2707e g_main_context_iterate.constprop.0 (libglib-2.0.so.0 + 0x5707e)
                                                   #2  0x00007f7241c2719f g_main_context_iteration (libglib-2.0.so.0 + 0x5719f)
                                                   #3  0x00007f7241c271f1 glib_worker_main (libglib-2.0.so.0 + 0x571f1)
                                                   #4  0x00007f7241c513cd g_thread_proxy (libglib-2.0.so.0 + 0x813cd)
                                                   #5  0x00007f7241a5aeb2 start_thread (libc.so.6 + 0x89eb2)
                                                   #6  0x00007f7241add31c __clone3 (libc.so.6 + 0x10c31c)
                                                   
                                                   Stack trace of thread 409863:
                                                   #0  0x00007f7241ad0f89 __poll (libc.so.6 + 0xfff89)
                                                   #1  0x00007f7241c2707e g_main_context_iterate.constprop.0 (libglib-2.0.so.0 + 0x5707e)
                                                   #2  0x00007f7241c273d3 g_main_loop_run (libglib-2.0.so.0 + 0x573d3)
                                                   #3  0x00007f7241e861c6 gdbus_shared_thread_func (libgio-2.0.so.0 + 0x11e1c6)
                                                   #4  0x00007f7241c513cd g_thread_proxy (libglib-2.0.so.0 + 0x813cd)
                                                   #5  0x00007f7241a5aeb2 start_thread (libc.so.6 + 0x89eb2)
                                                   #6  0x00007f7241add31c __clone3 (libc.so.6 + 0x10c31c)
                                                   
                                                   Stack trace of thread 411722:
                                                   #0  0x00007f7241ad5cb9 syscall (libc.so.6 + 0x104cb9)
                                                   #1  0x00007f7241c7ae1f g_cond_wait (libglib-2.0.so.0 + 0xaae1f)
                                                   #2  0x00007f7241deb92b g_io_scheduler_job_send_to_mainloop (libgio-2.0.so.0 + 0x8392b)
                                                   #3  0x00007f7242acadd8 exo_job_emit (libexo-2.so.0 + 0x15dd8)
                                                   #4  0x0000000000454c75 thunar_job_files_ready (.thunar-wrapped + 0x54c75)
                                                   #5  0x0000000000451da2 _thunar_io_jobs_ls (.thunar-wrapped + 0x51da2)
                                                   #6  0x000000000047fd93 thunar_simple_job_execute (.thunar-wrapped + 0x7fd93)
                                                   #7  0x00007f7242acaa4f exo_job_scheduler_job_func (libexo-2.so.0 + 0x15a4f)
                                                   #8  0x00007f7241deb566 io_job_thread (libgio-2.0.so.0 + 0x83566)
                                                   #9  0x00007f7241e1d6ae g_task_thread_pool_thread (libgio-2.0.so.0 + 0xb56ae)
                                                   #10 0x00007f7241c51c94 g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x81c94)
                                                   #11 0x00007f7241c513cd g_thread_proxy (libglib-2.0.so.0 + 0x813cd)
                                                   #12 0x00007f7241a5aeb2 start_thread (libc.so.6 + 0x89eb2)
                                                   #13 0x00007f7241add31c __clone3 (libc.so.6 + 0x10c31c)
                                                   ELF object binary architecture: AMD x86-64
abr 24 21:27:42 acer-nix systemd[1]: systemd-coredump@5-411723-0.service: Deactivated successfully.

```
Current commit of my configuration: https://github.com/lucasew/nixcfg/tree/8d7462e0539e122dba52eb7e2b3117bbb3de5898
- Reproduced on `acer-nix`, my only node running NixOS with some gui

### Notify maintainers

@romildo @worldofpeace @siraben @andresilva

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
lucasew@acer-nix /tmp 0$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.3, NixOS, 22.05 (Quokka), 22.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0`
 - nixpkgs: `/nix/store/j4n45y0r4ybms9vz64wisbffq7hbf78q-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/170167
