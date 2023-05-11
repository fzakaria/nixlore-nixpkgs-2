From: "davidhaley" <davidhaley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Thunar segfault after a background process finishes
Date: Thu, 11 May 2023 04:47:06 +0000
Message-ID: <170167.c1543325907@nixpkgs.nixlore.dev>
In-Reply-To: <170167@nixpkgs.nixlore.dev>
References: <170167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170167#issuecomment-1543325907
X-GitHub-Login: davidhaley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just ran into this as well, after copying files from my usb.

```
May 10 22:42:50 nixos kernel: traps: .thunar-wrapped[5018] general protection fault ip:7f992da05463 sp:7fffd2a59d10 error:0 in libgtk-3.so.0.2404.31[7f992d693000+376000]
May 10 22:42:50 nixos systemd-coredump[13590]: [🡕] Process 5018 (.thunar-wrapped) of user 1001 dumped core.
                                               
                                               Module linux-vdso.so.1 with build-id 234da8e1ada1184379c9185b5baa1b8bf9c5be84
                                               Module thunar-wallpaper-plugin.so without build-id.
                                               Module librsvg-2.so.2 without build-id.
                                               Module libpixbufloader-svg.so without build-id.
                                               Module libgioremote-volume-monitor.so without build-id.
                                               Module libxfce4kbd-private-3.so.0 without build-id.
                                               Module thunar-uca.so without build-id.
                                               Module libgvfscommon.so without build-id.
                                               Module libgvfsdbus.so without build-id.
                                               Module libxfconfgsettingsbackend.so without build-id.
                                               Module libcap.so.2 without build-id.
                                               Module libgcc_s.so.1 without build-id.
                                               Module libstdc++.so.6 without build-id.
                                               Module libicudata.so.72 without build-id.
                                               Module libsystemd.so.0 without build-id.
                                               Module libpcre.so.1 without build-id.
                                               Module libblkid.so.1 with build-id 6535e15a0a1805d6cf7da76474ab892a8b399329
                                               Module libdatrie.so.1 without build-id.
                                               Module libGLX.so.0 without build-id.
                                               Module libXdmcp.so.6 without build-id.
                                               Module libXau.so.6 without build-id.
                                               Module libGLdispatch.so.0 without build-id.
                                               Module libsqlite3.so.0 with build-id 310c50b1cfcbf9eaeafece5942fd6aaaaf66727f
                                               Module libxml2.so.2 without build-id.
                                               Module libjson-glib-1.0.so.0 without build-id.
                                               Module libicui18n.so.72 without build-id.
                                               Module libicuuc.so.72 without build-id.
                                               Module libdbus-1.so.3 without build-id.
                                               Module libatspi.so.0 without build-id.
                                               Module libexpat.so.1 without build-id.
                                               Module libbz2.so.1 without build-id.
                                               Module libX11-xcb.so.1 without build-id.
                                               Module libxcb-util.so.1 without build-id.
                                               Module libgraphite2.so.3 without build-id.
                                               Module ld-linux-x86-64.so.2 with build-id 90658ddda2ddd428df3b42a6ab398b276a243a87
                                               Module libpcre2-8.so.0 without build-id.
                                               Module libffi.so.8 without build-id.
                                               Module libselinux.so.1 without build-id.
                                               Module libmount.so.1 with build-id 66f396fa386a825dc1d134d207bf38cd4ec85d22
                                               Module libthai.so.0 without build-id.
                                               Module libgthread-2.0.so.0 with build-id 43864a931dcbd220d3aab96150193775359c3edc
                                               Module libjpeg.so.62 without build-id.
                                               Module libpthread.so.0 with build-id ad937d638cafa308037634321f79d43c99a6ebd1
                                               Module librt.so.1 with build-id d852394e0c129a445cae0fbcb4dd6f2afe6c87f9
                                               Module libGL.so.1 without build-id.
                                               Module libXrender.so.1 without build-id.
                                               Module libxcb-render.so.0 without build-id.
                                               Module libxcb.so.1 without build-id.
                                               Module libxcb-shm.so.0 without build-id.
                                               Module libpng16.so.16 without build-id.
                                               Module libdl.so.2 with build-id 993d118af2698f09a0cf66b403d6e60d570f0583
                                               Module libEGL.so.1 without build-id.
                                               Module libfreetype.so.6 without build-id.
                                               Module libpixman-1.so.0 with build-id 678ab9ec724f9d1910a6324b190d92cc72c9aace
                                               Module libXinerama.so.1 without build-id.
                                               Module libXrandr.so.2 without build-id.
                                               Module libXcomposite.so.1 without build-id.
                                               Module libXdamage.so.1 without build-id.
                                               Module libXcursor.so.1 without build-id.
                                               Module libXext.so.6 without build-id.
                                               Module libwayland-egl.so.1 with build-id 699e73c3f026c1ac84b448af6088dabd2fa686d5
                                               Module libwayland-client.so.0 with build-id 17fc54c720e29297e52f47daa82030121c07bc73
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
                                               Module libuuid.so.1 with build-id 586c497b29011c91ebd7f433df68c3fdd86ec6a0
                                               Module libudev.so.1 without build-id.
                                               Module libm.so.6 with build-id 2f785dd8a5a6636407e14449cd567202bb66dfa6
                                               Module libX11.so.6 without build-id.
                                               Module libcairo-gobject.so.2 with build-id 3ea78a7d828c4e38a9ce27f9044069df6098e1aa
                                               Module libharfbuzz.so.0 without build-id.
                                               Module libpangocairo-1.0.so.0 without build-id.
                                               Module libz.so.1 without build-id.
                                               Module libgmodule-2.0.so.0 with build-id 15abc49a7c8bfe43c5970588f65ead54dd461e8c
                                               Module libc.so.6 with build-id 8298243318749998bff87a7ce7c5d29205e65d03
                                               Module libglib-2.0.so.0 with build-id 8e1095640ba6de302dd56801007bcb94483909ef
                                               Module libgobject-2.0.so.0 with build-id da943b759e900b02aca5270753f48b412a7f81f5
                                               Module libgio-2.0.so.0 with build-id e54cfd2b5b18ed83ace69022c75819a9e01c52dc
                                               Module libpango-1.0.so.0 without build-id.
                                               Module libxfconf-0.so.3 without build-id.
                                               Module libxfce4util.so.7 without build-id.
                                               Module libgdk_pixbuf-2.0.so.0 with build-id eb9dafaf1baa4148d97a9e98fc3e91f742afb54b
                                               Module libcairo.so.2 with build-id 230529c07722881a3c3c234bcf9ad7bad7a0a92d
                                               Module libatk-1.0.so.0 without build-id.
                                               Module libgdk-3.so.0 with build-id c22cc39d5c9fbe3649b79f15dba7c68491af5118
                                               Module libgtk-3.so.0 with build-id 88c9f7140a8984842f47a77bb20f4c53350f663f
                                               Module libxfce4ui-2.so.0 without build-id.
                                               Module libICE.so.6 without build-id.
                                               Module libSM.so.6 without build-id.
                                               Module libnotify.so.4 without build-id.
                                               Module libgudev-1.0.so.0 without build-id.
                                               Module libexo-2.so.0 without build-id.
                                               Module libthunarx-3.so.0 without build-id.
                                               Module .thunar-wrapped without build-id.
                                               Stack trace of thread 5018:
                                               #0  0x00007f992da05463 gtk_tray_icon_manager_filter (libgtk-3.so.0 + 0x405463)
                                               #1  0x00007f992d58a20f gdk_event_apply_filters (libgdk-3.so.0 + 0x9620f)
                                               #2  0x00007f992d58a60a _gdk_x11_display_queue_events (libgdk-3.so.0 + 0x9660a)
                                               #3  0x00007f992d52e730 gdk_display_get_event (libgdk-3.so.0 + 0x3a730)
                                               #4  0x00007f992d58a2a2 gdk_event_source_dispatch (libgdk-3.so.0 + 0x962a2)
                                               #5  0x00007f992cff09db g_main_context_dispatch (libglib-2.0.so.0 + 0x589db)
                                               #6  0x00007f992cff0c88 g_main_context_iterate.constprop.0 (libglib-2.0.so.0 + 0x58c88)
                                               #7  0x00007f992cff0d3f g_main_context_iteration (libglib-2.0.so.0 + 0x58d3f)
                                               #8  0x00007f992d21c19d g_application_run (libgio-2.0.so.0 + 0xe519d)
                                               #9  0x0000000000423942 main (.thunar-wrapped + 0x23942)
                                               #10 0x00007f992cc2924e __libc_start_call_main (libc.so.6 + 0x2924e)
                                               #11 0x00007f992cc29309 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x29309)
                                               #12 0x00000000004239d5 _start (.thunar-wrapped + 0x239d5)
                                               
                                               Stack trace of thread 13588:
                                               #0  0x00007f992ccfe707 __write (libc.so.6 + 0xfe707)
                                               #1  0x00007f992d040a0a g_wakeup_signal (libglib-2.0.so.0 + 0xa8a0a)
                                               #2  0x00007f992cfeed36 g_source_attach_unlocked (libglib-2.0.so.0 + 0x56d36)
                                               #3  0x00007f992cfeedca g_source_attach (libglib-2.0.so.0 + 0x56dca)
                                               #4  0x00007f992d1ee987 g_task_return (libgio-2.0.so.0 + 0xb7987)
                                               #5  0x00007f992d1eeb1c g_task_thread_pool_thread (libgio-2.0.so.0 + 0xb7b1c)
                                               #6  0x00007f992d01c1b4 g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x841b4)
                                               #7  0x00007f992d01b8cd g_thread_proxy (libglib-2.0.so.0 + 0x838cd)
                                               #8  0x00007f992cc88e86 start_thread (libc.so.6 + 0x88e86)
                                               #9  0x00007f992cd0fd70 __clone3 (libc.so.6 + 0x10fd70)
                                               
                                               Stack trace of thread 5020:
                                               #0  0x00007f992cd02709 __poll (libc.so.6 + 0x102709)
                                               #1  0x00007f992cff0c26 g_main_context_iterate.constprop.0 (libglib-2.0.so.0 + 0x58c26)
                                               #2  0x00007f992cff0f73 g_main_loop_run (libglib-2.0.so.0 + 0x58f73)
                                               #3  0x00007f992d257436 gdbus_shared_thread_func (libgio-2.0.so.0 + 0x120436)
                                               #4  0x00007f992d01b8cd g_thread_proxy (libglib-2.0.so.0 + 0x838cd)
                                               #5  0x00007f992cc88e86 start_thread (libc.so.6 + 0x88e86)
                                               #6  0x00007f992cd0fd70 __clone3 (libc.so.6 + 0x10fd70)
                                               
                                               Stack trace of thread 5019:
                                               #0  0x00007f992cd02709 __poll (libc.so.6 + 0x102709)
                                               #1  0x00007f992cff0c26 g_main_context_iterate.constprop.0 (libglib-2.0.so.0 + 0x58c26)
                                               #2  0x00007f992cff0d3f g_main_context_iteration (libglib-2.0.so.0 + 0x58d3f)
                                               #3  0x00007f992cff0d91 glib_worker_main (libglib-2.0.so.0 + 0x58d91)
                                               #4  0x00007f992d01b8cd g_thread_proxy (libglib-2.0.so.0 + 0x838cd)
                                               #5  0x00007f992cc88e86 start_thread (libc.so.6 + 0x88e86)
                                               #6  0x00007f992cd0fd70 __clone3 (libc.so.6 + 0x10fd70)
                                               
                                               Stack trace of thread 12924:
                                               #0  0x00007f992cd07d7d syscall (libc.so.6 + 0x107d7d)
                                               #1  0x00007f992d0460c2 g_cond_wait_until (libglib-2.0.so.0 + 0xae0c2)
                                               #2  0x00007f992cfbea91 g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x26a91)
                                               #3  0x00007f992d01c30a g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x8430a)
                                               #4  0x00007f992d01b8cd g_thread_proxy (libglib-2.0.so.0 + 0x838cd)
                                               #5  0x00007f992cc88e86 start_thread (libc.so.6 + 0x88e86)
                                               #6  0x00007f992cd0fd70 __clone3 (libc.so.6 + 0x10fd70)
                                               ELF object binary architecture: AMD x86-64
```

```
"nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.27, NixOS, 22.11 (Raccoon), 22.11.4091.a08e061a4ee`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"home-manager, nixos-22.11"`
 - channels(dh): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 ```
 `thunar 4.16.11 (Xfce 4.16)`
 `i3 version 4.21.1 (2022-10-28)`
