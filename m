From: "notfed" <notfed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wireplumber service fails to start (nixos-22.05)
Date: Fri, 17 Jun 2022 01:23:03 +0000
Message-ID: <176484.c1158372930@nixpkgs.nixlore.dev>
In-Reply-To: <176484@nixpkgs.nixlore.dev>
References: <176484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176484#issuecomment-1158372930
X-GitHub-Login: notfed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@K900 Thanks for this patch. I was finally able to test it. 

Unfortunately, I still have the issue.

Your patch removed the "`failed to create directory /var/empty/.local/state/wireplumber: Operation not permitted`" error, but the wireplumber service still fails to start.

Here's some evidence that your patch is applied:

```
$ cat /etc/passwd | grep pipewire
pipewire:x:323:323:Pipewire system service user:/var/lib/pipewire:/run/current-system/sw/bin/nologin
$ sudo find /var/lib/pipewire/
/var/lib/pipewire/
/var/lib/pipewire/.local
/var/lib/pipewire/.local/state
/var/lib/pipewire/.local/state/wireplumber
/var/lib/pipewire/.cache
```

Here's the failure output/logs:

```
$ sudo systemctl status wireplumber
× wireplumber.service - Multimedia Service Session Manager
     Loaded: loaded (/etc/systemd/system/wireplumber.service; enabled; vendor preset: enabled)
    Drop-In: /nix/store/5dp75zwihi2dknnxd1csyq243yyixxd7-system-units/wireplumber.service.d
             └─overrides.conf
     Active: failed (Result: core-dump) since Thu 2022-06-16 18:07:19 PDT; 6min ago
    Process: 3934 ExecStart=/nix/store/krpg7g2jp38py3g8ihyi1cpgps0c2mz8-wireplumber-0.4.10/bin/wireplumber (code=dumped, signal=SEGV)
   Main PID: 3934 (code=dumped, signal=SEGV)
         IP: 0B in, 0B out
        CPU: 25ms

$ sudo journalctl -u wireplumber
Jun 16 18:07:16 nixos systemd[1]: Started Multimedia Service Session Manager.
Jun 16 18:07:16 nixos wireplumber[3860]: Error acquiring session bus address: Cannot autolaunch D-Bus without X11 $DISPLAY
Jun 16 18:07:17 nixos systemd[1]: wireplumber.service: Main process exited, code=dumped, status=11/SEGV
Jun 16 18:07:17 nixos systemd[1]: wireplumber.service: Failed with result 'core-dump'.
Jun 16 18:07:18 nixos wireplumber[3888]: Error acquiring session bus address: Cannot autolaunch D-Bus without X11 $DISPLAY
Jun 16 18:07:17 nixos systemd[1]: wireplumber.service: Scheduled restart job, restart counter is at 1.
Jun 16 18:07:17 nixos systemd[1]: Stopped Multimedia Service Session Manager.
Jun 16 18:07:17 nixos systemd[1]: Started Multimedia Service Session Manager.
Jun 16 18:07:18 nixos systemd[1]: wireplumber.service: Main process exited, code=dumped, status=11/SEGV
Jun 16 18:07:18 nixos systemd[1]: wireplumber.service: Failed with result 'core-dump'.
Jun 16 18:07:18 nixos systemd[1]: wireplumber.service: Scheduled restart job, restart counter is at 2.
Jun 16 18:07:18 nixos systemd[1]: Stopped Multimedia Service Session Manager.
Jun 16 18:07:18 nixos systemd[1]: Started Multimedia Service Session Manager.
Jun 16 18:07:18 nixos wireplumber[3912]: Error acquiring session bus address: Cannot autolaunch D-Bus without X11 $DISPLAY
Jun 16 18:07:18 nixos systemd[1]: wireplumber.service: Main process exited, code=dumped, status=11/SEGV
Jun 16 18:07:18 nixos systemd[1]: wireplumber.service: Failed with result 'core-dump'.
Jun 16 18:07:18 nixos systemd[1]: wireplumber.service: Scheduled restart job, restart counter is at 3.
Jun 16 18:07:18 nixos systemd[1]: Stopped Multimedia Service Session Manager.
Jun 16 18:07:18 nixos systemd[1]: Started Multimedia Service Session Manager.
Jun 16 18:07:18 nixos wireplumber[3922]: Error acquiring session bus address: Cannot autolaunch D-Bus without X11 $DISPLAY
Jun 16 18:07:18 nixos systemd[1]: wireplumber.service: Main process exited, code=dumped, status=11/SEGV
Jun 16 18:07:18 nixos systemd[1]: wireplumber.service: Failed with result 'core-dump'.
Jun 16 18:07:18 nixos systemd[1]: wireplumber.service: Scheduled restart job, restart counter is at 4.
Jun 16 18:07:18 nixos systemd[1]: Stopped Multimedia Service Session Manager.
Jun 16 18:07:18 nixos systemd[1]: Started Multimedia Service Session Manager.
Jun 16 18:07:18 nixos wireplumber[3934]: Error acquiring session bus address: Cannot autolaunch D-Bus without X11 $DISPLAY
Jun 16 18:07:19 nixos systemd[1]: wireplumber.service: Main process exited, code=dumped, status=11/SEGV
Jun 16 18:07:19 nixos systemd[1]: wireplumber.service: Failed with result 'core-dump'.
Jun 16 18:07:19 nixos systemd[1]: wireplumber.service: Scheduled restart job, restart counter is at 5.
Jun 16 18:07:19 nixos systemd[1]: Stopped Multimedia Service Session Manager.
Jun 16 18:07:19 nixos systemd[1]: wireplumber.service: Start request repeated too quickly.
Jun 16 18:07:19 nixos systemd[1]: wireplumber.service: Failed with result 'core-dump'.
```

