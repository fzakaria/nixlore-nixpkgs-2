From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dunst service crashes on launch
Date: Mon, 10 Jan 2022 19:31:59 +0000
Message-ID: <154318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154318
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
On starting the dunst systemd service, it immediately fails with the error message `Couldn't initialize X11 output. Aborting...` and then a core dump.

dunst.service status
```console
$ systemctl --no-pager -l --user status dunst
× dunst.service - Dunst notification daemon
     Loaded: loaded (/run/current-system/sw/share/systemd/user/dunst.service; linked-runtime; vendor preset: enabled)
     Active: failed (Result: core-dump) since Tue 2022-01-11 08:14:36 NZDT; 1min 53s ago
       Docs: man:dunst(1)
    Process: 45571 ExecStart=/nix/store/4bc97apr6zi4gwpx5p4ijsvgcmpzxg4c-dunst-1.7.1/bin/dunst (code=dumped, signal=TRAP)
   Main PID: 45571 (code=dumped, signal=TRAP)
        CPU: 23ms

Jan 11 08:14:35 aidaltower dunst[45571]: WARNING: Setting geometry in section global doesn't exist
Jan 11 08:14:35 aidaltower dunst[45571]: WARNING: Setting startup_notification in section global doesn't exist
Jan 11 08:14:35 aidaltower dunst[45571]: WARNING: Setting icon_folders in section global doesn't exist
Jan 11 08:14:35 aidaltower dunst[45571]: WARNING: Section frame is deprecated. Ignoring
Jan 11 08:14:35 aidaltower dunst[45571]: WARNING: Cannot open X11 display.
Jan 11 08:14:35 aidaltower dunst[45571]: ERROR: [src/output.c:get_x11_output:0065] Couldn't initialize X11 output. Aborting...
Jan 11 08:14:36 aidaltower systemd-coredump[45576]: [🡕] Process 45571 (.dunst-wrapped) of user 1000 dumped core.

                                                    Found module linux-vdso.so.1 with build-id: 2b4ba0b7f4cf913692fe7e5c7f6d3866adcc1040
                                                    Found module libblkid.so.1 without build-id.
                                                    Found module libGLX.so.0 without build-id.
                                                    Found module libXdmcp.so.6 without build-id.
                                                    Found module libXau.so.6 without build-id.
                                                    Found module libGLdispatch.so.0 without build-id.
                                                    Found module libdatrie.so.1 without build-id.
                                                    Found module libexpat.so.1 without build-id.
                                                    Found module libbz2.so.1 without build-id.
                                                    Found module libpcre.so.1 without build-id.
                                                    Found module libffi.so.8 without build-id.
                                                    Found module libresolv.so.2 with build-id: 0e23b0a1c1fe1e8cf11880412f77a321b70e006b
                                                    Found module libselinux.so.1 without build-id.
                                                    Found module libmount.so.1 without build-id.
                                                    Found module libjpeg.so.62 without build-id.
                                                    Found module libgmodule-2.0.so.0 with build-id: 06bd786c04a78bc42b28b60cc94a7301556069a8
                                                    Found module libGL.so.1 without build-id.
                                                    Found module libz.so.1 without build-id.
                                                    Found module libXrender.so.1 without build-id.
                                                    Found module libxcb-render.so.0 without build-id.
                                                    Found module libxcb.so.1 without build-id.
                                                    Found module libxcb-shm.so.0 without build-id.
                                                    Found module libpng16.so.16 without build-id.
                                                    Found module libdl.so.2 with build-id: 9c82ad617df51186cb9b62104f36271fd93aaf65
                                                    Found module libEGL.so.1 without build-id.
                                                    Found module libpixman-1.so.0 with build-id: 82311b4246c1bca22b46196a87704d0d35854ea7
                                                    Found module libgraphite2.so.3 without build-id.
                                                    Found module libfreetype.so.6 without build-id.
                                                    Found module libthai.so.0 without build-id.
                                                    Found module libfribidi.so.0 without build-id.
                                                    Found module libfontconfig.so.1 without build-id.
                                                    Found module libpangoft2-1.0.so.0 without build-id.
                                                    Found module libpthread.so.0 with build-id: d53378a7f426859cd398de114e7287c509cc9b79
                                                    Found module ld-linux-x86-64.so.2 with build-id: 3e392dad0263bb7d0095d4b7f6da50a61603d4dc
                                                    Found module libc.so.6 with build-id: defc4318c4b6b4e904ec8a486cfae4037b141de5
                                                    Found module libwayland-cursor.so.0 with build-id: acf49f12310754e6f9139ca5e7a416abd8e5fdc9
                                                    Found module libwayland-client.so.0 with build-id: a4b8016c5271e97a5dd77295aa9d35ba7198b154
                                                    Found module libglib-2.0.so.0 with build-id: 8b6a4aa4906ad3e9daedcc9c1e8f7d9ccaf161ca
                                                    Found module libgobject-2.0.so.0 with build-id: 662ed0a922affc800a0b867bc2ecb076cd38c25b
                                                    Found module libgio-2.0.so.0 with build-id: 8ae9de1fa00c6b07c0f24d7ffef488f1cc2a7648
                                                    Found module libgdk_pixbuf-2.0.so.0 with build-id: 4ec440da9b5ace2f85b9415f97273b12b9654c1b
                                                    Found module libnotify.so.4 without build-id.
                                                    Found module libXss.so.1 without build-id.
                                                    Found module libXrandr.so.2 without build-id.
                                                    Found module libXext.so.6 without build-id.
                                                    Found module libXinerama.so.1 without build-id.
                                                    Found module libX11.so.6 without build-id.
                                                    Found module libcairo.so.2 with build-id: d585bdd99a348fe672b56648f3746514924508e8
                                                    Found module libharfbuzz.so.0 without build-id.
                                                    Found module libpango-1.0.so.0 without build-id.
                                                    Found module libpangocairo-1.0.so.0 without build-id.
                                                    Found module librt.so.1 with build-id: a0e6ffc1ba9d80c58ea037dd67a95e8ed24d5f4d
                                                    Found module libm.so.6 with build-id: de77b811757d85a11a7ca8372450de5e1b24c7d7
                                                    Found module .dunst-wrapped without build-id.
                                                    Stack trace of thread 45571:
                                                    #0  0x00007f10422f7087 g_logv (libglib-2.0.so.0 + 0x5e087)
                                                    #1  0x00007f10422f730f g_log (libglib-2.0.so.0 + 0x5e30f)
                                                    #2  0x0000000000410677 get_x11_output (.dunst-wrapped + 0x10677)
                                                    #3  0x000000000040a0ea draw_setup (.dunst-wrapped + 0xa0ea)
                                                    #4  0x000000000040b8b0 dunst_main (.dunst-wrapped + 0xb8b0)
                                                    #5  0x00007f10420df780 __libc_start_main (libc.so.6 + 0x27780)
                                                    #6  0x000000000040850a _start (.dunst-wrapped + 0x850a)

                                                    Stack trace of thread 45573:
                                                    #0  0x00007f10421ad1e9 syscall (libc.so.6 + 0xf51e9)
                                                    #1  0x00007f10422f01c8 g_main_loop_quit (libglib-2.0.so.0 + 0x571c8)
                                                    #2  0x00007f10424e1333 g_task_return_now (libgio-2.0.so.0 + 0xb3333)
                                                    #3  0x00007f10424e1369 complete_in_idle_cb (libgio-2.0.so.0 + 0xb3369)
                                                    #4  0x00007f10422ef9af g_main_context_dispatch (libglib-2.0.so.0 + 0x569af)
                                                    #5  0x00007f10422efd58 g_main_context_iterate.constprop.0 (libglib-2.0.so.0 + 0x56d58)
                                                    #6  0x00007f10422f004b g_main_loop_run (libglib-2.0.so.0 + 0x5704b)
                                                    #7  0x00007f104253ad7d g_dbus_connection_send_message_with_reply_sync (libgio-2.0.so.0 + 0x10cd7d)
                                                    #8  0x00007f104253b19c g_dbus_connection_call_sync_internal (libgio-2.0.so.0 + 0x10d19c)
                                                    #9  0x00007f104253d153 g_dbus_connection_call_sync (libgio-2.0.so.0 + 0x10f153)
                                                    #10 0x00007f104253d423 initable_init (libgio-2.0.so.0 + 0x10f423)
                                                    #11 0x00007f104248024e async_init_thread (libgio-2.0.so.0 + 0x5224e)
                                                    #12 0x00007f10424e1e8e g_task_thread_pool_thread (libgio-2.0.so.0 + 0xb3e8e)
                                                    #13 0x00007f104231a644 g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x81644)
                                                    #14 0x00007f1042319d7d g_thread_proxy (libglib-2.0.so.0 + 0x80d7d)
                                                    #15 0x00007f104209ed40 start_thread (libpthread.so.0 + 0x8d40)
                                                    #16 0x00007f10421b243f __clone (libc.so.6 + 0xfa43f)

                                                    Stack trace of thread 45574:
                                                    #0  0x00007f10422c059c g_pointer_bit_lock (libglib-2.0.so.0 + 0x2759c)
                                                    #1  0x00007f10422cf810 g_datalist_id_dup_data (libglib-2.0.so.0 + 0x36810)
                                                    #2  0x00007f10423eb666 g_object_unref (libgobject-2.0.so.0 + 0x1a666)
                                                    #3  0x00007f10422ebe03 g_source_callback_unref (libglib-2.0.so.0 + 0x52e03)
                                                    #4  0x00007f10422ec359 g_source_destroy_internal (libglib-2.0.so.0 + 0x53359)
                                                    #5  0x00007f10422efa38 g_main_context_dispatch (libglib-2.0.so.0 + 0x56a38)
                                                    #6  0x00007f10422efd58 g_main_context_iterate.constprop.0 (libglib-2.0.so.0 + 0x56d58)
                                                    #7  0x00007f10422f004b g_main_loop_run (libglib-2.0.so.0 + 0x5704b)
                                                    #8  0x00007f10425498f6 gdbus_shared_thread_func (libgio-2.0.so.0 + 0x11b8f6)
                                                    #9  0x00007f1042319d7d g_thread_proxy (libglib-2.0.so.0 + 0x80d7d)
                                                    #10 0x00007f104209ed40 start_thread (libpthread.so.0 + 0x8d40)
                                                    #11 0x00007f10421b243f __clone (libc.so.6 + 0xfa43f)

                                                    Stack trace of thread 45572:
                                                    #0  0x00007f10421a83a9 __poll (libc.so.6 + 0xf03a9)
                                                    #1  0x00007f10422efcee g_main_context_iterate.constprop.0 (libglib-2.0.so.0 + 0x56cee)
                                                    #2  0x00007f10422efe0f g_main_context_iteration (libglib-2.0.so.0 + 0x56e0f)
                                                    #3  0x00007f10422efe61 glib_worker_main (libglib-2.0.so.0 + 0x56e61)
                                                    #4  0x00007f1042319d7d g_thread_proxy (libglib-2.0.so.0 + 0x80d7d)
                                                    #5  0x00007f104209ed40 start_thread (libpthread.so.0 + 0x8d40)
                                                    #6  0x00007f10421b243f __clone (libc.so.6 + 0xfa43f)
Jan 11 08:14:36 aidaltower systemd[5375]: dunst.service: Main process exited, code=dumped, status=5/TRAP
Jan 11 08:14:36 aidaltower systemd[5375]: dunst.service: Failed with result 'core-dump'.
Jan 11 08:14:36 aidaltower systemd[5375]: Failed to start Dunst notification daemon.
```
### Steps To Reproduce
1. Install the `dunst` package.
2. Log in to an X session via `sx`.
3. Check the status of the dunst service by running `systemctl --user status dunst`

