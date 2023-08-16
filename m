From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_44_=E2=86=92_45?=
Date: Wed, 16 Aug 2023 12:51:15 +0000
Message-ID: <247766.c1680547126@nixpkgs.nixlore.dev>
In-Reply-To: <247766@nixpkgs.nixlore.dev>
References: <247766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247766#issuecomment-1680547126
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixosTests.pantheon` passed for me on b79672fb4bbf672966186221390fcb58965b9cf7 (which does not contain 17f208125337e2f27021249dd32a9bc7702c67e7), this means the test failed to catch the crash, I will look into it :sweat_smile:

Part of the build log:
```
(finished: waiting for the VM to finish booting, in 8.33 seconds)
machine # [    7.350235] logrotate[656]: warning: logrotate in debug mode does nothing except printing debug messages!  Consider using verbose mode (-v) instead if this is not what you want.
machine # [    7.363883] logrotate[656]: reading config file /nix/store/8kn0ln73g80h5py2cdinykxb2gx33ib5-logrotate.conf
machine # [    7.372349] logrotate[656]: note: 'monthly' overrides previously specified 'weekly'
machine # [    7.381845] logrotate[656]: Reading state from file: /var/lib/logrotate.status
machine # [    7.387829] logrotate[656]: state file /var/lib/logrotate.status does not exist[    7.497010] [drm] Found EDID data blob.
machine # 
machine # [    7.394771] logrotate[656]: Allocating hash table for state file, size 64 entries
machine # [    7.407328] logrotate[656]: Handling 2 logs
machine # [    7.407988] logrotate[656]: rotating pattern: "/var/log/btmp"  monthly (1 rotations)
machine # [    7.419971] logrotate[656]: empty log files are not rotated, only log files >= 1048576 bytes are rotated, old logs are removed
machine # [    7.437710] logrotate[656]: considering log /var/log/btmp[    7.548407] [drm] Initialized bochs-drm 1.0.0 20130925 for 0000:00:02.0 on minor 0
machine # 
machine # [    7.443746] logrotate[656]: Creating new state
machine # [    7.447589] logrotate[656]:   Now: 2023-08-16 03:18
machine # [    7.452379] logrotate[656]:   Last rotated at 2023-08-16 03:00
machine # [    7.464845] logrotate[656]:   log does not need rotating (log has already been rotated)
machine # [    7.475881] logrotate[656]: rotating pattern: "/var/log/wtmp"  monthly (1 rotations)
machine # [    7.497601] logrotate[656]: empty log files are not rotated, only log files >= 1048576 bytes are rotated, old logs are removed
machine # [    7.516290] logrotate[656]: considering log /var/log/wtmp
machine # [    7.519698] logrotate[656]: Creating new state
machine # [    7.526410] logrotate[656]:   Now: 2023-08-16 03:18
machine # [    7.534692] logrotate[656]:   Last rotated at 2023-08-16 03:00
machine # [    7.546244] logrotate[656]:   log does not need rotating (log has already been rotated)
machine # [    7.556429] systemd[1]: Starting Network Manager Script Dispatcher Service...
machine # [    7.567595] polkitd[759]: Started polkitd version 122
machine # [    7.574107] systemd[1]: Starting Store Sound Card State...
machine # [    7.580245] polkitd[759]: Loading rules from directory /etc/polkit-1/rules.d
machine # [    7.591497] nsncd[660]: Aug 16 03:18:39.257 INFO started, handoff_timeout: 3s, worker_count: 8, path: "/var/run/nscd/socket"
machine # [    7.598117] systemd[1]: Starting Kernel Auditing...
machine # [    7.601747] polkitd[759]: Loading rules from directory /run/current-system/sw/share/polkit-1/rules.d
machine # [    7.609613] systemd[1]: Started backdoor.service.
machine # [    7.614236] polkitd[759]: Finished loading, compiling and executing 6 rules
machine # [    7.624687] touchegg[668]: Touchégg v2.0.16.
machine # [    7.627281] touchegg[668]: Starting Touchégg in daemon mode
machine # [    7.643364] touchegg[668]: Starting daemon server...
machine # [    7.650391] touchegg[668]: Generating D-Bus introspection data
machine # [    7.660113] touchegg[668]: Creating D-Bus server
machine # [    7.667336] touchegg[668]: Server started at address unix:abstract=touchegg
machine # [    7.675867] touchegg[668]: A list of detected compatible devices will be displayed below:
machine # [    7.775368] systemd[1]: Starting Logrotate configuration check...
machine # [    7.780311] dbus-daemon[685]: [system] Successfully activated service 'org.freedesktop.PolicyKit1'
machine # [    7.790131] systemd[1]: Starting Name Service Cache Daemon (nsncd)...
machine # [    7.900438] fbcon: bochs-drmdrmfb (fb0) is primary device
machine # [    7.908409] Console: switching to colour frame buffer device 160x50
machine # [    7.916217] bochs-drm 0000:00:02.0: [drm] fb0: bochs-drmdrmfb frame buffer device
machine # [    7.793837] polkitd[759]: Acquired the name org.freedesktop.PolicyKit1 on the system bus
machine # [    7.813330] dbus-daemon[685]: dbus[685]: Unknown username "pulse" in message bus configuration file
machine # [    7.816220] dbus-daemon[685]: dbus[685]: Unknown username "nm-openconnect" in message bus configuration file
machine # [    7.819153] dbus-daemon[685]: dbus[685]: Unknown username "systemd-timesync" in message bus configuration file
machine # [    7.821172] dbus-daemon[685]: dbus[685]: Unknown username "nm-openconnect" in message bus configuration file
machine # [    7.826129] systemd[1]: Started Reset console on configuration changes.
machine # [    7.827597] accounts-daemon[682]: started daemon version 23.13.9
machine # [    7.831184] systemd[1]: Starting resolvconf update...
machine # [    7.833175] systemd[1]: Started Touchegg Daemon.
machine # [    7.835889] systemd[1]: Finished Store Sound Card State.
machine # [    7.837608] network-addresses-eth1-start[772]: adding address 192.168.1.1/24... done
machine # [    7.840961] systemd[1]: Finished Kernel Auditing.
machine # [    7.844548] systemd[1]: Finished Logrotate configuration check.
machine # [    7.845579] nsncd[776]: Aug 16 03:18:39.970 INFO started, handoff_timeout: 3s, worker_count: 8, path: "/var/run/nscd/socket"
machine # [    7.850126] systemd[1]: Started Name Service Cache Daemon (nsncd).
machine # [    7.852238] systemd[1]: Reached target Host and Network Name Lookups.
machine # [    7.854216] systemd[1]: Reached target User and Group Name Lookups.
machine # [    7.855079] systemd[1]: Starting Accounts Service...
machine # [    7.855788] systemd[1]: Starting D-Bus System Message Bus...
machine # [    7.858210] systemd[1]: Starting User Login Management...
machine # [    7.859618] systemd-logind[689]: Watching system buttons on /dev/input/event2 (Power Button)
machine # [    7.864088] systemd-logind[689]: Watching system buttons on /dev/input/event0 (AT Translated Set 2 keyboard)
machine # [    7.866292] systemd[1]: Started D-Bus System Message Bus.
machine # [    7.868108] systemd[1]: Started Network Manager Script Dispatcher Service.
machine # [    7.869404] systemd-logind[689]: New seat seat0.
machine # [    7.871231] systemd[1]: Started User Login Management.
machine # [    7.871993] systemd[1]: Stopped target Host and Network Name Lookups.
machine # [    7.874879] systemd[1]: Stopping Host and Network Name Lookups...
machine # [    7.877427] systemd[1]: Stopped target User and Group Name Lookups.
machine # [    7.878334] systemd[1]: Stopping User and Group Name Lookups...
machine # [    7.881171] systemd[1]: Stopping Name Service Cache Daemon (nsncd)...
machine # [    7.882389] systemd[1]: Starting Authorization Manager...
machine # [    7.884775] systemd[1]: nscd.service: Deactivated successfully.
machine # [    7.885623] systemd[1]: Stopped Name Service Cache Daemon (nsncd).
machine # [    7.886933] systemd-logind[689]: Watching system buttons on /dev/input/event3 (QEMU Virtio Keyboard)
machine # [    7.891087] systemd[1]: Finished resolvconf update.
machine # [    7.891799] systemd[1]: Reached target Preparation for Network.
machine # [    7.894207] systemd[1]: Reached target All Network Interfaces (deprecated).
machine # [    7.895515] systemd[1]: Starting Network Manager...
machine # [    7.897279] systemd[1]: Starting Address configuration of eth1...
machine # [    7.901243] systemd[1]: Starting Name Service Cache Daemon (nsncd)...
machine # [    7.902838] systemd[1]: Started Authorization Manager.
machine # [    7.906585] systemd[1]: Started Accounts Service.
machine # [    7.910304] systemd[1]: Started Name Service Cache Daemon (nsncd).
machine # [    7.912266] systemd[1]: Reached target Host and Network Name Lookups.
machine # [    7.914178] systemd[1]: Reached target User and Group Name Lookups.
machine # [    7.916321] systemd[1]: Finished Address configuration of eth1.
machine # [    7.917215] systemd[1]: Started Network Manager.
machine # [    7.917943] systemd[1]: Starting Network Manager Wait Online...
machine # [    7.921249] systemd[1]: Starting Networking Setup...
machine # [    7.939202] dbus-daemon[685]: [system] Activating via systemd: service name='org.freedesktop.hostname1' unit='dbus-org.freedesktop.hostname1.service' requested by ':1.6' (uid=0 pid=767 comm="/nix/store/a77srxwhh2qz2n6ysszgf)
machine # [    7.961186] systemd[1]: Starting Hostname Service...
machine # [    8.117915] dbus-daemon[685]: [system] Successfully activated service 'org.freedesktop.hostname1'
machine # [    8.120846] systemd[1]: Started Hostname Service.
machine # [    8.142071] systemd[1]: Finished Networking Setup.
machine # [    8.147245] systemd[1]: Starting Extra networking commands....
machine # [    8.164073] systemd[1]: Finished Extra networking commands..
machine # [    8.164864] systemd[1]: Reached target Network.
machine # [    8.170486] systemd[1]: Starting Permit User Sessions...
machine # [    8.197052] systemd[1]: Listening on Load/Save RF Kill Switch Status /dev/rfkill Watch.
machine # [    8.209960] systemd[1]: Finished Permit User Sessions.
machine # [    8.214596] systemd[1]: Starting Display Manager...
machine # [    8.231987] systemd[1]: Started Getty on tty1.
machine # [    8.233877] systemd[1]: Reached target Login Prompts.
machine # [    8.585565] NET: Registered PF_PACKET protocol family
machine # [    8.486754] dbus-daemon[685]: [system] Activating via systemd: service name='org.freedesktop.resolve1' unit='dbus-org.freedesktop.resolve1.service' requested by ':1.6' (uid=0 pid=767 comm="/nix/store/a77srxwhh2qz2n6ysszgf6x)
machine # [    8.491523] dbus-daemon[685]: [system] Activation via systemd failed for unit 'dbus-org.freedesktop.resolve1.service': Unit dbus-org.freedesktop.resolve1.service not found.
machine # [    8.729715] systemd[1]: Stopped target Host and Network Name Lookups.
machine # [    8.730805] systemd[1]: Stopping Host and Network Name Lookups...
machine # [    8.732766] systemd[1]: Stopped target User and Group Name Lookups.
machine # [    8.735618] systemd[1]: Stopping User and Group Name Lookups...
machine # [    8.742553] systemd[1]: Stopping Name Service Cache Daemon (nsncd)...
machine # [    8.747940] systemd[1]: nscd.service: Deactivated successfully.
machine # [    8.751414] systemd[1]: Stopped Name Service Cache Daemon (nsncd).
machine # [    8.772138] systemd[1]: Starting Name Service Cache Daemon (nsncd)...
machine # [    8.804028] systemd[1]: Started Name Service Cache Daemon (nsncd).
machine # [    8.805285] systemd[1]: Reached target Host and Network Name Lookups.
machine # [    8.808328] systemd[1]: Reached target User and Group Name Lookups.
machine # [    8.814350] nsncd[907]: Aug 16 03:18:41.235 INFO started, handoff_timeout: 3s, worker_count: 8, path: "/var/run/nscd/socket"
machine # [    8.847084] systemd[1]: Finished Network Manager Wait Online.
machine # [    8.847945] systemd[1]: Reached target Network is Online.
machine # [    8.850251] systemd[1]: Reached target Multi-User System.
machine # [    9.300794] systemd[1]: Started Display Manager.
machine # [    9.301518] systemd[1]: Reached target Graphical Interface.
machine # [    9.305752] systemd[1]: Startup finished in 3.526s (kernel) + 5.778s (userspace) = 9.304s.
(finished: waiting for unit display-manager.service, in 11.19 seconds)
subtest: Test we can see usernames in elementary-greeter
machine: waiting for Alice Foobar to appear on screen
machine # [   11.487602] systemd[1]: Created slice Slice /user/78.
machine # [   11.542562] systemd[1]: Starting User Runtime Directory /run/user/78...
machine # [   11.600206] systemd-logind[689]: New session c1 of user lightdm.
machine # [   11.688491] systemd[1]: Finished User Runtime Directory /run/user/78.
machine # [   11.714208] systemd[1]: Starting User Manager for UID 78...
machine # [   11.773398] (systemd)[975]: pam_unix(systemd-user:session): session opened for user lightdm(uid=78) by (uid=0)
machine # [   12.758956] systemd[975]: Queued start job for default target Main User Target.
machine # [   12.775758] systemd[975]: Created slice User Application Slice.
machine # [   12.777698] systemd[975]: Reached target Paths.
machine # [   12.779089] systemd[975]: Reached target Timers.
machine # [   12.793470] systemd[975]: Starting D-Bus User Message Bus Socket...
machine # [   12.798806] systemd[975]: Listening on Sound System.
machine # [   12.862251] systemd[975]: Listening on D-Bus User Message Bus Socket.
machine # [   12.863753] systemd[975]: Reached target Sockets.
machine # [   12.864927] systemd[975]: Reached target Basic System.
machine # [   12.875715] systemd[1]: Started User Manager for UID 78.
machine # [   12.878443] systemd[975]: Run user-specific NixOS activation was skipped because of an unmet condition check (ConditionUser=!@system).
machine # [   12.889233] systemd[975]: Reached target Main User Target.
machine # [   12.895065] systemd[975]: Startup finished in 1.021s.
machine # [   12.903616] systemd[1]: Started Session c1 of User lightdm.
machine # [   13.017474] systemd[975]: Created slice User Core Session Slice.
machine # [   13.026170] systemd[975]: Starting D-Bus User Message Bus...
machine # [   13.248735] systemd[975]: Started D-Bus User Message Bus.
machine # [   13.289602] dbus-daemon[986]: [session uid=78 pid=986] Activating via systemd: service name='org.a11y.Bus' unit='at-spi-dbus-bus.service' requested by ':1.2' (uid=78 pid=982 comm="/nix/store/ac5gaqkpi70b4m4aif3xw28ymrhgag4f)
machine # [   13.310778] systemd[975]: Starting Accessibility services bus...
machine # [   13.380335] dbus-daemon[986]: [session uid=78 pid=986] Successfully activated service 'org.a11y.Bus'
machine # [   13.383129] systemd[975]: Started Accessibility services bus.
machine # [   13.434797] dbus-daemon[986]: [session uid=78 pid=986] Activating via systemd: service name='org.gtk.vfs.Daemon' unit='gvfs-daemon.service' requested by ':1.1' (uid=78 pid=982 comm="/nix/store/ac5gaqkpi70b4m4aif3xw28ymrhgag)
machine # [   13.448874] systemd[975]: Starting Virtual filesystem service...
machine # [   13.559707] dbus-daemon[986]: [session uid=78 pid=986] Successfully activated service 'org.gtk.vfs.Daemon'
machine # [   13.570906] systemd[975]: Started Virtual filesystem service.
machine # [   14.326878] at-spi-bus-launcher[994]: dbus-daemon[994]: Activating service name='org.a11y.atspi.Registry' requested by ':1.0' (uid=78 pid=982 comm="/nix/store/ac5gaqkpi70b4m4aif3xw28ymrhgag4f-elemen" label="kernel")
machine # [   14.443174] at-spi-bus-launcher[994]: dbus-daemon[994]: Successfully activated service 'org.a11y.atspi.Registry'
machine # [   14.452535] at-spi-bus-launcher[1031]: SpiRegistry daemon is running with well-known name - org.a11y.atspi.Registry
machine # [   15.419373] dbus-daemon[685]: [system] Activating via systemd: service name='org.bluez' unit='dbus-org.bluez.service' requested by ':1.19' (uid=78 pid=1029 comm="io.elementary.wingpanel -g" label="kernel")
machine # [   15.438817] systemd[1]: Bluetooth service was skipped because of an unmet condition check (ConditionPathIsDirectory=/sys/class/bluetooth).
machine # [   15.446715] dbus-daemon[986]: [session uid=78 pid=986] Activating via systemd: service name='org.bluez.obex' unit='dbus-org.bluez.obex.service' requested by ':1.11' (uid=78 pid=1029 comm="io.elementary.wingpanel -g" label=")
machine # [   15.459834] systemd[975]: Starting Bluetooth OBEX service...
machine # [   15.545347] obexd[1073]: OBEX daemon 5.66
machine # [   15.547818] dbus-daemon[986]: [session uid=78 pid=986] Successfully activated service 'org.bluez.obex'
machine # [   15.550239] systemd[975]: Started Bluetooth OBEX service.
machine # [   15.776124] dbus-daemon[685]: [system] Activating via systemd: service name='org.freedesktop.GeoClue2' unit='geoclue.service' requested by ':1.21' (uid=78 pid=1033 comm="/nix/store/1gslpi2s1jdr56rm64akh676kvmrjlqw-gnome-" l)
machine # [   15.798061] systemd[1]: Starting Location Lookup Service...
machine # [   15.815163] dbus-daemon[685]: [system] Activating via systemd: service name='org.freedesktop.UPower' unit='upower.service' requested by ':1.22' (uid=78 pid=1041 comm="/nix/store/1gslpi2s1jdr56rm64akh676kvmrjlqw-gnome-" labe)
machine # [   15.836475] systemd[1]: Starting Daemon for power management...
machine # [   15.946113] systemd[975]: Starting Sound Service...
machine # [   16.176710] .geoclue-wrappe[1080]: Failed to open /etc/geoclue/conf.d/: Error opening directory “/etc/geoclue/conf.d/”: No such file or directory
machine # [   16.241245] dbus-daemon[685]: [system] Activating via systemd: service name='org.freedesktop.RealtimeKit1' unit='rtkit-daemon.service' requested by ':1.25' (uid=78 pid=1090 comm="/nix/store/1fdnjzqva6aqrwib533qrklh917lmq12-)
machine # [   16.264956] systemd[1]: Starting RealtimeKit Scheduling Policy Service...
machine # [   16.370811] dbus-daemon[685]: [system] Successfully activated service 'org.freedesktop.RealtimeKit1'
machine # [   16.374529] systemd[1]: Started RealtimeKit Scheduling Policy Service.
machine # [   16.389709] rtkit-daemon[1118]: Successfully called chroot.
machine # [   16.408865] rtkit-daemon[1118]: Successfully dropped privileges.
machine # [   16.423804] rtkit-daemon[1118]: Successfully limited resources.
machine # [   16.440780] rtkit-daemon[1118]: Running.
machine # [   16.455589] rtkit-daemon[1118]: Watchdog thread running.
machine # [   16.471205] rtkit-daemon[1118]: Canary thread running.
machine # [   16.481563] rtkit-daemon[1118]: Successfully made thread 1090 of process 1090 owned by '78' high priority at nice level -11.
machine # [   16.509613] rtkit-daemon[1118]: Supervising 1 threads of 1 processes of 1 users.
machine # [   16.523945] systemd[1]: Started Daemon for power management.
machine # [   16.674439] dbus-daemon[685]: [system] Successfully activated service 'org.freedesktop.UPower'
machine # [   16.683616] systemd[1]: Starting WPA supplicant...
machine # [   16.687347] dbus-daemon[685]: [system] Activating via systemd: service name='fi.w1.wpa_supplicant1' unit='wpa_supplicant.service' requested by ':1.24' (uid=998 pid=1080 comm="/nix/store/91ykxzli7gwd2sjm5m125bbg3lh9d92v-geoc)
machine # [   16.751832] dbus-daemon[685]: [system] Successfully activated service 'fi.w1.wpa_supplicant1'
machine # [   16.762514] systemd[1]: Started WPA supplicant.
machine # [   16.776298] wpa_supplicant[1126]: Successfully initialized wpa_supplicant
machine # [   16.829539] .geoclue-wrappe[1080]: Failed to connect to avahi service: Daemon not running
machine # [   16.841755] systemd[1]: Started Location Lookup Service.
machine # [   16.851978] dbus-daemon[685]: [system] Successfully activated service 'org.freedesktop.GeoClue2'
machine # [   16.883598] dbus-daemon[685]: [system] Activating via systemd: service name='org.freedesktop.ModemManager1' unit='dbus-org.freedesktop.ModemManager1.service' requested by ':1.24' (uid=998 pid=1080 comm="/nix/store/91ykxzli7)
machine # [   16.916698] nsncd[907]: Aug 16 03:18:49.304 ERRO error handling request, err: error during lookup: LookupError { kind: Again, err_num: -3, inner: Custom { kind: Other, error: "failed to lookup address information: Temporary1
machine # [   16.935274] nsncd[907]: Aug 16 03:18:49.306 ERRO error handling request, err: error during lookup: LookupError { kind: Again, err_num: -3, inner: Custom { kind: Other, error: "failed to lookup address information: Temporary2
machine # [   16.966876] systemd[1]: Starting Modem Manager...
machine # [   16.998933] rtkit-daemon[1118]: Supervising 1 threads of 1 processes of 1 users.
machine # [   17.016212] rtkit-daemon[1118]: Successfully made thread 1139 of process 1090 owned by '78' RT at priority 5.
machine # [   17.027352] rtkit-daemon[1118]: Supervising 2 threads of 1 processes of 1 users.
machine # [   17.037634] pulseaudio[1090]: stat('/etc/pulse/default.pa.d'): No such file or directory
machine # [   17.111278] systemd[975]: Started Sound Service.
machine # [   17.121788] ModemManager[1138]: <info>  ModemManager (version 1.20.6) starting in system bus...
machine # [   17.272756] systemd[1]: NetworkManager-dispatcher.service: Deactivated successfully.
machine # [   17.470414] NET: Registered PF_QIPCRTR protocol family
machine # [   17.371471] dbus-daemon[685]: [system] Successfully activated service 'org.freedesktop.ModemManager1'
machine # [   17.383744] systemd[1]: Started Modem Manager.
machine # [   17.728184] traps: .io.elementary.[995] trap int3 ip:7ff9f00c9cb7 sp:7fffefa946f0 error:0 in libglib-2.0.so.0.7701.0[7ff9f0086000+97000]
machine # [   17.677295] systemd[1]: Created slice Slice /system/systemd-coredump.
machine # [   17.688362] systemd[1]: Started Process Core Dump (PID 1151/UID 0).
machine # [   19.138424] dbus-daemon[986]: [session uid=78 pid=986] Activating via systemd: service name='ca.desrt.dconf' unit='dconf.service' requested by ':1.1' (uid=78 pid=982 comm="/nix/store/ac5gaqkpi70b4m4aif3xw28ymrhgag4f-elemen")
machine # [   19.166979] systemd[975]: Starting User preferences database...
machine # [   19.225128] dbus-daemon[986]: [session uid=78 pid=986] Successfully activated service 'ca.desrt.dconf'
machine # [   19.229917] systemd[975]: Started User preferences database.
machine # [   19.991546] systemd-coredump[1153]: Process 995 (.io.elementary.) of user 78 dumped core.
machine # 
machine # Module libspa-journal.so without build-id.
machine # Module libspa-support.so without build-id.
machine # Module libpciaccess.so.0 without build-id.
machine # Module libncursesw.so.6 without build-id.
machine # Module libstdc++.so.6 without build-id.
machine # Module libdrm_intel.so.1 without build-id.
machine # Module libdrm_nouveau.so.2 without build-id.
machine # Module libdrm_amdgpu.so.1 without build-id.
machine # Module libelf.so.0 without build-id.
machine # Module libdrm_radeon.so.1 without build-id.
machine # Module libsensors.so.5 without build-id.
machine # Module libXxf86vm.so.1 without build-id.
machine # Module libxcb-glx.so.0 without build-id.
machine # Module libdconfsettings.so without build-id.
machine # Module libgcc_s.so.1 without build-id.
machine # Module libxshmfence.so.1 without build-id.
machine # Module libxcb-sync.so.1 without build-id.
machine # Module libxcb-present.so.0 without build-id.
machine # Module libxcb-dri3.so.0 without build-id.
machine # Module libxcb-xfixes.so.0 without build-id.
machine # Module libxcb-dri2.so.0 without build-id.
machine # Module libgpg-error.so.0 without build-id.
machine # Module libogg.so.0 without build-id.
machine # Module libvorbis.so.0 without build-id.
machine # Module libbrotlicommon.so.1 without build-id.
machine # Module libdatrie.so.1 without build-id.
machine # Module libevdev.so.2 without build-id.
machine # Module libmtdev.so.1 without build-id.
machine # Module liblz4.so.1 without build-id.
machine # Module libzstd.so.1 without build-id.
machine # Module liblzma.so.5 without build-id.
machine # Module libgcrypt.so.20 without build-id.
machine # Module libxcb-xkb.so.1 without build-id.
machine # Module libxcb-util.so.1 without build-id.
machine # Module libcap.so.2 without build-id.
machine # Module libltdl.so.7 without build-id.
machine # Module libvorbisfile.so.3 without build-id.
machine # Module libseccomp.so.2 without build-id.
machine # Module libxkbregistry.so.0 without build-id.
machine # Module libGLX.so.0 without build-id.
machine # Module libXdmcp.so.6 without build-id.
machine # Module libGLdispatch.so.0 without build-id.
machine # Module libxml2.so.2 without build-id.
machine # Module libdbus-1.so.3 without build-id.
machine # Module libatspi.so.0 without build-id.
machine # Module libjpeg.so.62 without build-id.
machine # Module libexpat.so.1 without build-id.
machine # Module libbrotlidec.so.1 without build-id.
machine # Module libbz2.so.1 without build-id.
machine # Module libgraphite2.so.3 without build-id.
machine # Module libthai.so.0 without build-id.
machine # Module libpcre.so.1 without build-id.
machine # Module libGLESv2.so.2 without build-id.
machine # Module libjson-glib-1.0.so.0 without build-id.
machine # Module libinput.so.10 without build-id.
machine # Module libdrm.so.2 without build-id.
machine # Module libsystemd.so.0 without build-id.
machine # Module libSM.so.6 without build-id.
machine # Module libXau.so.6 without build-id.
machine # Module libxcb-res.so.0 without build-id.
machine # Module libxcb-randr.so.0 without build-id.
machine # Module libX11-xcb.so.1 without build-id.
machine # Module libxkbcommon-x11.so.0 without build-id.
machine # Module libxkbfile.so.1 without build-id.
machine # Module libICE.so.6 without build-id.
machine # Module libpipewire-0.3.so.0 without build-id.
machine # Module libstartup-notification-1.so.0 without build-id.
machine # Module libudev.so.1 without build-id.
machine # Module libgudev-1.0.so.0 without build-id.
machine # Module libcanberra.so.0 without build-id.
machine # Module liblcms2.so.2 without build-id.
machine # Module libcolord.so.2 without build-id.
machine # Module libwacom.so.9 without build-id.
machine # Module libXtst.so.6 without build-id.
machine # Module libGL.so.1 without build-id.
machine # Module libXrender.so.1 without build-id.
machine # Module libxcb-render.so.0 without build-id.
machine # Module libxcb.so.1 without build-id.
machine # Module libxcb-shm.so.0 without build-id.
machine # Module libpng16.so.16 without build-id.
machine # Module libEGL.so.1 without build-id.
machine # Module libfreetype.so.6 without build-id.
machine # Module libXinerama.so.1 without build-id.
machine # Module libXrandr.so.2 without build-id.
machine # Module libXcomposite.so.1 without build-id.
machine # Module libXdamage.so.1 without build-id.
machine # Module libXcursor.so.1 without build-id.
machine # Module libXext.so.6 without build-id.
machine # Module libxkbcommon.so.0 without build-id.
machine # Module libXfixes.so.3 without build-id.
machine # Module libtracker-sparql-3.0.so.0 without build-id.
machine # Module libatk-bridge-2.0.so.0 without build-id.
machine # Module libX11.so.6 without build-id.
machine # Module libXi.so.6 without build-id.
machine # Module libepoxy.so.0 without build-id.
machine # Module libatk-1.0.so.0 without build-id.
machine # Module libfribidi.so.0 without build-id.
machine # Module libfontconfig.so.1 without build-id.
machine # Module libpangoft2-1.0.so.0 without build-id.
machine # Module libharfbuzz.so.0 without build-id.
machine # Module libpango-1.0.so.0 without build-id.
machine # Module libpangocairo-1.0.so.0 without build-id.
machine # Module libpcre2-8.so.0 without build-id.
machine # Module libffi.so.8 without build-id.
machine # Module libselinux.so.1 without build-id.
machine # Module libz.so.1 without build-id.
machine # Module libgraphene-1.0.so.0 without build-id.
machine # Module libgee-0.8.so.2 without build-id.
machine # Module .io.elementary.greeter-compositor-wrapped without build-id.
machine # Stack trace of thread 995:
machine # #0  0x00007ff9f00c9cb7 g_log_structured_array (libglib-2.0.so.0 + 0x65cb7)
machine # #1  0x00007ff9f00ca10e g_log_default_handler (libglib-2.0.so.0 + 0x6610e)
machine # #2  0x00007ff9f00ca378 g_logv (libglib-2.0.so.0 + 0x66378)
machine # #3  0x00007ff9f00ca62f g_log (libglib-2.0.so.0 + 0x6662f)
machine # #4  0x00007ff9f0309f09 g_settings_schema_get_value (libgio-2.0.so.0 + 0xfcf09)
machine # #5  0x00007ff9f030a563 g_settings_schema_key_init (libgio-2.0.so.0 + 0xfd563)
machine # #6  0x00007ff9f030e553 g_settings_get_value (libgio-2.0.so.0 + 0x101553)
machine # #7  0x00007ff9f030f6eb g_settings_get_strv (libgio-2.0.so.0 + 0x1026eb)
machine # #8  0x00007ff9ef3133e7 meta_prefs_add_keybinding (libmutter-11.so.0 + 0xe23e7)
machine # #9  0x00007ff9ef301cec add_keybinding_internal.constprop.0 (libmutter-11.so.0 + 0xd0cec)
machine # #10 0x00007ff9ef305b7a meta_display_init_keys (libmutter-11.so.0 + 0xd4b7a)
machine # #11 0x00007ff9ef2fabdd meta_display_new (libmutter-11.so.0 + 0xc9bdd)
machine # #12 0x00007ff9ef3093fc meta_context_start (libmutter-11.so.0 + 0xd83fc)
machine # #13 0x000000000040d915 main (.io.elementary.greeter-compositor-wrapped + 0xd915)
machine # #14 0x00007ff9eeeb2ace __libc_start_call_main (libc.so.6 + 0x23ace)
machine # #15 0x00007ff9eeeb2b89 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x23b89)
machine # #16 0x000000000040d9d5 _start (.io.elementary.greeter-compositor-wrapped + 0xd9d5)
machine # 
machine # Stack trace of thread 1012:
machine # #0  0x00007ff9eef8ed8d syscall (libc.so.6 + 0xffd8d)
machine # #1  0x00007ff9f011c1c0 g_cond_wait (libglib-2.0.so.0 + 0xb81c0)
machine # #2  0x00007ff9f008c07b g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2807b)
machine # #3  0x00007ff9f00ef122 g_thread_pool_spawn_thread (libglib-2.0.so.0 + 0x8b122)
machine # #4  0x00007ff9f00eeadd g_thread_proxy (libglib-2.0.so.0 + 0x8aadd)
machine # #5  0x00007ff9eef14dd4 start_thread (libc.so.6 + 0x85dd4)
machine # #6  0x00007ff9eef969b0 __clone3 (libc.so.6 + 0x1079b0)
machine # 
machine # Stack trace of thread 1013:
machine # #0  0x00007ff9eef8977f __poll (libc.so.6 + 0xfa77f)
machine # #1  0x00007ff9f00c1d87 g_main_context_iterate_unlocked.constprop.0 (libglib-2.0.so.0 + 0x5dd87)
machine # #2  0x00007ff9f00c23bc g_main_context_iteration (libglib-2.0.so.0 + 0x5e3bc)
machine # #3  0x00007ff9f00c2401 glib_worker_main (libglib-2.0.so.0 + 0x5e401)
machine # #4  0x00007ff9f00eeadd g_thread_proxy (libglib-2.0.so.0 + 0x8aadd)
machine # #5  0x00007ff9eef14dd4 start_thread (libc.so.6 + 0x85dd4)
machine # #6  0x00007ff9eef969b0 __clone3 (libc.so.6 + 0x1079b0)
machine # 
machine # Stack trace of thread 1014:
machine # #0  0x00007ff9eef8ed8d syscall (libc.so.6 + 0xffd8d)
machine # #1  0x00007ff9f011c36c g_cond_wait_until (libglib-2.0.so.0 + 0xb836c)
machine # #2  0x00007ff9f008c051 g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x28051)
machine # #3  0x00007ff9f00ef482 g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x8b482)
machine # #4  0x00007ff9f00eeadd g_thread_proxy (libglib-2.0.so.0 + 0x8aadd)
machine # #5  0x00007ff9eef14dd4 start_thread (libc.so.6 + 0x85dd4)
machine # #6  0x00007ff9eef969b0 __clone3 (libc.so.6 + 0x1079b0)
machine # 
machine # Stack trace of thread 1015:
machine # #0  0x00007ff9eef8977f __poll (libc.so.6 + 0xfa77f)
machine # #1  0x00007ff9f00c1d87 g_main_context_iterate_unlocked.constprop.0 (libglib-2.0.so.0 + 0x5dd87)
machine # #2  0x00007ff9f00c25df g_main_loop_run (libglib-2.0.so.0 + 0x5e5df)
machine # #3  0x00007ff9f0332056 gdbus_shared_thread_func (libgio-2.0.so.0 + 0x125056)
machine # #4  0x00007ff9f00eeadd g_thread_proxy (libglib-2.0.so.0 + 0x8aadd)
machine # #5  0x00007ff9eef14dd4 start_thread (libc.so.6 + 0x85dd4)
machine # #6  0x00007ff9eef969b0 __clone3 (libc.so.6 + 0x1079b0)
machine # 
machine # Stack trace of thread 1044:
machine # #0  0x00007ff9eef8977f __poll (libc.so.6 + 0xfa77f)
machine # #1  0x00007ff9f00c1d87 g_main_context_iterate_unlocked.constprop.0 (libglib-2.0.so.0 + 0x5dd87)
machine # #2  0x00007ff9f00c23bc g_main_context_iteration (libglib-2.0.so.0 + 0x5e3bc)
machine # #3  0x00007ff9e6fb289d dconf_gdbus_worker_thread (libdconfsettings.so + 0xb89d)
machine # #4  0x00007ff9f00eeadd g_thread_proxy (libglib-2.0.so.0 + 0x8aadd)
machine # #5  0x00007ff9eef14dd4 start_thread (libc.so.6 + 0x85dd4)
machine # #6  0x00007ff9eef969b0 __clone3 (libc.so.6 + 0x1079b0)
machine # 
machine # Stack trace of thread 1074:
machine # #0  0x00007ff9eef119e6 __futex_abstimed_wait_common (libc.so.6 + 0x829e6)
machine # #1  0x00007ff9eef141d8 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x851d8)
machine # #2  0x00007ff9e489c139 cnd_wait (swrast_dri.so + 0x10f139)
machine # #3  0x00007ff9e48500fb util_queue_thread_func (swrast_dri.so + 0xc30fb)
machine # #4  0x00007ff9e489c077 impl_thrd_routine (swrast_dri.so + 0x10f077)
machine # #5  0x00007ff9eef14dd4 start_thread (libc.so.6 + 0x85dd4)
machine # #6  0x00007ff9eef969b0 __clone3 (libc.so.6 + 0x1079b0)
machine # ELF object binary architecture: AMD x86-64
machine # 
machine # [   20.249948] ModemManager[1138]: <info>  [base-manager] couldn't check support for device '/sys/devices/pci0000:00/0000:00:03.0': not supported by any plugin
machine # [   20.275392] ModemManager[1138]: <info>  [base-manager] couldn't check support for device '/sys/devices/pci0000:00/0000:00:09.0': not supported by any plugin
machine # [   20.279105] systemd[1]: systemd-coredump@0-1151-0.service: Deactivated successfully.
(finished: waiting for Alice Foobar to appear on screen, in 19.48 seconds)
machine: must succeed: XAUTHORITY=/var/lib/lightdm/.Xauthority DISPLAY=:0 xdotool mousemove 512 505 click 1
(finished: must succeed: XAUTHORITY=/var/lib/lightdm/.Xauthority DISPLAY=:0 xdotool mousemove 512 505 click 1, in 0.15 seconds)
machine: must succeed: sleep 2
(finished: must succeed: sleep 2, in 2.07 seconds)
machine: making screenshot /nix/store/dcmzs4v0q9rmvhywqms1767yddjrpdl6-vm-test-run-pantheon/elementary_greeter_lightdm.png
(finished: making screenshot /nix/store/dcmzs4v0q9rmvhywqms1767yddjrpdl6-vm-test-run-pantheon/elementary_greeter_lightdm.png, in 0.12 seconds)
(finished: subtest: Test we can see usernames in elementary-greeter, in 21.81 seconds)
subtest: Login with elementary-greeter
machine: sending keys 'foobar\n'
(finished: sending keys 'foobar\n', in 0.07 seconds)
machine: waiting for the X11 server
machine # [   32.170975] lightdm[1111]: gkr-pam: unable to locate daemon control file
machine # [   32.174397] lightdm[1111]: gkr-pam: stashed password to try later in open session
machine # [   32.211899] systemd[1]: Stopping Session c1 of User lightdm...
machine # [   32.277083] systemd[1]: session-c1.scope: Deactivated successfully.
machine # [   32.279261] systemd[1]: Stopped Session c1 of User lightdm.
machine # [   32.280053] systemd[1]: session-c1.scope: Consumed 3.746s CPU time, no IP traffic.
machine # [   32.284672] systemd-logind[689]: Removed session c1.
machine # [   32.297829] lightdm[1111]: pam_unix(lightdm:session): session opened for user alice(uid=1000) by (uid=0)
machine # [   32.312073] systemd[1]: Created slice Slice /user/1000.
machine # [   32.316909] systemd[1]: Starting User Runtime Directory /run/user/1000...
machine # [   32.331475] systemd-logind[689]: New session 2 of user alice.
machine # [   32.345103] systemd[1]: Finished User Runtime Directory /run/user/1000.
machine # [   32.346758] systemd[1]: Starting User Manager for UID 1000...
machine # [   32.362652] (systemd)[1251]: pam_unix(systemd-user:session): session opened for user alice(uid=1000) by (uid=0)
machine # [   32.611607] systemd[1251]: Queued start job for default target Main User Target.
machine # [   32.631139] systemd[1251]: Created slice User Application Slice.
machine # [   32.632129] systemd[1251]: Reached target Paths.
machine # [   32.633060] systemd[1251]: Reached target Timers.
machine # [   32.633701] systemd[1251]: Starting D-Bus User Message Bus Socket...
machine # [   32.635860] systemd[1251]: Listening on Sound System.
machine # [   32.638063] systemd[1251]: Listening on D-Bus User Message Bus Socket.
machine # [   32.641957] systemd[1251]: Reached target Sockets.
machine # [   32.655429] systemd[1251]: Reached target Basic System.
machine # [   32.659671] systemd[1]: Started User Manager for UID 1000.
machine # [   32.664398] systemd[1]: Started Session 2 of User alice.
machine # [   32.666597] systemd[1251]: Starting Run user-specific NixOS activation...
machine # [   32.667857] systemd[1251]: Finished Run user-specific NixOS activation.
machine # [   32.669798] systemd[1251]: Reached target Main User Target.
machine # [   32.671090] systemd[1251]: Startup finished in 277ms.
machine # [   32.705225] lightdm[1111]: gkr-pam: gnome-keyring-daemon started properly and unlocked keyring
machine # [   32.859116] systemd[1251]: Started Network manager applet.
machine # [   32.860514] systemd[1251]: Reached target Current graphical user session.
machine # [   32.861877] systemd[1251]: Reached target Fake graphical-session target for non-systemd-aware sessions.
machine # [   32.973607] systemd[1251]: Created slice User Core Session Slice.
machine # [   32.980167] systemd[1251]: Starting D-Bus User Message Bus...
machine # [   33.076203] systemd[1251]: Started D-Bus User Message Bus.
machine # [   33.081268] dbus-daemon[1279]: [session uid=1000 pid=1279] Activating via systemd: service name='org.a11y.Bus' unit='at-spi-dbus-bus.service' requested by ':1.1' (uid=1000 pid=1274 comm="/nix/store/hq6r1mp97w9yalbchxfhfk1h1)
machine # [   33.089281] systemd[1251]: Starting Accessibility services bus...
machine # [   33.123566] dbus-daemon[1279]: [session uid=1000 pid=1279] Successfully activated service 'org.a11y.Bus'
machine # [   33.125112] systemd[1251]: Started Accessibility services bus.
machine # [   33.163589] dbus-daemon[1279]: [session uid=1000 pid=1279] Activating via systemd: service name='org.gtk.vfs.Daemon' unit='gvfs-daemon.service' requested by ':1.4' (uid=1000 pid=1274 comm="/nix/store/hq6r1mp97w9yalbchxfhfk1)
machine # [   33.172205] systemd[1251]: Starting Virtual filesystem service...
machine # [   33.221871] dbus-daemon[1279]: [session uid=1000 pid=1279] Successfully activated service 'org.gtk.vfs.Daemon'
machine # [   33.224183] systemd[1251]: Started Virtual filesystem service.
(finished: waiting for the X11 server, in 1.18 seconds)
machine: waiting for file '/home/alice/.Xauthority'
(finished: waiting for file '/home/alice/.Xauthority', in 0.03 seconds)
machine: must succeed: xauth merge /home/alice/.Xauthority
machine # xauth:  file /root/.Xauthority does not exist
(finished: must succeed: xauth merge /home/alice/.Xauthority, in 0.05 seconds)
(finished: subtest: Login with elementary-greeter, in 1.33 seconds)
subtest: Check that logging in has given the user ownership of devices
machine: must succeed: getfacl -p /dev/snd/timer | grep -q alice
machine # [   33.416538] gnome-session[1280]: gnome-session-check-accelerated: GL Helper exited with code 512
(finished: must succeed: getfacl -p /dev/snd/timer | grep -q alice, in 0.06 seconds)
(finished: subtest: Check that logging in has given the user ownership of devices, in 0.06 seconds)
subtest: Check if pantheon session components actually start
machine: waiting for success: pgrep gala
machine # [   33.552429] gnome-session[1330]: libEGL warning: DRI2: failed to authenticate
machine # [   33.644727] gnome-session[1280]: gnome-session-check-accelerated: GLES Helper exited with code 512
machine # [   33.670133] at-spi-bus-launcher[1288]: dbus-daemon[1288]: Activating service name='org.a11y.atspi.Registry' requested by ':1.0' (uid=1000 pid=1274 comm="/nix/store/hq6r1mp97w9yalbchxfhfk1h1qfc7aym-networ" label="kernel")
machine # [   33.704482] at-spi-bus-launcher[1288]: dbus-daemon[1288]: Successfully activated service 'org.a11y.atspi.Registry'
machine # [   33.713686] at-spi-bus-launcher[1367]: SpiRegistry daemon is running with well-known name - org.a11y.atspi.Registry
machine # [   33.884148] default-elementary-dockitems.desktop[1373]: Instantiating default Plank Dockitems...
machine # [   34.011927] gnome-keyring-daemon[1380]: discover_other_daemon: 1
machine # [   34.013654] pantheon-gnome-keyring-pkcs11.desktop[1380]: discover_other_daemon: 1
machine # [   34.020041] gnome-keyring-daemon[1382]: discover_other_daemon: 1
machine # [   34.021902] pantheon-gnome-keyring-secrets.desktop[1382]: discover_other_daemon: 1
machine # [   34.023480] gnome-keyring-daemon[1383]: discover_other_daemon: 1
machine # [   34.024862] pantheon-gnome-keyring-ssh.desktop[1383]: discover_other_daemon: 1SSH_AUTH_SOCK=/run/user/1000/keyring/ssh
machine # [   34.745535] .gsd-rfkill-wra[1392]: Could not disable kernel handling of RFKILL related keys: Function not implemented
machine # [   35.502122] .gsd-usb-protec[1395]: Failed to get screen saver status: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.gnome.ScreenSaver was not provided by any .service files
machine # [   35.680733] dbus-daemon[685]: [system] Activating via systemd: service name='org.freedesktop.locale1' unit='dbus-org.freedesktop.locale1.service' requested by ':1.53' (uid=1000 pid=1405 comm="/nix/store/1gslpi2s1jdr56rm64ak)
machine # [   35.698938] systemd[1]: Starting Locale Service...
machine # [   35.738225] systemd[1251]: Starting Sound Service...
machine # [   36.001186] rtkit-daemon[1118]: Successfully made thread 1511 of process 1511 owned by '1000' high priority at nice level -11.
machine # [   36.009769] rtkit-daemon[1118]: Supervising 1 threads of 1 processes of 1 users.
machine # [   36.104929] rtkit-daemon[1118]: Supervising 1 threads of 1 processes of 1 users.
machine # [   36.118436] dbus-daemon[685]: [system] Successfully activated service 'org.freedesktop.locale1'
machine # [   36.122107] systemd[1]: Started Locale Service.
machine # [   36.158946] rtkit-daemon[1118]: Successfully made thread 1540 of process 1511 owned by '1000' RT at priority 5.
machine # [   36.160923] rtkit-daemon[1118]: Supervising 2 threads of 1 processes of 1 users.
machine # [   36.169283] pulseaudio[1511]: stat('/etc/pulse/default.pa.d'): No such file or directory
machine # [   36.483522] dbus-daemon[1279]: [session uid=1000 pid=1279] Activating via systemd: service name='ca.desrt.dconf' unit='dconf.service' requested by ':1.25' (uid=1000 pid=1405 comm="/nix/store/1gslpi2s1jdr56rm64akh676kvmrjlqw)
machine # [   36.506506] systemd[1251]: Starting User preferences database...
machine # [   36.584267] .gsd-xsettings-[1420]: Failed to get current display configuration state: GDBus.Error:org.freedesktop.DBus.Error.NameHasNoOwner: Name "org.gnome.Mutter.DisplayConfig" does not exist
machine # [   36.665079] systemd[1251]: Started Sound Service.
machine # [   36.670083] dbus-daemon[1279]: [session uid=1000 pid=1279] Successfully activated service 'ca.desrt.dconf'
machine # [   36.672520] systemd[1251]: Started User preferences database.
machine # [   37.039938] .gsd-usb-protec[1395]: Failed to fetch USBGuard parameters: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.usbguard1 was not provided by any .service files
machine # [   37.802373] .gala-wrapped[1590]: Running Mutter(Gala) (using mutter 43.7) as a X11 window and compositing manager
(finished: waiting for success: pgrep gala, in 4.60 seconds)
machine: waiting for a window to appear
machine: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d'
(finished: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d', in 0.04 seconds)
machine # [   38.123861] .gala-wrapped[1590]: Settings schema 'org.gnome.desktop.wm.keybindings' does not contain a key named 'toggle-shaded'
machine # [   38.232481] traps: .gala-wrapped[1590] trap int3 ip:7f4c3eb3ecb7 sp:7ffd462f4ef0 error:0 in libglib-2.0.so.0.7701.0[7f4c3eafb000+97000]
machine # [   38.157974] systemd[1]: Started Process Core Dump (PID 1608/UID 0).
machine # [   38.609156] systemd-coredump[1609]: Process 1590 (.gala-wrapped) of user 1000 dumped core.
machine # 
machine # Module libspa-journal.so without build-id.
machine # Module libspa-support.so without build-id.
machine # Module libpciaccess.so.0 without build-id.
machine # Module libncursesw.so.6 without build-id.
machine # Module libdrm_intel.so.1 without build-id.
machine # Module libdrm_nouveau.so.2 without build-id.
machine # Module libdrm_amdgpu.so.1 without build-id.
machine # Module libelf.so.0 without build-id.
machine # Module libdrm_radeon.so.1 without build-id.
machine # Module libsensors.so.5 without build-id.
machine # Module libXxf86vm.so.1 without build-id.
machine # Module libxcb-glx.so.0 without build-id.
machine # Module libdconfsettings.so without build-id.
machine # Module libxshmfence.so.1 without build-id.
machine # Module libxcb-sync.so.1 without build-id.
machine # Module libxcb-present.so.0 without build-id.
machine # Module libxcb-dri3.so.0 without build-id.
machine # Module libxcb-xfixes.so.0 without build-id.
machine # Module libxcb-dri2.so.0 without build-id.
machine # Module libbrotlicommon.so.1 without build-id.
machine # Module libdatrie.so.1 without build-id.
machine # Module libgpg-error.so.0 without build-id.
machine # Module libevdev.so.2 without build-id.
machine # Module libmtdev.so.1 without build-id.
machine # Module libxcb-xkb.so.1 without build-id.
machine # Module libxcb-util.so.1 without build-id.
machine # Module libGLX.so.0 without build-id.
machine # Module libXdmcp.so.6 without build-id.
machine # Module libGLdispatch.so.0 without build-id.
machine # Module libxml2.so.2 without build-id.
machine # Module libdbus-1.so.3 without build-id.
machine # Module libatspi.so.0 without build-id.
machine # Module libexpat.so.1 without build-id.
machine # Module libbrotlidec.so.1 without build-id.
machine # Module libbz2.so.1 without build-id.
machine # Module libgraphite2.so.3 without build-id.
machine # Module libthai.so.0 without build-id.
machine # Module libpcre.so.1 without build-id.
machine # Module libogg.so.0 without build-id.
machine # Module libvorbis.so.0 without build-id.
machine # Module liblz4.so.1 without build-id.
machine # Module libzstd.so.1 without build-id.
machine # Module liblzma.so.5 without build-id.
machine # Module libgcrypt.so.20 without build-id.
machine # Module libcap.so.2 without build-id.
machine # Module libgcc_s.so.1 without build-id.
machine # Module libstdc++.so.6 without build-id.
machine # Module libexiv2.so.27 without build-id.
machine # Module libseccomp.so.2 without build-id.
machine # Module libxkbregistry.so.0 without build-id.
machine # Module libGLESv2.so.2 without build-id.
machine # Module libjson-glib-1.0.so.0 without build-id.
machine # Module libinput.so.10 without build-id.
machine # Module libdrm.so.2 without build-id.
machine # Module libSM.so.6 without build-id.
machine # Module libXau.so.6 without build-id.
machine # Module libxcb-res.so.0 without build-id.
machine # Module libxcb-randr.so.0 without build-id.
machine # Module libX11-xcb.so.1 without build-id.
machine # Module libxkbcommon-x11.so.0 without build-id.
machine # Module libxkbfile.so.1 without build-id.
machine # Module libICE.so.6 without build-id.
machine # Module libpipewire-0.3.so.0 without build-id.
machine # Module libstartup-notification-1.so.0 without build-id.
machine # Module libudev.so.1 without build-id.
machine # Module libgudev-1.0.so.0 without build-id.
machine # Module liblcms2.so.2 without build-id.
machine # Module libcolord.so.2 without build-id.
machine # Module libwacom.so.9 without build-id.
machine # Module libXtst.so.6 without build-id.
machine # Module libjpeg.so.62 without build-id.
machine # Module libGL.so.1 without build-id.
machine # Module libXrender.so.1 without build-id.
machine # Module libxcb-render.so.0 without build-id.
machine # Module libxcb.so.1 without build-id.
machine # Module libxcb-shm.so.0 without build-id.
machine # Module libpng16.so.16 without build-id.
machine # Module libEGL.so.1 without build-id.
machine # Module libfreetype.so.6 without build-id.
machine # Module libXinerama.so.1 without build-id.
machine # Module libXrandr.so.2 without build-id.
machine # Module libXcomposite.so.1 without build-id.
machine # Module libXdamage.so.1 without build-id.
machine # Module libXcursor.so.1 without build-id.
machine # Module libXext.so.6 without build-id.
machine # Module libxkbcommon.so.0 without build-id.
machine # Module libtracker-sparql-3.0.so.0 without build-id.
machine # Module libatk-bridge-2.0.so.0 without build-id.
machine # Module libX11.so.6 without build-id.
machine # Module libXi.so.6 without build-id.
machine # Module libepoxy.so.0 without build-id.
machine # Module libatk-1.0.so.0 without build-id.
machine # Module libfribidi.so.0 without build-id.
machine # Module libfontconfig.so.1 without build-id.
machine # Module libpangoft2-1.0.so.0 without build-id.
machine # Module libharfbuzz.so.0 without build-id.
machine # Module libpango-1.0.so.0 without build-id.
machine # Module libpangocairo-1.0.so.0 without build-id.
machine # Module libselinux.so.1 without build-id.
machine # Module libz.so.1 without build-id.
machine # Module libffi.so.8 without build-id.
machine # Module libpcre2-8.so.0 without build-id.
machine # Module libltdl.so.7 without build-id.
machine # Module libvorbisfile.so.3 without build-id.
machine # Module libsystemd.so.0 without build-id.
machine # Module libgexiv2.so.2 without build-id.
machine # Module libgranite.so.6 without build-id.
machine # Module libgraphene-1.0.so.0 without build-id.
machine # Module libXfixes.so.3 without build-id.
machine # Module libgee-0.8.so.2 without build-id.
machine # Module libcanberra.so.0 without build-id.
machine # Module libgala.so.0 without build-id.
machine # Module .gala-wrapped without build-id.
machine # Stack trace of thread 1590:
machine # #0  0x00007f4c3eb3ecb7 g_log_structured_array (libglib-2.0.so.0 + 0x65cb7)
machine # #1  0x00007f4c3eb3f10e g_log_default_handler (libglib-2.0.so.0 + 0x6610e)
machine # #2  0x00007f4c3eb3f378 g_logv (libglib-2.0.so.0 + 0x66378)
machine # #3  0x00007f4c3eb3f62f g_log (libglib-2.0.so.0 + 0x6662f)
machine # #4  0x00007f4c3e986f09 g_settings_schema_get_value (libgio-2.0.so.0 + 0xfcf09)
machine # #5  0x00007f4c3e987563 g_settings_schema_key_init (libgio-2.0.so.0 + 0xfd563)
machine # #6  0x00007f4c3e98b553 g_settings_get_value (libgio-2.0.so.0 + 0x101553)
machine # #7  0x00007f4c3e98c6eb g_settings_get_strv (libgio-2.0.so.0 + 0x1026eb)
machine # #8  0x00007f4c3dbe53e7 meta_prefs_add_keybinding (libmutter-11.so.0 + 0xe23e7)
machine # #9  0x00007f4c3dbd3cec add_keybinding_internal.constprop.0 (libmutter-11.so.0 + 0xd0cec)
machine # #10 0x00007f4c3dbd7b7a meta_display_init_keys (libmutter-11.so.0 + 0xd4b7a)
machine # #11 0x00007f4c3dbccbdd meta_display_new (libmutter-11.so.0 + 0xc9bdd)
machine # #12 0x00007f4c3dbdb3fc meta_context_start (libmutter-11.so.0 + 0xd83fc)
machine # #13 0x000000000042d456 gala_main (.gala-wrapped + 0x2d456)
machine # #14 0x00007f4c3d48face __libc_start_call_main (libc.so.6 + 0x23ace)
machine # #15 0x00007f4c3d48fb89 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x23b89)
machine # #16 0x0000000000421925 _start (.gala-wrapped + 0x21925)
machine # 
machine # Stack trace of thread 1592:
machine # #0  0x00007f4c3d56bd8d syscall (libc.so.6 + 0xffd8d)
machine # #1  0x00007f4c3eb911c0 g_cond_wait (libglib-2.0.so.0 + 0xb81c0)
machine # #2  0x00007f4c3eb0107b g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2807b)
machine # #3  0x00007f4c3eb64122 g_thread_pool_spawn_thread (libglib-2.0.so.0 + 0x8b122)
machine # #4  0x00007f4c3eb63add g_thread_proxy (libglib-2.0.so.0 + 0x8aadd)
machine # #5  0x00007f4c3d4f1dd4 start_thread (libc.so.6 + 0x85dd4)
machine # #6  0x00007f4c3d5739b0 __clone3 (libc.so.6 + 0x1079b0)
machine # 
machine # Stack trace of thread 1593:
machine # #0  0x00007f4c3d56677f __poll (libc.so.6 + 0xfa77f)
machine # #1  0x00007f4c3eb36d87 g_main_context_iterate_unlocked.constprop.0 (libglib-2.0.so.0 + 0x5dd87)
machine # #2  0x00007f4c3eb373bc g_main_context_iteration (libglib-2.0.so.0 + 0x5e3bc)
machine # #3  0x00007f4c3eb37401 glib_worker_main (libglib-2.0.so.0 + 0x5e401)
machine # #4  0x00007f4c3eb63add g_thread_proxy (libglib-2.0.so.0 + 0x8aadd)
machine # #5  0x00007f4c3d4f1dd4 start_thread (libc.so.6 + 0x85dd4)
machine # #6  0x00007f4c3d5739b0 __clone3 (libc.so.6 + 0x1079b0)
machine # 
machine # Stack trace of thread 1594:
machine # #0  0x00007f4c3d56bd8d syscall (libc.so.6 + 0xffd8d)
machine # #1  0x00007f4c3eb9136c g_cond_wait_until (libglib-2.0.so.0 + 0xb836c)
machine # #2  0x00007f4c3eb01051 g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x28051)
machine # #3  0x00007f4c3eb64482 g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x8b482)
machine # #4  0x00007f4c3eb63add g_thread_proxy (libglib-2.0.so.0 + 0x8aadd)
machine # #5  0x00007f4c3d4f1dd4 start_thread (libc.so.6 + 0x85dd4)
machine # #6  0x00007f4c3d5739b0 __clone3 (libc.so.6 + 0x1079b0)
machine # 
machine # Stack trace of thread 1595:
machine # #0  0x00007f4c3d56677f __poll (libc.so.6 + 0xfa77f)
machine # #1  0x00007f4c3eb36d87 g_main_context_iterate_unlocked.constprop.0 (libglib-2.0.so.0 + 0x5dd87)
machine # #2  0x00007f4c3eb375df g_main_loop_run (libglib-2.0.so.0 + 0x5e5df)
machine # #3  0x00007f4c3e9af056 gdbus_shared_thread_func (libgio-2.0.so.0 + 0x125056)
machine # #4  0x00007f4c3eb63add g_thread_proxy (libglib-2.0.so.0 + 0x8aadd)
machine # #5  0x00007f4c3d4f1dd4 start_thread (libc.so.6 + 0x85dd4)
machine # #6  0x00007f4c3d5739b0 __clone3 (libc.so.6 + 0x1079b0)
machine # 
machine # Stack trace of thread 1596:
machine # #0  0x00007f4c3d56677f __poll (libc.so.6 + 0xfa77f)
machine # #1  0x00007f4c3eb36d87 g_main_context_iterate_unlocked.constprop.0 (libglib-2.0.so.0 + 0x5dd87)
machine # #2  0x00007f4c3eb373bc g_main_context_iteration (libglib-2.0.so.0 + 0x5e3bc)
machine # #3  0x00007f4c3918f89d dconf_gdbus_worker_thread (libdconfsettings.so + 0xb89d)
machine # #4  0x00007f4c3eb63add g_thread_proxy (libglib-2.0.so.0 + 0x8aadd)
machine # #5  0x00007f4c3d4f1dd4 start_thread (libc.so.6 + 0x85dd4)
machine # #6  0x00007f4c3d5739b0 __clone3 (libc.so.6 + 0x1079b0)
machine # 
machine # Stack trace of thread 1606:
machine # #0  0x00007f4c3d4ee9e6 __futex_abstimed_wait_common (libc.so.6 + 0x829e6)
machine # #1  0x00007f4c3d4f11d8 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x851d8)
machine # #2  0x00007f4c22199139 cnd_wait (swrast_dri.so + 0x10f139)
machine # #3  0x00007f4c2214d0fb util_queue_thread_func (swrast_dri.so + 0xc30fb)
machine # #4  0x00007f4c22199077 impl_thrd_routine (swrast_dri.so + 0x10f077)
machine # #5  0x00007f4c3d4f1dd4 start_thread (libc.so.6 + 0x85dd4)
machine # #6  0x00007f4c3d5739b0 __clone3 (libc.so.6 + 0x1079b0)
machine # 
machine # Stack trace of thread 1607:
machine # #0  0x00007f4c3d57399d __clone3 (libc.so.6 + 0x10799d)
machine # #1  0x00000000010eaaf0 n/a (n/a + 0x0)
machine # ELF object binary architecture: AMD x86-64
machine # 
machine # [   38.736977] systemd[1]: systemd-coredump@1-1608-0.service: Deactivated successfully.
machine # [   38.750547] gnome-session[1265]: gnome-session-binary[1265]: WARNING: Application 'gala.desktop' killed by signal 5
machine # [   38.759226] gnome-session-binary[1265]: WARNING: Application 'gala.desktop' killed by signal 5
machine # [   38.864419] .gala-wrapped[1616]: Running Mutter(Gala) (using mutter 43.7) as a X11 window and compositing manager
machine: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d'
(finished: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d', in 0.04 seconds)
machine # [   39.228503] .gala-wrapped[1616]: Settings schema 'org.gnome.desktop.wm.keybindings' does not contain a key named 'toggle-shaded'
machine # [   39.337139] traps: .gala-wrapped[1616] trap int3 ip:7f9c9ae43cb7 sp:7ffdd0004860 error:0 in libglib-2.0.so.0.7701.0[7f9c9ae00000+97000]
machine # [   39.266220] systemd[1]: Started Process Core Dump (PID 1630/UID 0).
machine # [   39.687341] systemd-coredump[1631]: Process 1616 (.gala-wrapped) of user 1000 dumped core.
machine # 
machine # Module libspa-journal.so without build-id.
machine # Module libspa-support.so without build-id.
machine # Module libpciaccess.so.0 without build-id.
machine # Module libncursesw.so.6 without build-id.
machine # Module libdrm_intel.so.1 without build-id.
machine # Module libdrm_nouveau.so.2 without build-id.
machine # Module libdrm_amdgpu.so.1 without build-id.
machine # Module libelf.so.0 without build-id.
machine # Module libdrm_radeon.so.1 without build-id.
machine # Module libsensors.so.5 without build-id.
machine # Module libXxf86vm.so.1 without build-id.
machine # Module libxcb-glx.so.0 without build-id.
machine # Module libdconfsettings.so without build-id.
machine # Module libxshmfence.so.1 without build-id.
machine # Module libxcb-sync.so.1 without build-id.
machine # Module libxcb-present.so.0 without build-id.
machine # Module libxcb-dri3.so.0 without build-id.
machine # Module libxcb-xfixes.so.0 without build-id.
machine # Module libxcb-dri2.so.0 without build-id.
machine # Module libbrotlicommon.so.1 without build-id.
machine # Module libdatrie.so.1 without build-id.
machine # Module libgpg-error.so.0 without build-id.
machine # Module libevdev.so.2 without build-id.
machine # Module libmtdev.so.1 without build-id.
machine # Module libxcb-xkb.so.1 without build-id.
machine # Module libxcb-util.so.1 without build-id.
machine # Module libGLX.so.0 without build-id.
machine # Module libXdmcp.so.6 without build-id.
machine # Module libGLdispatch.so.0 without build-id.
machine # Module libxml2.so.2 without build-id.
machine # Module libdbus-1.so.3 without build-id.
machine # Module libatspi.so.0 without build-id.
machine # Module libexpat.so.1 without build-id.
machine # Module libbrotlidec.so.1 without build-id.
machine # Module libbz2.so.1 without build-id.
machine # Module libgraphite2.so.3 without build-id.
machine # Module libthai.so.0 without build-id.
machine # Module libpcre.so.1 without build-id.
machine # Module libogg.so.0 without build-id.
machine # Module libvorbis.so.0 without build-id.
machine # Module liblz4.so.1 without build-id.
machine # Module libzstd.so.1 without build-id.
machine # Module liblzma.so.5 without build-id.
machine # Module libgcrypt.so.20 without build-id.
machine # Module libcap.so.2 without build-id.
machine # Module libgcc_s.so.1 without build-id.
machine # Module libstdc++.so.6 without build-id.
machine # Module libexiv2.so.27 without build-id.
machine # Module libseccomp.so.2 without build-id.
machine # Module libxkbregistry.so.0 without build-id.
machine # Module libGLESv2.so.2 without build-id.
machine # Module libjson-glib-1.0.so.0 without build-id.
machine # Module libinput.so.10 without build-id.
machine # Module libdrm.so.2 without build-id.
machine # Module libSM.so.6 without build-id.
machine # Module libXau.so.6 without build-id.
machine # Module libxcb-res.so.0 without build-id.
machine # Module libxcb-randr.so.0 without build-id.
machine # Module libX11-xcb.so.1 without build-id.
machine # Module libxkbcommon-x11.so.0 without build-id.
machine # Module libxkbfile.so.1 without build-id.
machine # Module libICE.so.6 without build-id.
machine # Module libpipewire-0.3.so.0 without build-id.
machine # Module libstartup-notification-1.so.0 without build-id.
machine # Module libudev.so.1 without build-id.
machine # Module libgudev-1.0.so.0 without build-id.
machine # Module liblcms2.so.2 without build-id.
machine # Module libcolord.so.2 without build-id.
machine # Module libwacom.so.9 without build-id.
machine # Module libXtst.so.6 without build-id.
machine # Module libjpeg.so.62 without build-id.
machine # Module libGL.so.1 without build-id.
machine # Module libXrender.so.1 without build-id.
machine # Module libxcb-render.so.0 without build-id.
machine # Module libxcb.so.1 without build-id.
machine # Module libxcb-shm.so.0 without build-id.
machine # Module libpng16.so.16 without build-id.
machine # Module libEGL.so.1 without build-id.
machine # Module libfreetype.so.6 without build-id.
machine # Module libXinerama.so.1 without build-id.
machine # Module libXrandr.so.2 without build-id.
machine # Module libXcomposite.so.1 without build-id.
machine # Module libXdamage.so.1 without build-id.
machine # Module libXcursor.so.1 without build-id.
machine # Module libXext.so.6 without build-id.
machine # Module libxkbcommon.so.0 without build-id.
machine # Module libtracker-sparql-3.0.so.0 without build-id.
machine # Module libatk-bridge-2.0.so.0 without build-id.
machine # Module libX11.so.6 without build-id.
machine # Module libXi.so.6 without build-id.
machine # Module libepoxy.so.0 without build-id.
machine # Module libatk-1.0.so.0 without build-id.
machine # Module libfribidi.so.0 without build-id.
machine # Module libfontconfig.so.1 without build-id.
machine # Module libpangoft2-1.0.so.0 without build-id.
machine # Module libharfbuzz.so.0 without build-id.
machine # Module libpango-1.0.so.0 without build-id.
machine # Module libpangocairo-1.0.so.0 without build-id.
machine # Module libselinux.so.1 without build-id.
machine # Module libz.so.1 without build-id.
machine # Module libffi.so.8 without build-id.
machine # Module libpcre2-8.so.0 without build-id.
machine # Module libltdl.so.7 without build-id.
machine # Module libvorbisfile.so.3 without build-id.
machine # Module libsystemd.so.0 without build-id.
machine # Module libgexiv2.so.2 without build-id.
machine # Module libgranite.so.6 without build-id.
machine # Module libgraphene-1.0.so.0 without build-id.
machine # Module libXfixes.so.3 without build-id.
machine # Module libgee-0.8.so.2 without build-id.
machine # Module libcanberra.so.0 without build-id.
machine # Module libgala.so.0 without build-id.
machine # Module .gala-wrapped without build-id.
machine # Stack trace of thread 1616:
machine # #0  0x00007f9c9ae43cb7 g_log_structured_array (libglib-2.0.so.0 + 0x65cb7)
machine # #1  0x00007f9c9ae4410e g_log_default_handler (libglib-2.0.so.0 + 0x6610e)
machine # #2  0x00007f9c9ae44378 g_logv (libglib-2.0.so.0 + 0x66378)
machine # #3  0x00007f9c9ae4462f g_log (libglib-2.0.so.0 + 0x6662f)
machine # #4  0x00007f9c9ac8bf09 g_settings_schema_get_value (libgio-2.0.so.0 + 0xfcf09)
machine # #5  0x00007f9c9ac8c563 g_settings_schema_key_init (libgio-2.0.so.0 + 0xfd563)
machine # #6  0x00007f9c9ac90553 g_settings_get_value (libgio-2.0.so.0 + 0x101553)
machine # #7  0x00007f9c9ac916eb g_settings_get_strv (libgio-2.0.so.0 + 0x1026eb)
machine # #8  0x00007f9c99eea3e7 meta_prefs_add_keybinding (libmutter-11.so.0 + 0xe23e7)
machine # #9  0x00007f9c99ed8cec add_keybinding_internal.constprop.0 (libmutter-11.so.0 + 0xd0cec)
machine # #10 0x00007f9c99edcb7a meta_display_init_keys (libmutter-11.so.0 + 0xd4b7a)
machine # #11 0x00007f9c99ed1bdd meta_display_new (libmutter-11.so.0 + 0xc9bdd)
machine # #12 0x00007f9c99ee03fc meta_context_start (libmutter-11.so.0 + 0xd83fc)
machine # #13 0x000000000042d456 gala_main (.gala-wrapped + 0x2d456)
machine # #14 0x00007f9c99794ace __libc_start_call_main (libc.so.6 + 0x23ace)
machine # #15 0x00007f9c99794b89 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x23b89)
machine # #16 0x0000000000421925 _start (.gala-wrapped + 0x21925)
machine # 
machine # Stack trace of thread 1618:
machine # #0  0x00007f9c99870d8d syscall (libc.so.6 + 0xffd8d)
machine # #1  0x00007f9c9ae961c0 g_cond_wait (libglib-2.0.so.0 + 0xb81c0)
machine # #2  0x00007f9c9ae0607b g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2807b)
machine # #3  0x00007f9c9ae69122 g_thread_pool_spawn_thread (libglib-2.0.so.0 + 0x8b122)
machine # #4  0x00007f9c9ae68add g_thread_proxy (libglib-2.0.so.0 + 0x8aadd)
machine # #5  0x00007f9c997f6dd4 start_thread (libc.so.6 + 0x85dd4)
machine # #6  0x00007f9c998789b0 __clone3 (libc.so.6 + 0x1079b0)
machine # 
machine # Stack trace of thread 1619:
machine # #0  0x00007f9c9986b77f __poll (libc.so.6 + 0xfa77f)
machine # #1  0x00007f9c9ae3bd87 g_main_context_iterate_unlocked.constprop.0 (libglib-2.0.so.0 + 0x5dd87)
machine # #2  0x00007f9c9ae3c3bc g_main_context_iteration (libglib-2.0.so.0 + 0x5e3bc)
machine # #3  0x00007f9c9ae3c401 glib_worker_main (libglib-2.0.so.0 + 0x5e401)
machine # #4  0x00007f9c9ae68add g_thread_proxy (libglib-2.0.so.0 + 0x8aadd)
machine # #5  0x00007f9c997f6dd4 start_thread (libc.so.6 + 0x85dd4)
machine # #6  0x00007f9c998789b0 __clone3 (libc.so.6 + 0x1079b0)
machine # 
machine # Stack trace of thread 1620:
machine # #0  0x00007f9c99870d8d syscall (libc.so.6 + 0xffd8d)
machine # #1  0x00007f9c9ae9636c g_cond_wait_until (libglib-2.0.so.0 + 0xb836c)
machine # #2  0x00007f9c9ae06051 g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x28051)
machine # #3  0x00007f9c9ae69482 g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x8b482)
machine # #4  0x00007f9c9ae68add g_thread_proxy (libglib-2.0.so.0 + 0x8aadd)
machine # #5  0x00007f9c997f6dd4 start_thread (libc.so.6 + 0x85dd4)
machine # #6  0x00007f9c998789b0 __clone3 (libc.so.6 + 0x1079b0)
machine # 
machine # Stack trace of thread 1621:
machine # #0  0x00007f9c9986b77f __poll (libc.so.6 + 0xfa77f)
machine # #1  0x00007f9c9ae3bd87 g_main_context_iterate_unlocked.constprop.0 (libglib-2.0.so.0 + 0x5dd87)
machine # #2  0x00007f9c9ae3c5df g_main_loop_run (libglib-2.0.so.0 + 0x5e5df)
machine # #3  0x00007f9c9acb4056 gdbus_shared_thread_func (libgio-2.0.so.0 + 0x125056)
machine # #4  0x00007f9c9ae68add g_thread_proxy (libglib-2.0.so.0 + 0x8aadd)
machine # #5  0x00007f9c997f6dd4 start_thread (libc.so.6 + 0x85dd4)
machine # #6  0x00007f9c998789b0 __clone3 (libc.so.6 + 0x1079b0)
machine # 
machine # Stack trace of thread 1627:
machine # #0  0x00007f9c9986b77f __poll (libc.so.6 + 0xfa77f)
machine # #1  0x00007f9c9ae3bd87 g_main_context_iterate_unlocked.constprop.0 (libglib-2.0.so.0 + 0x5dd87)
machine # #2  0x00007f9c9ae3c3bc g_main_context_iteration (libglib-2.0.so.0 + 0x5e3bc)
machine # #3  0x00007f9c9549489d dconf_gdbus_worker_thread (libdconfsettings.so + 0xb89d)
machine # #4  0x00007f9c9ae68add g_thread_proxy (libglib-2.0.so.0 + 0x8aadd)
machine # #5  0x00007f9c997f6dd4 start_thread (libc.so.6 + 0x85dd4)
machine # #6  0x00007f9c998789b0 __clone3 (libc.so.6 + 0x1079b0)
machine # 
machine # Stack trace of thread 1628:
machine # #0  0x00007f9c997f39e6 __futex_abstimed_wait_common (libc.so.6 + 0x829e6)
machine # #1  0x00007f9c997f61d8 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x851d8)
machine # #2  0x00007f9c7e199139 cnd_wait (swrast_dri.so + 0x10f139)
machine # #3  0x00007f9c7e14d0fb util_queue_thread_func (swrast_dri.so + 0xc30fb)
machine # #4  0x00007f9c7e199077 impl_thrd_routine (swrast_dri.so + 0x10f077)
machine # #5  0x00007f9c997f6dd4 start_thread (libc.so.6 + 0x85dd4)
machine # #6  0x00007f9c998789b0 __clone3 (libc.so.6 + 0x1079b0)
machine # 
machine # Stack trace of thread 1629:
machine # #0  0x00007f9c9987899d __clone3 (libc.so.6 + 0x10799d)
machine # #1  0x0000000001b6f1c0 n/a (n/a + 0x0)
machine # ELF object binary architecture: AMD x86-64
machine # 
machine # [   39.844412] systemd[1]: systemd-coredump@2-1630-0.service: Deactivated successfully.
machine # [   39.852199] gnome-session[1265]: gnome-session-binary[1265]: WARNING: Application 'gala.desktop' killed by signal 5
machine # [   39.858067] gnome-session[1265]: gnome-session-binary[1265]: WARNING: App 'gala.desktop' respawning too quickly
machine # [   39.861189] gnome-session-binary[1265]: Unrecoverable failure in required component gala.desktop
machine # [   39.867218] gnome-session-binary[1265]: WARNING: Application 'gala.desktop' killed by signal 5
machine # [   39.870458] gnome-session-binary[1265]: WARNING: App 'gala.desktop' respawning too quickly
machine: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d'
(finished: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d', in 0.05 seconds)
machine # [   40.228521] dbus-daemon[1279]: [session uid=1000 pid=1279] Activating via systemd: service name='org.bluez.obex' unit='dbus-org.bluez.obex.service' requested by ':1.36' (uid=1000 pid=1641 comm="/run/current-system/sw/bin/io)
machine # [   40.239729] systemd[1251]: Starting Bluetooth OBEX service...
machine # [   40.258307] obexd[1661]: OBEX daemon 5.66
machine # [   40.262329] dbus-daemon[1279]: [session uid=1000 pid=1279] Successfully activated service 'org.bluez.obex'
machine # [   40.264101] systemd[1251]: Started Bluetooth OBEX service.
machine # [   40.342494] dbus-daemon[1279]: [session uid=1000 pid=1279] Activating via systemd: service name='org.freedesktop.portal.Desktop' unit='xdg-desktop-portal.service' requested by ':1.37' (uid=1000 pid=1639 comm="/run/current-s)
machine # [   40.352273] systemd[1251]: Starting Portal service...
machine # [   40.419282] dbus-daemon[685]: [system] Failed to activate service 'org.bluez': timed out (service_start_timeout=25000ms)
machine # [   40.421266] pulseaudio[1511]: GetManagedObjects() failed: org.freedesktop.DBus.Error.TimedOut: Failed to activate service 'org.bluez': timed out (service_start_timeout=25000ms)
machine # [   40.450425] dbus-daemon[1279]: [session uid=1000 pid=1279] Activating via systemd: service name='org.freedesktop.portal.Documents' unit='xdg-document-portal.service' requested by ':1.39' (uid=1000 pid=1663 comm="/nix/store/)
machine # [   40.466551] systemd[1251]: Starting flatpak document portal service...
machine # [   40.505612] dbus-daemon[1279]: [session uid=1000 pid=1279] Activating via systemd: service name='org.freedesktop.impl.portal.PermissionStore' unit='xdg-permission-store.service' requested by ':1.40' (uid=1000 pid=1675 comm=)
machine # [   40.525243] systemd[1251]: Starting sandboxed app permission store...
machine # [   40.557959] dbus-daemon[1279]: [session uid=1000 pid=1279] Successfully activated service 'org.freedesktop.impl.portal.PermissionStore'
machine # [   40.560748] systemd[1251]: Started sandboxed app permission store.
machine # [   40.569294] dbus-daemon[1279]: [session uid=1000 pid=1279] Successfully activated service 'org.freedesktop.portal.Documents'
machine # [   40.572315] systemd[1251]: Started flatpak document portal service.
machine # [   40.724294] rtkit-daemon[1118]: Supervising 2 threads of 1 processes of 1 users.
machine # [   40.726120] rtkit-daemon[1118]: Supervising 2 threads of 1 processes of 1 users.
machine # [   40.728339] rtkit-daemon[1118]: Supervising 2 threads of 1 processes of 1 users.
machine # [   40.733902] dbus-daemon[1279]: [session uid=1000 pid=1279] Activating via systemd: service name='org.freedesktop.impl.portal.desktop.elementary.settings-daemon' unit='io.elementary.settings-daemon.xdg-desktop-portal.service)
machine # [   40.746068] systemd[1251]: Starting Portal service (Pantheon Settings Daemon)...
machine # [   40.774730] .io.elementary.[1641]: ((../src/libnm-client-impl/nm-device.c:1142)): assertion '<dropped>' failed
machine # [   40.781223] .io.elementary.[1641]: ((../src/libnm-client-impl/nm-device.c:1142)): assertion '<dropped>' failed
machine # [   40.796868] .io.elementary.[1641]: ((../src/libnm-client-impl/nm-device.c:1142)): assertion '<dropped>' failed
machine # [   40.811808] .io.elementary.[1641]: ((../src/libnm-client-impl/nm-device.c:1142)): assertion '<dropped>' failed
machine # [   40.820856] .io.elementary.[1641]: ((../src/libnm-client-impl/nm-device.c:1142)): assertion '<dropped>' failed
machine # [   40.837353] .io.elementary.[1641]: ((../src/libnm-client-impl/nm-device.c:1142)): assertion '<dropped>' failed
machine # [   40.851356] dbus-daemon[1279]: [session uid=1000 pid=1279] Successfully activated service 'org.freedesktop.impl.portal.desktop.elementary.settings-daemon'
machine # [   40.856322] systemd[1251]: Started Portal service (Pantheon Settings Daemon).
machine # [   40.860458] dbus-daemon[1279]: [session uid=1000 pid=1279] Activating via systemd: service name='org.freedesktop.impl.portal.desktop.gtk' unit='xdg-desktop-portal-gtk.service' requested by ':1.39' (uid=1000 pid=1663 comm="/)
machine # [   40.867103] systemd[1251]: Starting Portal service (GTK/GNOME implementation)...
machine: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d'
(finished: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d', in 0.05 seconds)
machine # [   41.358741] dbus-daemon[1279]: [session uid=1000 pid=1279] Successfully activated service 'org.freedesktop.impl.portal.desktop.gtk'
machine # [   41.361746] systemd[1251]: Started Portal service (GTK/GNOME implementation).
machine # [   41.367718] dbus-daemon[1279]: [session uid=1000 pid=1279] Activating via systemd: service name='org.freedesktop.impl.portal.desktop.elementary.files' unit='io.elementary.files.xdg-desktop-portal.service' requested by ':1.3)
machine # [   41.376340] systemd[1251]: Starting Portal service (Pantheon Files)...
machine # [   41.502900] dbus-daemon[1279]: [session uid=1000 pid=1279] Successfully activated service 'org.freedesktop.impl.portal.desktop.elementary.files'
machine # [   41.505214] systemd[1251]: Started Portal service (Pantheon Files).
machine # [   41.509316] dbus-daemon[1279]: [session uid=1000 pid=1279] Activating via systemd: service name='org.freedesktop.impl.portal.desktop.pantheon' unit='xdg-desktop-portal-pantheon.service' requested by ':1.39' (uid=1000 pid=16)
machine # [   41.518512] systemd[1251]: Starting Portal service (Pantheon implementation)...
machine # [   41.670180] xdg-desktop-portal-pantheon[1733]: /nix/store/x3j32dfcrnbznzdsm96akry5yag5xdlj-gtk4-4.12.0/lib/gtk-4.0/4.0.0/printbackends/libprintbackend-cups.so: undefined symbol: gtk_printer_option_set
machine # [   41.672554] xdg-desktop-portal-pantheon[1733]: Failed to load module: /nix/store/x3j32dfcrnbznzdsm96akry5yag5xdlj-gtk4-4.12.0/lib/gtk-4.0/4.0.0/printbackends/libprintbackend-cups.so
machine # [   41.676514] xdg-desktop-portal-pantheon[1733]: /nix/store/x3j32dfcrnbznzdsm96akry5yag5xdlj-gtk4-4.12.0/lib/gtk-4.0/4.0.0/printbackends/libprintbackend-file.so: undefined symbol: gtk_printer_option_set
machine # [   41.678917] xdg-desktop-portal-pantheon[1733]: Failed to load module: /nix/store/x3j32dfcrnbznzdsm96akry5yag5xdlj-gtk4-4.12.0/lib/gtk-4.0/4.0.0/printbackends/libprintbackend-file.so
machine # [   41.721582] xdg-desktop-portal-pantheon[1733]: libEGL warning: DRI2: failed to authenticate
machine # [   41.899769] dbus-daemon[1279]: [session uid=1000 pid=1279] Successfully activated service 'org.freedesktop.impl.portal.desktop.pantheon'
machine # [   41.903264] systemd[1251]: Started Portal service (Pantheon implementation).
machine # [   41.953341] .xdg-desktop-po[1663]: Failed connect to PipeWire: Couldn't connect to PipeWire
machine # [   41.961893] dbus-daemon[1279]: [session uid=1000 pid=1279] Successfully activated service 'org.freedesktop.portal.Desktop'
machine # [   41.966392] systemd[1251]: Started Portal service.
machine # [   41.994348] dbus-daemon[685]: [system] Activating via systemd: service name='net.hadess.PowerProfiles' unit='power-profiles-daemon.service' requested by ':1.63' (uid=1000 pid=1663 comm="/nix/store/3vwf161ckj4s2nbc9ncmi80393)
machine # [   42.013339] systemd[1]: Starting Power Profiles daemon...
machine # [   42.084138] dbus-daemon[685]: [system] Successfully activated service 'net.hadess.PowerProfiles'
machine # [   42.091483] systemd[1]: Started Power Profiles daemon.
machine # [   42.158633] .io.elementary.[1641]: Manager.vala:64: Error calling StartServiceByName for org.bluez: Failed to activate service 'org.bluez': timed out (service_start_timeout=25000ms)
machine: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d'
(finished: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d', in 0.04 seconds)
machine # [   42.405355] dbus-daemon[1279]: [session uid=1000 pid=1279] Connection :1.43 (uid=1000 pid=1641 comm="/run/current-system/sw/bin/io.elementary.wingpanel" label="kernel") became a monitor.
machine # [   42.408382] dbus-daemon[1279]: [session uid=1000 pid=1279] Activating via systemd: service name='org.ayatana.bamf' unit='bamfdaemon.service' requested by ':1.37' (uid=1000 pid=1639 comm="/run/current-system/sw/bin/plank" la)
machine # [   42.421540] systemd[1251]: Starting BAMF Application Matcher Framework...
machine # [   42.542841] systemd[1]: Stopping User Manager for UID 78...
machine # [   42.561742] systemd[975]: Activating special unit Exit the Session...
machine # [   42.583746] gvfsd[996]: A connection to the bus can't be made
machine # [   42.600171] systemd[975]: Stopped target Main User Target.
machine # [   42.607950] obexd[1073]: Terminating
machine # [   42.611287] systemd[975]: Stopping Accessibility services bus...
machine # [   42.614347] systemd[975]: Stopping D-Bus User Message Bus...
machine # [   42.616353] systemd[975]: Stopping User preferences database...
machine # [   42.618757] systemd[975]: Stopping Virtual filesystem service...
machine # [   42.620336] systemd[975]: Stopping Bluetooth OBEX service...
machine # [   42.623350] systemd[975]: at-spi-dbus-bus.service: Killing process 1038 (gdbus) with signal SIGKILL.
machine # [   42.626494] systemd[975]: Stopped User preferences database.
machine # [   42.628386] systemd[975]: Stopped Bluetooth OBEX service.
machine # [   42.631434] systemd[975]: Stopped Accessibility services bus.
machine # [   42.639678] systemd[1]: run-user-78-gvfs.mount: Deactivated successfully.
machine # [   42.644681] systemd[975]: Stopped D-Bus User Message Bus.
machine # [   42.652838] systemd[975]: Stopped Virtual filesystem service.
machine # [   42.654960] systemd[975]: Removed slice User Core Session Slice.
machine # [   42.656702] systemd[975]: Stopped target Basic System.
machine # [   42.659133] systemd[975]: Stopped target Paths.
machine # [   42.660438] systemd[975]: Stopped target Sockets.
machine # [   42.664374] systemd[975]: Stopped target Timers.
machine # [   42.665322] systemd[975]: Closed D-Bus User Message Bus Socket.
machine # [   42.667516] systemd[975]: Closed Sound System.
machine # [   42.670220] systemd[975]: Removed slice User Application Slice.
machine # [   42.672520] systemd[975]: Reached target Shutdown.
machine # [   42.673426] systemd[975]: Finished Exit the Session.
machine # [   42.675330] systemd[975]: Reached target Exit the Session.
machine # [   42.690601] systemd[1]: user@78.service: Deactivated successfully.
machine # [   42.709616] systemd[1]: Stopped User Manager for UID 78.
machine # [   42.717655] systemd[1]: user@78.service: Consumed 1.034s CPU time, no IP traffic.
machine # [   42.732486] systemd[1]: Stopping User Runtime Directory /run/user/78...
machine # [   42.748682] systemd[1]: run-user-78.mount: Deactivated successfully.
machine # [   42.761638] systemd[1]: user-runtime-dir@78.service: Deactivated successfully.
machine # [   42.769414] systemd[1]: Stopped User Runtime Directory /run/user/78.
machine # [   42.913976] .io.elementary.[1641]: Device.vala:190: Updating the upower device parameters failed: GDBus.Error:org.freedesktop.DBus.Error.UnknownMethod: Method Refresh is not implemented on interface org.freedesktop.UPower.De
machine # [   43.212465] dbus-daemon[1279]: [session uid=1000 pid=1279] Successfully activated service 'org.ayatana.bamf'
machine # [   43.214506] systemd[1251]: Started BAMF Application Matcher Framework.
machine # [   43.225127] dbus-daemon[1279]: [session uid=1000 pid=1279] Activating via systemd: service name='org.gtk.vfs.Metadata' unit='gvfs-metadata.service' requested by ':1.37' (uid=1000 pid=1639 comm="/run/current-system/sw/bin/pl)
machine: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d'
machine # [   43.235342] systemd[1251]: Starting Virtual filesystem metadata service...
machine # [   43.262405] dbus-daemon[1279]: [session uid=1000 pid=1279] Successfully activated service 'org.gtk.vfs.Metadata'
machine # [   43.264441] systemd[1251]: Started Virtual filesystem metadata service.
(finished: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d', in 0.04 seconds)
machine # [   43.822267] gnome-session-binary[1265]: Entering running state
machine # [   44.056352] touchegg.desktop[1806]: Touchégg v2.0.16.
machine # [   44.057937] touchegg.desktop[1806]: Starting Touchégg in client mode
machine # [   44.069836] touchegg.desktop[1806]: Parsing your configuration file...
machine # [   44.077393] touchegg.desktop[1806]: Using configuration file "/nix/store/vilpn339c9wiypxibsip2hylc9b5ss8w-touchegg-2.0.16/share/touchegg/touchegg.conf"
machine # [   44.081619] touchegg.desktop[1806]: Configuration parsed successfully
machine # [   44.082629] touchegg.desktop[1806]: Connecting to Touchégg daemon...
machine # [   44.092812] touchegg[668]: New client connection request
machine # [   44.093700] touchegg[668]: New client connected
machine # [   44.094906] touchegg.desktop[1806]: Connection with Touchégg established
machine # [   44.162589] dbus-daemon[1279]: [session uid=1000 pid=1279] Activating via systemd: service name='org.gnome.zeitgeist.Engine' unit='zeitgeist.service' requested by ':1.54' (uid=1000 pid=1810 comm="/run/current-system/sw/bin/)
machine # [   44.171495] systemd[1251]: Starting Zeitgeist activity log service...
machine: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d'
(finished: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d', in 0.04 seconds)
(finished: waiting for a window to appear, in 6.30 seconds)
machine: waiting for success: pgrep -f io.elementary.wingpanel
(finished: waiting for success: pgrep -f io.elementary.wingpanel, in 0.05 seconds)
machine: waiting for a window to appear
machine: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d'
machine # [   44.595870] dbus-daemon[1279]: [session uid=1000 pid=1279] Successfully activated service 'org.gnome.zeitgeist.Engine'
machine # [   44.602826] systemd[1251]: Started Zeitgeist activity log service.
(finished: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d', in 0.26 seconds)
(finished: waiting for a window to appear, in 0.26 seconds)
machine: waiting for success: pgrep plank
(finished: waiting for success: pgrep plank, in 0.07 seconds)
machine: waiting for a window to appear
machine: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d'
(finished: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d', in 0.04 seconds)
machine # [   44.746221] zeitgeist-datah[1857]: zeitgeist-datahub.vala:224: Unable to get name "org.gnome.zeitgeist.datahub" on the bus!
(finished: waiting for a window to appear, in 0.05 seconds)
(finished: subtest: Check if pantheon session components actually start, in 11.33 seconds)
subtest: Open system settings
machine # [   44.802580] su[1879]: Successful su for alice by root
machine # [   44.814598] su[1879]: pam_unix(su:session): session opened for user alice(uid=1000) by (uid=0)
machine # [   44.834740] su[1879]: pam_unix(su:session): session closed for user alice
machine: must succeed: sleep 5
machine # [   45.028347] .geoclue-wrappe[1080]: Failed to connect to avahi service: Daemon not running
machine # [   45.040282] polkitd[759]: Registered Authentication Agent for unix-session:2 (system bus name :1.71 [/nix/store/6pngq4rqfzlydlx8a0gqr86qmv119p4k-pantheon-agent-polkit-1.0.5/libexec/policykit-1-pantheon/io.elementary.desktop)
machine # [   45.078318] .geoclue-wrappe[1080]: Failed to query location: Error resolving “location.services.mozilla.com”: Temporary failure in name resolution
machine # [   45.113133] dbus-daemon[685]: [system] Activating via systemd: service name='org.bluez' unit='dbus-org.bluez.service' requested by ':1.73' (uid=1000 pid=1805 comm="/run/current-system/sw/bin/io.elementary.bluetooth" label=")
machine # [   45.126450] systemd[1]: Bluetooth service was skipped because of an unmet condition check (ConditionPathIsDirectory=/sys/class/bluetooth).
machine # [   45.331169] dbus-daemon[1902]: [session uid=1000 pid=1891] Activating service name='org.freedesktop.portal.Desktop' requested by ':1.0' (uid=1000 pid=1881 comm="io.elementary.switchboard" label="kernel")
machine # [   45.431548] dbus-daemon[1902]: [session uid=1000 pid=1891] Activating service name='org.freedesktop.portal.Documents' requested by ':1.1' (uid=1000 pid=1905 comm="/nix/store/3vwf161ckj4s2nbc9ncmi80393v13af4-xdg-de" label="k)
machine # [   45.492766] dbus-daemon[1902]: [session uid=1000 pid=1891] Activating service name='org.freedesktop.impl.portal.PermissionStore' requested by ':1.2' (uid=1000 pid=1911 comm="/nix/store/3vwf161ckj4s2nbc9ncmi80393v13af4-xdg-d)
machine # [   45.542626] dbus-daemon[1902]: [session uid=1000 pid=1891] Successfully activated service 'org.freedesktop.impl.portal.PermissionStore'
machine # [   45.556116] dbus-daemon[1902]: [session uid=1000 pid=1891] Successfully activated service 'org.freedesktop.portal.Documents'
machine # [   45.659299] dbus-daemon[1279]: [session uid=1000 pid=1279] Activating via systemd: service name='org.gnome.evolution.dataserver.Sources5' unit='evolution-source-registry.service' requested by ':1.58' (uid=1000 pid=1809 comm)
machine # [   45.687965] systemd[1251]: Starting Evolution source registry...
machine # [   45.727600] rtkit-daemon[1118]: Supervising 2 threads of 1 processes of 1 users.
machine # [   45.732425] rtkit-daemon[1118]: Supervising 2 threads of 1 processes of 1 users.
machine # [   45.740807] rtkit-daemon[1118]: Supervising 2 threads of 1 processes of 1 users.
machine # [   45.748787] dbus-daemon[1902]: [session uid=1000 pid=1891] Activating service name='org.freedesktop.impl.portal.desktop.gtk' requested by ':1.1' (uid=1000 pid=1905 comm="/nix/store/3vwf161ckj4s2nbc9ncmi80393v13af4-xdg-de" l)
machine # [   45.976944] dbus-daemon[1902]: [session uid=1000 pid=1891] Activating service name='org.gtk.vfs.Daemon' requested by ':1.4' (uid=1000 pid=1935 comm="/nix/store/85vf8j13gm3c9mpmln6ahgncfac32q0q-xdg-de" label="kernel")
machine # [   46.068592] dbus-daemon[1902]: [session uid=1000 pid=1891] Successfully activated service 'org.gtk.vfs.Daemon'
machine # [   46.371794] dbus-daemon[1279]: [session uid=1000 pid=1279] Successfully activated service 'org.gnome.evolution.dataserver.Sources5'
machine # [   46.375887] systemd[1251]: Started Evolution source registry.
machine # [   46.551985] dbus-daemon[1902]: [session uid=1000 pid=1891] Successfully activated service 'org.freedesktop.impl.portal.desktop.gtk'
machine # [   46.572153] dbus-daemon[1902]: [session uid=1000 pid=1891] Activating service name='org.freedesktop.impl.portal.desktop.elementary.settings-daemon' requested by ':1.1' (uid=1000 pid=1905 comm="/nix/store/3vwf161ckj4s2nbc9nc)
machine # [   46.692136] dbus-daemon[1902]: [session uid=1000 pid=1891] Successfully activated service 'org.freedesktop.impl.portal.desktop.elementary.settings-daemon'
machine # [   46.709653] dbus-daemon[1902]: [session uid=1000 pid=1891] Successfully activated service 'org.freedesktop.portal.Desktop'
machine # [   46.724619] dbus-daemon[1279]: [session uid=1000 pid=1279] Activating via systemd: service name='org.gnome.evolution.dataserver.Calendar8' unit='evolution-calendar-factory.service' requested by ':1.58' (uid=1000 pid=1809 co)
machine # [   46.738235] systemd[1251]: Starting Evolution calendar service...
machine # [   47.240989] dbus-daemon[1279]: [session uid=1000 pid=1279] Successfully activated service 'org.gnome.evolution.dataserver.Calendar8'
machine # [   47.246602] systemd[1251]: Started Evolution calendar service.
machine # [   47.301197] dbus-daemon[1279]: [session uid=1000 pid=1279] Activating via systemd: service name='org.gnome.evolution.dataserver.AddressBook10' unit='evolution-addressbook-factory.service' requested by ':1.60' (uid=1000 pid=)
machine # [   47.319465] systemd[1251]: Starting Evolution address book service...
machine # [   48.088739] dbus-daemon[1279]: [session uid=1000 pid=1279] Successfully activated service 'org.gnome.evolution.dataserver.AddressBook10'
machine # [   48.092878] systemd[1251]: Started Evolution address book service.
machine # [   48.490694] dbus-daemon[1902]: [session uid=1000 pid=1891] Activating service name='ca.desrt.dconf' requested by ':1.0' (uid=1000 pid=1881 comm="io.elementary.switchboard" label="kernel")
machine # [   48.527187] dbus-daemon[1902]: [session uid=1000 pid=1891] Successfully activated service 'ca.desrt.dconf'
(finished: must succeed: sleep 5, in 5.06 seconds)
machine: waiting for a window to appear
machine: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d'
(finished: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d', in 0.06 seconds)
(finished: waiting for a window to appear, in 0.06 seconds)
(finished: subtest: Open system settings, in 5.21 seconds)
subtest: Open elementary terminal
machine # [   49.997981] su[2033]: Successful su for alice by root
machine # [   50.008174] su[2033]: pam_unix(su:session): session opened for user alice(uid=1000) by (uid=0)
machine # [   50.027486] su[2033]: pam_unix(su:session): session closed for user alice
machine: waiting for a window to appear
machine: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d'
(finished: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d', in 0.03 seconds)
machine: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d'
(finished: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d', in 0.05 seconds)
(finished: waiting for a window to appear, in 1.08 seconds)
machine: must succeed: sleep 20
machine # [   65.781426] systemd[1]: systemd-hostnamed.service: Deactivated successfully.
machine # [   70.118884] .io.elementary.[1805]: Manager.vala:55: Error calling StartServiceByName for org.bluez: Timeout was reached
machine # 
machine # ** (io.elementary.switchboard:1881): CRITICAL **: 03:19:42.545: Manager.vala:87: Error calling StartServiceByName for org.bluez: Failed to activate service 'org.bluez': timed out (service_start_timeout=25000ms)
machine # [   70.124271] dbus-daemon[685]: [system] Failed to activate service 'org.bluez': timed out (service_start_timeout=25000ms)
(finished: must succeed: sleep 20, in 20.03 seconds)
machine: making screenshot /nix/store/dcmzs4v0q9rmvhywqms1767yddjrpdl6-vm-test-run-pantheon/screen.png
(finished: making screenshot /nix/store/dcmzs4v0q9rmvhywqms1767yddjrpdl6-vm-test-run-pantheon/screen.png, in 0.09 seconds)
(finished: subtest: Open elementary terminal, in 21.28 seconds)
(finished: run the VM test script, in 72.22 seconds)
test script finished in 72.27s
cleanup
kill machine (pid 8)
machine # qemu-kvm: terminating on signal 15 from pid 6 (/nix/store/jhflvwr40xbb0xr6jx4311icp9cym1fp-python3-3.10.12/bin/python3.10)
(finished: cleanup, in 0.16 seconds)
kill vlan (pid 7)
```
```
/nix/store/dcmzs4v0q9rmvhywqms1767yddjrpdl6-vm-test-run-pantheon
```
Edit: Going to just add a grep coredumpctl output check...
