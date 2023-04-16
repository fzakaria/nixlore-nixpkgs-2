From: "schuelermine" <schuelermine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME shell 44 crashes if GNOME boxes from Nix shell installs Debian 11 x86_64 (netinst)
Date: Sun, 16 Apr 2023 14:40:09 +0000
Message-ID: <226355.c1510402464@nixpkgs.nixlore.dev>
In-Reply-To: <226355@nixpkgs.nixlore.dev>
References: <226355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226355#issuecomment-1510402464
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are actually multiple coredumps. First GNOME session dumps, then GNOME shell dumps, then the Qalculate! search provider dumps.

Backtrace from `coredumpctl debug` on the GNOME session dump:
```
#0  0x00007f29ec76716d in g_type_check_instance_is_fundamentally_a () from /nix/store/pdg7ljsallvykhjwdh8193i2s4p3a4k4-glib-2.76.1/lib/libgobject-2.0.so.0
No symbol table info available.
#1  0x00007f29ec748359 in g_object_unref () from /nix/store/pdg7ljsallvykhjwdh8193i2s4p3a4k4-glib-2.76.1/lib/libgobject-2.0.so.0
No symbol table info available.
#2  0x00007f29ec63f159 in g_source_callback_unref () from /nix/store/pdg7ljsallvykhjwdh8193i2s4p3a4k4-glib-2.76.1/lib/libglib-2.0.so.0
No symbol table info available.
#3  0x00007f29ec63f63f in g_source_destroy_internal () from /nix/store/pdg7ljsallvykhjwdh8193i2s4p3a4k4-glib-2.76.1/lib/libglib-2.0.so.0
No symbol table info available.
#4  0x00007f29ec642d20 in g_main_context_dispatch () from /nix/store/pdg7ljsallvykhjwdh8193i2s4p3a4k4-glib-2.76.1/lib/libglib-2.0.so.0
No symbol table info available.
#5  0x00007f29ec643068 in g_main_context_iterate.constprop () from /nix/store/pdg7ljsallvykhjwdh8193i2s4p3a4k4-glib-2.76.1/lib/libglib-2.0.so.0
No symbol table info available.
#6  0x00007f29ec64331f in g_main_loop_run () from /nix/store/pdg7ljsallvykhjwdh8193i2s4p3a4k4-glib-2.76.1/lib/libglib-2.0.so.0
No symbol table info available.
#7  0x000000000040c06a in main ()
No symbol table info available.
```
Backtrace from `coredumpctl debug` on the GNOME shell dump:
```
#0  0x00007f1df8aaef79 in meta_get_stage_for_display () from /nix/store/2rdhni69jms5ny81g48qhlvx9c5rwnyr-mutter-44.0/lib/libmutter-12.so.0
No symbol table info available.
#1  0x00007f1df8aaf26a in meta_stage_is_focused () from /nix/store/2rdhni69jms5ny81g48qhlvx9c5rwnyr-mutter-44.0/lib/libmutter-12.so.0
No symbol table info available.
#2  0x00007f1df94286dd in focus_window_changed () from /nix/store/ag6v6g7zlh1s9wl5k5l8bfknjivxzqdp-gnome-shell-44.0/lib/gnome-shell/libshell-12.so
No symbol table info available.
#3  0x00007f1df97d54c0 in g_closure_invoke () from /nix/store/pdg7ljsallvykhjwdh8193i2s4p3a4k4-glib-2.76.1/lib/libgobject-2.0.so.0
No symbol table info available.
#4  0x00007f1df97e8576 in signal_emit_unlocked_R.isra.0 () from /nix/store/pdg7ljsallvykhjwdh8193i2s4p3a4k4-glib-2.76.1/lib/libgobject-2.0.so.0
No symbol table info available.
#5  0x00007f1df97ef48d in g_signal_emit_valist () from /nix/store/pdg7ljsallvykhjwdh8193i2s4p3a4k4-glib-2.76.1/lib/libgobject-2.0.so.0
No symbol table info available.
#6  0x00007f1df97ef70f in g_signal_emit () from /nix/store/pdg7ljsallvykhjwdh8193i2s4p3a4k4-glib-2.76.1/lib/libgobject-2.0.so.0
No symbol table info available.
#7  0x00007f1df97d9494 in g_object_dispatch_properties_changed () from /nix/store/pdg7ljsallvykhjwdh8193i2s4p3a4k4-glib-2.76.1/lib/libgobject-2.0.so.0
No symbol table info available.
#8  0x00007f1df97dc147 in g_object_notify () from /nix/store/pdg7ljsallvykhjwdh8193i2s4p3a4k4-glib-2.76.1/lib/libgobject-2.0.so.0
No symbol table info available.
#9  0x00007f1df8acdaf9 in meta_display_set_input_focus () from /nix/store/2rdhni69jms5ny81g48qhlvx9c5rwnyr-mutter-44.0/lib/libmutter-12.so.0
No symbol table info available.
#10 0x00007f1df8af0491 in meta_window_unmanage () from /nix/store/2rdhni69jms5ny81g48qhlvx9c5rwnyr-mutter-44.0/lib/libmutter-12.so.0
No symbol table info available.
#11 0x00007f1df8acd110 in meta_display_unmanage_windows () from /nix/store/2rdhni69jms5ny81g48qhlvx9c5rwnyr-mutter-44.0/lib/libmutter-12.so.0
No symbol table info available.
#12 0x00007f1df8ace33e in meta_display_close () from /nix/store/2rdhni69jms5ny81g48qhlvx9c5rwnyr-mutter-44.0/lib/libmutter-12.so.0
No symbol table info available.
#13 0x00007f1df8ad8d36 in meta_context_dispose () from /nix/store/2rdhni69jms5ny81g48qhlvx9c5rwnyr-mutter-44.0/lib/libmutter-12.so.0
No symbol table info available.
#14 0x00007f1df97dbf68 in g_object_run_dispose () from /nix/store/pdg7ljsallvykhjwdh8193i2s4p3a4k4-glib-2.76.1/lib/libgobject-2.0.so.0
No symbol table info available.
#15 0x00007f1df8ad9789 in meta_context_destroy () from /nix/store/2rdhni69jms5ny81g48qhlvx9c5rwnyr-mutter-44.0/lib/libmutter-12.so.0
No symbol table info available.
#16 0x0000000000403a27 in main ()
No symbol table info available.
```
Journal entries from shortly before the dump:
```
Apr 16 16:23:53 buggeryyacht nix-daemon[8736]: accepted connection from pid 57532, user anselmschueler
Apr 16 16:23:53 buggeryyacht .gnome-shell-wr[56018]: Can't update stage views actor <unnamed>[<MetaWindowActorX11>:0x4115090] is on because it needs an allocation.
Apr 16 16:23:53 buggeryyacht .gnome-shell-wr[56018]: Can't update stage views actor <unnamed>[<MetaSurfaceActorX11>:0x3481240] is on because it needs an allocation.
Apr 16 16:23:53 buggeryyacht systemd-udevd[624]: /nix/store/0slv22v5p98ky1rzh2vkhq2kc8wb7xl6-udev-rules/51-android.rules:852 Unknown group 'adbusers', ignoring
Apr 16 16:23:53 buggeryyacht systemd[1]: Starting Libvirt Virtual Machine Management Daemon - configuration...
Apr 16 16:23:53 buggeryyacht systemd[1]: libvirtd-config.service: Deactivated successfully.
Apr 16 16:23:53 buggeryyacht systemd[1]: Finished Libvirt Virtual Machine Management Daemon - configuration.
Apr 16 16:23:53 buggeryyacht systemd[1]: Starting Virtualization daemon...
Apr 16 16:23:53 buggeryyacht systemd[1]: Started Virtualization daemon.
Apr 16 16:23:58 buggeryyacht .gnome-shell-wr[56018]: JS ERROR: TypeError: this._app.appInfo is null
                                                     _getNonDefaultLaunchGpu@resource:///org/gnome/shell/ui/appMenu.js:190:9
                                                     _updateGpuItem@resource:///org/gnome/shell/ui/appMenu.js:173:32
                                                     _onAppStateChanged@resource:///org/gnome/shell/ui/appMenu.js:130:14
```
Kernel messages for the GNOME session coredump:
```
Apr 16 16:24:01 buggeryyacht kernel: .gnome-session-[56000]: segfault at 7f2e229d27d9 ip 00007f29ec76716d sp 00007ffdc7380868 error 4 in libgobject-2.0.so.0.7600.1[7f29ec73c000+33000] likely on CPU 1 (core 1, socket 0)
Apr 16 16:24:01 buggeryyacht kernel: Code: 02 48 8d 05 75 52 02 00 48 8b 34 e8 eb bc 66 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 40 00 48 85 ff 74 4b 48 8b 07 48 85 c0 74 43 <48> 8b 00 48 3d fc 03 00 00 76 18 48 83 e0 fc 0f b6 50 14 48 39 74
```
Journal entries from between the first and second dumps:
```
Apr 16 16:24:02 buggeryyacht kernel: rfkill: input handler enabled
Apr 16 16:24:02 buggeryyacht .gnome-shell-wr[56018]: Shutting down GNOME Shell
Apr 16 16:24:02 buggeryyacht systemd[1629]: gnome-session-manager@gnome.service: Main process exited, code=dumped, status=11/SEGV
Apr 16 16:24:02 buggeryyacht .gnome-shell-wr[56018]: JS ERROR: TypeError: this._app.appInfo is null
                                                     _getNonDefaultLaunchGpu@resource:///org/gnome/shell/ui/appMenu.js:190:9
                                                     _updateGpuItem@resource:///org/gnome/shell/ui/appMenu.js:173:32
                                                     _onAppStateChanged@resource:///org/gnome/shell/ui/appMenu.js:130:14
Apr 16 16:24:02 buggeryyacht systemd[1629]: Stopped target GNOME X11 Session (session: gnome).
Apr 16 16:24:02 buggeryyacht systemd[1629]: Stopped target Current graphical user session.
Apr 16 16:24:02 buggeryyacht systemd[1629]: Stopped target GNOME Session.
Apr 16 16:24:02 buggeryyacht systemd[1629]: Stopped target GNOME X11 Session.
Apr 16 16:24:02 buggeryyacht systemd[1629]: Stopped target GNOME Session (session: gnome).
Apr 16 16:24:02 buggeryyacht systemd[1629]: Stopped target GNOME accessibility target.
Apr 16 16:24:02 buggeryyacht systemd[1629]: Stopped target GNOME color management target.
Apr 16 16:24:02 buggeryyacht systemd[1629]: Stopped target GNOME date & time target.
Apr 16 16:24:02 buggeryyacht systemd[1629]: Stopped target GNOME maintenance of expirable data target.
Apr 16 16:24:02 buggeryyacht systemd[1629]: Stopped target GNOME keyboard configuration target.
Apr 16 16:24:02 buggeryyacht systemd[1629]: Stopped target GNOME keyboard shortcuts target.
Apr 16 16:24:02 buggeryyacht systemd[1629]: Stopped target GNOME power management target.
Apr 16 16:24:02 buggeryyacht systemd[1629]: Stopped target GNOME printer notifications target.
Apr 16 16:24:02 buggeryyacht systemd[1629]: Stopped target GNOME RFKill support target.
Apr 16 16:24:02 buggeryyacht systemd[1629]: Stopped target GNOME FreeDesktop screensaver target.
Apr 16 16:24:02 buggeryyacht systemd[1629]: Stopped target GNOME file sharing target.
Apr 16 16:24:02 buggeryyacht systemd[1629]: Stopped target GNOME smartcard target.
Apr 16 16:24:02 buggeryyacht systemd[1629]: Stopped target GNOME sound sample caching target.
Apr 16 16:24:02 buggeryyacht systemd[1629]: Stopped target GNOME USB protection target.
Apr 16 16:24:02 buggeryyacht systemd[1629]: Stopped target GNOME Wacom tablet support target.
Apr 16 16:24:02 buggeryyacht systemd[1629]: Stopped target GNOME XSettings target.
Apr 16 16:24:02 buggeryyacht systemd[1629]: Stopping Accessibility services bus...
Apr 16 16:24:02 buggeryyacht systemd[1629]: Stopping Virtual filesystem service - Apple File Conduit monitor...
Apr 16 16:24:02 buggeryyacht systemd[1629]: Stopping Virtual filesystem service...
Apr 16 16:24:02 buggeryyacht systemd[1629]: Stopping Virtual filesystem service - GNOME Online Accounts monitor...
Apr 16 16:24:02 buggeryyacht systemd[1629]: Stopping Virtual filesystem service - digital camera monitor...
Apr 16 16:24:02 buggeryyacht systemd[1629]: Stopping Virtual filesystem metadata service...
Apr 16 16:24:02 buggeryyacht systemd[1629]: Stopping Virtual filesystem service - Media Transfer Protocol monitor...
Apr 16 16:24:02 buggeryyacht systemd[1629]: Stopping Virtual filesystem service - disk device monitor...
Apr 16 16:24:02 buggeryyacht systemd[1629]: Stopping GNOME accessibility service...
Apr 16 16:24:02 buggeryyacht systemd[1629]: Stopping GNOME color management service...
Apr 16 16:24:02 buggeryyacht systemd[1629]: Stopping GNOME date & time service...
Apr 16 16:24:02 buggeryyacht systemd[1629]: Stopping GNOME maintenance of expirable data service...
Apr 16 16:24:02 buggeryyacht systemd[1629]: Stopping GNOME keyboard configuration service...
Apr 16 16:24:02 buggeryyacht systemd[1629]: Stopping GNOME keyboard shortcuts service...
Apr 16 16:24:02 buggeryyacht systemd[1629]: Stopping GNOME power management service...
Apr 16 16:24:02 buggeryyacht systemd[1629]: Stopping GNOME printer notifications service...
Apr 16 16:24:02 buggeryyacht systemd[1629]: Stopping GNOME RFKill support service...
Apr 16 16:24:02 buggeryyacht systemd[1629]: Stopping GNOME FreeDesktop screensaver service...
Apr 16 16:24:02 buggeryyacht cupsd[1186]: Expiring subscriptions...
Apr 16 16:24:02 buggeryyacht systemd[1629]: Stopping GNOME file sharing service...
Apr 16 16:24:02 buggeryyacht systemd[1629]: Stopping GNOME smartcard service...
Apr 16 16:24:02 buggeryyacht systemd[1629]: Stopping GNOME sound sample caching service...
Apr 16 16:24:02 buggeryyacht systemd[1629]: Stopping GNOME USB protection service...
Apr 16 16:24:02 buggeryyacht systemd[1629]: Stopping GNOME Wacom tablet support service...
Apr 16 16:24:02 buggeryyacht systemd[1629]: Stopping GNOME XSettings service...
Apr 16 16:24:02 buggeryyacht systemd[1629]: Stopping Portal service...
Apr 16 16:24:02 buggeryyacht systemd[1629]: Stopping flatpak document portal service...
Apr 16 16:24:02 buggeryyacht systemd[1]: run-user-1000-gvfs.mount: Deactivated successfully.
Apr 16 16:24:02 buggeryyacht cupsd[1186]: REQUEST localhost - - "POST / HTTP/1.1" 200 162 Cancel-Subscription successful-ok
Apr 16 16:24:02 buggeryyacht cupsd[1186]: REQUEST localhost - - "POST / HTTP/1.1" 200 162 Cancel-Subscription client-error-not-found
Apr 16 16:24:02 buggeryyacht systemd[1629]: Stopping sandboxed app permission store...
Apr 16 16:24:02 buggeryyacht systemd[1629]: Stopped Accessibility services bus.
Apr 16 16:24:02 buggeryyacht systemd[1629]: Stopped Virtual filesystem service.
Apr 16 16:24:02 buggeryyacht systemd[1629]: Stopped sandboxed app permission store.
Apr 16 16:24:02 buggeryyacht systemd[1629]: Stopped Virtual filesystem metadata service.
Apr 16 16:24:02 buggeryyacht systemd[1]: run-user-1000-doc.mount: Deactivated successfully.
Apr 16 16:24:02 buggeryyacht systemd[1629]: Stopped Virtual filesystem service - disk device monitor.
Apr 16 16:24:02 buggeryyacht systemd[1629]: Stopped Virtual filesystem service - Apple File Conduit monitor.
Apr 16 16:24:02 buggeryyacht systemd[1629]: Stopped Virtual filesystem service - Media Transfer Protocol monitor.
Apr 16 16:24:02 buggeryyacht systemd[1629]: Stopped Virtual filesystem service - GNOME Online Accounts monitor.
Apr 16 16:24:02 buggeryyacht systemd[1629]: Stopped Virtual filesystem service - digital camera monitor.
Apr 16 16:24:02 buggeryyacht systemd-udevd[624]: /nix/store/0slv22v5p98ky1rzh2vkhq2kc8wb7xl6-udev-rules/51-android.rules:852 Unknown group 'adbusers', ignoring
Apr 16 16:24:02 buggeryyacht systemd[1629]: Stopped Portal service.
Apr 16 16:24:02 buggeryyacht systemd[1629]: Stopped flatpak document portal service.
Apr 16 16:24:02 buggeryyacht systemd[1629]: gnome-session-manager@gnome.service: Failed with result 'core-dump'.
Apr 16 16:24:02 buggeryyacht systemd[1629]: Stopped GNOME Session Manager (session: gnome).
Apr 16 16:24:02 buggeryyacht systemd[1629]: gnome-session-manager@gnome.service: Triggering OnFailure= dependencies.
Apr 16 16:24:02 buggeryyacht systemd[1629]: Stopped GNOME accessibility service.
Apr 16 16:24:02 buggeryyacht systemd[1629]: Stopped GNOME color management service.
Apr 16 16:24:02 buggeryyacht systemd[1629]: Stopped GNOME date & time service.
Apr 16 16:24:02 buggeryyacht systemd[1629]: Stopped GNOME maintenance of expirable data service.
Apr 16 16:24:02 buggeryyacht systemd[1629]: Stopped GNOME keyboard configuration service.
Apr 16 16:24:02 buggeryyacht systemd[1629]: Stopped GNOME keyboard shortcuts service.
Apr 16 16:24:02 buggeryyacht systemd[1629]: Stopped GNOME power management service.
Apr 16 16:24:02 buggeryyacht systemd[1629]: Stopped GNOME printer notifications service.
Apr 16 16:24:02 buggeryyacht systemd[1629]: Stopped GNOME RFKill support service.
Apr 16 16:24:02 buggeryyacht systemd[1629]: Stopped GNOME FreeDesktop screensaver service.
Apr 16 16:24:02 buggeryyacht systemd[1629]: Stopped GNOME file sharing service.
Apr 16 16:24:02 buggeryyacht systemd[1629]: Stopped GNOME smartcard service.
Apr 16 16:24:02 buggeryyacht systemd[1629]: Stopped GNOME sound sample caching service.
Apr 16 16:24:02 buggeryyacht systemd[1629]: Stopped GNOME USB protection service.
Apr 16 16:24:02 buggeryyacht systemd[1629]: Stopped GNOME Wacom tablet support service.
Apr 16 16:24:02 buggeryyacht systemd[1629]: Stopped GNOME XSettings service.
Apr 16 16:24:02 buggeryyacht systemd[1629]: Stopped target GNOME session X11 services.
Apr 16 16:24:02 buggeryyacht systemd[1629]: Stopped target GNOME Session is initialized.
Apr 16 16:24:02 buggeryyacht systemd[1629]: Stopped target GNOME Shell.
Apr 16 16:24:02 buggeryyacht systemd[1629]: Stopping GNOME Shell on X11...
Apr 16 16:24:02 buggeryyacht gnome-shell[56018]: Window manager warning: META_CURRENT_TIME used to choose focus window; focus window may not be correct.
Apr 16 16:24:02 buggeryyacht kernel: traps: .gnome-shell-wr[56018] general protection fault ip:7f1df8aaef79 sp:7fffdeaad490 error:0 in libmutter-12.so.0.0.0[7f1df8a53000+14d000]
Apr 16 16:24:02 buggeryyacht dbus-daemon[55955]: [session uid=1000 pid=55955] Activating via systemd: service name='org.freedesktop.portal.Desktop' unit='xdg-desktop-portal.service' requested by ':1.70' (uid=1000 pid=56856 comm="/nix/sto>
Apr 16 16:24:02 buggeryyacht systemd[1629]: Starting Portal service...
Apr 16 16:24:02 buggeryyacht systemd[1]: Started Process Core Dump (PID 57817/UID 0).
Apr 16 16:24:02 buggeryyacht dbus-daemon[55955]: [session uid=1000 pid=55955] Activating via systemd: service name='org.freedesktop.portal.Documents' unit='xdg-document-portal.service' requested by ':1.79' (uid=1000 pid=57818 comm="/nix/>
Apr 16 16:24:02 buggeryyacht systemd[1629]: Starting flatpak document portal service...
Apr 16 16:24:02 buggeryyacht dbus-daemon[55955]: [session uid=1000 pid=55955] Activating via systemd: service name='org.freedesktop.impl.portal.PermissionStore' unit='xdg-permission-store.service' requested by ':1.80' (uid=1000 pid=57824>
Apr 16 16:24:02 buggeryyacht systemd[1629]: Starting sandboxed app permission store...
Apr 16 16:24:02 buggeryyacht dbus-daemon[55955]: [session uid=1000 pid=55955] Successfully activated service 'org.freedesktop.impl.portal.PermissionStore'
Apr 16 16:24:02 buggeryyacht systemd[1629]: Started sandboxed app permission store.
Apr 16 16:24:02 buggeryyacht dbus-daemon[55955]: [session uid=1000 pid=55955] Successfully activated service 'org.freedesktop.portal.Documents'
Apr 16 16:24:02 buggeryyacht systemd[1629]: Started flatpak document portal service.
Apr 16 16:24:03 buggeryyacht cupsd[1186]: Expiring subscriptions...
```