### Expected behavior
For dunst to start normally.

### Additional context
services.xserver system configuration
```nix
  services.xserver = {
    enable = true;
    displayManager.sx.enable = true;
    windowManager.i3 = {
      enable = true;
      extraPackages = with pkgs; [
        rofi
        i3status
        xscreensaver
        dunst
        xbindkeys
        playerctl
        qt5ct
        gnome.gnome-themes-extra
        adwaita-qt
        clipit
        flameshot
        lxqt.screengrab
        polkit_gnome
        xorg.xhost
      ];
    };
  };
```
nvidia driver configuration in a separate file:
```nix
  services.xserver.videoDrivers = [ "nvidia" ];
  hardware.nvidia.modesetting.enable = true;
    services.xserver.screenSection = ''
    Option         "metamodes" "DP-4: 2560x1440_75 +0+0 {ForceCompositionPipeline=On, ForceFullCompositionPipeline=On}, DP-0: 2560x1440_75 +2560+0 {ForceCompositionPipeline=On, ForceFullCompositionPipeline=On}"
  '';
```
### Notify maintainers
@domenkozar

### Metadata
```console
$ nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.93 MiB download, 4.56 MiB unpacked):
  /nix/store/1sa0afk52ww5by5ibrv3v54l90wzk480-stdenv-linux
  /nix/store/42qfmfis9cc5x531c2whnxc8q2vqk07n-bash-interactive-5.1-p12-info
  /nix/store/6kkjvyjrx6zbyivpqnmbazb1ms9imrjn-bash-interactive-5.1-p12-doc
  /nix/store/9wjacdm5cy68ixhj6fd567hk5lldca30-patchelf-0.14.3
  /nix/store/hjg2fnn41awrq6xzaq3cjfar6jwfcbw6-patch-2.7.6
  /nix/store/jaa5l5g36aj1wwlmk9lqhslclmdqms3x-bash-interactive-5.1-p12-dev
  /nix/store/lkjks71ippgzfxxji92nc0h0xcb4jqaj-ed-1.17
  /nix/store/nlmr383l7l3lbhmy6gm5rc7z1ldy2l3n-nix-info
  /nix/store/vhsx8rivchbvc6xnymyc45vvk7c7dz25-gnumake-4.3
copying path '/nix/store/6kkjvyjrx6zbyivpqnmbazb1ms9imrjn-bash-interactive-5.1-p12-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/42qfmfis9cc5x531c2whnxc8q2vqk07n-bash-interactive-5.1-p12-info' from 'https://cache.nixos.org'...
copying path '/nix/store/jaa5l5g36aj1wwlmk9lqhslclmdqms3x-bash-interactive-5.1-p12-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/nlmr383l7l3lbhmy6gm5rc7z1ldy2l3n-nix-info' from 'https://cache.nixos.org'...
copying path '/nix/store/lkjks71ippgzfxxji92nc0h0xcb4jqaj-ed-1.17' from 'https://cache.nixos.org'...
copying path '/nix/store/vhsx8rivchbvc6xnymyc45vvk7c7dz25-gnumake-4.3' from 'https://cache.nixos.org'...
copying path '/nix/store/9wjacdm5cy68ixhj6fd567hk5lldca30-patchelf-0.14.3' from 'https://cache.nixos.org'...
copying path '/nix/store/hjg2fnn41awrq6xzaq3cjfar6jwfcbw6-patch-2.7.6' from 'https://cache.nixos.org'...
copying path '/nix/store/1sa0afk52ww5by5ibrv3v54l90wzk480-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.90, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(aidan): `"nixpkgs-22.05pre344883.27d2fe1e69d"`
 - channels(root): `"nixos-21.11.335119.79c7b6a353e, home-manager-21.11"`
 - nixpkgs: `/home/aidan/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/154318