According to [this loosely correlated thread](https://gitlab.freedesktop.org/pipewire/pipewire/-/issues/2249) the "`Cannot autolaunch D-Bus without X11`" shouldn't be a problem because wireplumber shouldn't require X11.

Looking more broadly at `journalctl` logs, there's this:

```
$ sudo journalctl -e
Jun 16 18:19:28 nixos systemd[1]: Started Multimedia Service Session Manager.
Jun 16 18:19:28 nixos sudo[6293]: pam_unix(sudo:session): session closed for user root
Jun 16 18:19:28 nixos wireplumber[6296]: Error acquiring session bus address: Cannot autolaunch D-Bus without X11 $DISPLAY
Jun 16 18:19:28 nixos kernel: traps: wireplumber[6296] general protection fault ip:7fababe22ac5 sp:7ffe0679a5c0 error:0 in libgobject-2.0.so.0.7200.1[7fababdf9000+32000]
Jun 16 18:19:28 nixos systemd[1]: Started Process Core Dump (PID 6306/UID 0).
Jun 16 18:19:28 nixos systemd-coredump[6313]: [🡕] Process 6296 (wireplumber) of user 323 dumped core.

                                              Module linux-vdso.so.1 with build-id 40ab0e690b51e5d71d68a0782de74e64694af5b2
                                              Module libwireplumber-module-logind.so without build-id.
                                              Module libwireplumber-module-si-audio-endpoint.so without build-id.
                                              Module libwireplumber-module-si-node.so without build-id.
                                              Module libwireplumber-module-mixer-api.so without build-id.
                                              Module libwireplumber-module-si-audio-adapter.so without build-id.
                                              Module libwireplumber-module-default-nodes-api.so without build-id.
                                              Module libwireplumber-module-si-standard-link.so without build-id.
                                              Module libwireplumber-module-file-monitor-api.so without build-id.
                                              Module libwireplumber-module-metadata.so without build-id.
                                              Module libwireplumber-module-reserve-device.so without build-id.
                                              Module libwireplumber-module-portal-permissionstore.so without build-id.
                                              Module libwireplumber-module-default-profile.so without build-id.
                                              Module libwireplumber-module-default-nodes.so without build-id.
                                              Module libncursesw.so.6 without build-id.
                                              Module libreadline.so.6 without build-id.
                                              Module libm.so.6 with build-id ab70ae196025b3056f0fc0ed85a43390cda0ea4a
                                              Module liblua.so.5.4 without build-id.
                                              Module libwireplumber-module-lua-scripting.so without build-id.
                                              Module libpipewire-module-session-manager.so without build-id.
                                              Module libpipewire-module-metadata.so without build-id.
                                              Module libpipewire-module-adapter.so without build-id.
                                              Module libpipewire-module-client-device.so without build-id.
                                              Module libpipewire-module-client-node.so without build-id.
                                              Module libpipewire-module-protocol-native.so without build-id.
                                              Module libpipewire-module-rt.so without build-id.
                                              Module libgpg-error.so.0 without build-id.
                                              Module libpthread.so.0 with build-id bff749b993405063a72406b65328ce34b1d20b2b
                                              Module libgcrypt.so.20 without build-id.
                                              Module libcap.so.2 without build-id.
                                              Module liblz4.so.1 without build-id.
                                              Module libzstd.so.1 without build-id.
                                              Module liblzma.so.5 without build-id.
                                              Module libsystemd.so.0 without build-id.
                                              Module libdbus-1.so.3 without build-id.
                                              Module libspa-dbus.so without build-id.
                                              Module libspa-support.so without build-id.
                                              Module libdl.so.2 with build-id a4bfa88c56b19d9a13f5191cfe661e9b9f32140a
                                              Module libblkid.so.1 with build-id cf73678494b22fed110740fbedf2a7f0f6c80587
                                              Module libselinux.so.1 without build-id.
                                              Module libselinux.so.1 without build-id.
                                              Module libmount.so.1 with build-id c512478563c1864d6b835ae7023d81dc2f9c6912
                                              Module libz.so.1 without build-id.
                                              Module ld-linux-x86-64.so.2 with build-id 2d4e3d041d24aa7a72377e8cc41e9336abd77ffb
                                              Module libpcre.so.1 without build-id.
                                              Module libffi.so.8 without build-id.
                                              Module libgio-2.0.so.0 with build-id 6544023370a455ba189fdf104ab3622407f949c3
                                              Module libgmodule-2.0.so.0 with build-id a78312de0825709eb9f8e260c81f0203f45d7cb5
                                              Module libc.so.6 with build-id c512f38583c48b03cc0011d4583d15cea2e94d03
                                              Module libpipewire-0.3.so.0 without build-id.
                                              Module libglib-2.0.so.0 with build-id 38c99a0e74889fd6e0b4677edb87634f8d198b36
                                              Module libgobject-2.0.so.0 with build-id aad6dfac42cb975a483059295763c1da5af4f29c
                                              Module libwireplumber-0.4.so.0 without build-id.
                                              Module wireplumber without build-id.
                                              Stack trace of thread 6296:
                                              #0  0x00007fababe22ac5 g_type_check_instance_cast (libgobject-2.0.so.0 + 0x38ac5)
                                              #1  0x0000000000402aac on_plugin_activated (wireplumber + 0x2aac)
                                              #2  0x00007fababe0061f g_closure_invoke (libgobject-2.0.so.0 + 0x1661f)
                                              #3  0x00007fababe8f8b7 wp_transition_return (libwireplumber-0.4.so.0 + 0x468b7)
                                              #4  0x00007fab9c7eaf5d wp_reserve_device_plugin_enable (libwireplumber-module-reserve-device.so + 0x8f5d)
                                              #5  0x00007fababe90285 wp_transition_advance (libwireplumber-0.4.so.0 + 0x47285)
                                              #6  0x00007fababe72a34 wp_object_advance_transitions (libwireplumber-0.4.so.0 + 0x29a34)
                                              #7  0x00007fababd06d04 g_main_context_dispatch (libglib-2.0.so.0 + 0x56d04)
                                              #8  0x00007fababd070a8 g_main_context_iterate.constprop.0 (libglib-2.0.so.0 + 0x570a8)
                                              #9  0x00007fababd07393 g_main_loop_run (libglib-2.0.so.0 + 0x57393)
                                              #10 0x000000000040268e main (wireplumber + 0x268e)
                                              #11 0x00007fabab9f6237 __libc_start_call_main (libc.so.6 + 0x29237)
                                              #12 0x00007fabab9f62f5 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x292f5)
                                              #13 0x00000000004027b1 _start (wireplumber + 0x27b1)

                                              Stack trace of thread 6304:
                                              #0  0x00007fababad52cf epoll_wait (libc.so.6 + 0x1082cf)
                                              #1  0x00007fab9df7b050 impl_pollfd_wait (libspa-support.so + 0x15050)
                                              #2  0x00007fab9df6eadc loop_iterate (libspa-support.so + 0x8adc)
                                              #3  0x00007fababc119ab do_loop (libpipewire-0.3.so.0 + 0x469ab)
                                              #4  0x00007fababa52ff2 start_thread (libc.so.6 + 0x85ff2)
                                              #5  0x00007fababad5bfc __clone3 (libc.so.6 + 0x108bfc)

                                              Stack trace of thread 6305:
                                              #0  0x00007fababac95d9 __poll (libc.so.6 + 0xfc5d9)
                                              #1  0x00007fababd0703e g_main_context_iterate.constprop.0 (libglib-2.0.so.0 + 0x5703e)
                                              #2  0x00007fababd0715f g_main_context_iteration (libglib-2.0.so.0 + 0x5715f)
                                              #3  0x00007fababd071b1 glib_worker_main (libglib-2.0.so.0 + 0x571b1)
                                              #4  0x00007fababd3164d g_thread_proxy (libglib-2.0.so.0 + 0x8164d)
                                              #5  0x00007fababa52ff2 start_thread (libc.so.6 + 0x85ff2)
                                              #6  0x00007fababad5bfc __clone3 (libc.so.6 + 0x108bfc)
                                              ELF object binary architecture: AMD x86-64
Jun 16 18:19:28 nixos systemd[1]: wireplumber.service: Main process exited, code=dumped, status=11/SEGV
Jun 16 18:19:28 nixos systemd[1]: wireplumber.service: Failed with result 'core-dump'.
Jun 16 18:19:28 nixos systemd[1]: systemd-coredump@16-6306-0.service: Deactivated successfully.
Jun 16 18:19:28 nixos systemd[1]: wireplumber.service: Scheduled restart job, restart counter is at 1.
Jun 16 18:19:28 nixos systemd[1]: Stopped Multimedia Service Session Manager.
```
