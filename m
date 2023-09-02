From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_44_=E2=86=92_45?=
Date: Sat, 02 Sep 2023 16:29:14 +0000
Message-ID: <247766.c1703882324@nixpkgs.nixlore.dev>
In-Reply-To: <247766@nixpkgs.nixlore.dev>
References: <247766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247766#issuecomment-1703882324
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixosTests.xfce builds now, but looking at `/nix/store/4wjbnnzr51w15fq1pr0awiczrcjq258f-vm-test-run-xfce/screen.png` it is just a black screen :upside_down_face:

(I guess I might split the cairo bump and things that need new librsvg out if I failed to make progress... Currently the only user in this PR is glycin-loaders >= 0.1.beta.3 I think)
```
(finished: waiting for the VM to finish booting, in 74.12 seconds)
machine # [   68.022855] systemd[1]: Found device Virtio network device.
machine # [   68.356956] dbus-daemon[568]: [system] Activating via systemd: service name='org.freedesktop.PolicyKit1' unit='polkit.service' requested by ':1.3' (uid=0 pid=587 comm="/nix/sto>
machine # [   68.638043] systemd[1]: Starting Authorization Manager...
machine # [   68.751589] systemd[1]: Stopped target Host and Network Name Lookups.
machine # [   68.763703] systemd[1]: Stopping Host and Network Name Lookups...
machine # [   68.795867] systemd[1]: Stopped target User and Group Name Lookups.
machine # [   68.810924] systemd[1]: Stopping User and Group Name Lookups...
machine # [   68.878235] systemd[1]: Stopping Name Service Cache Daemon (nsncd)...
machine # [   68.881965] systemd[1]: nscd.service: Deactivated successfully.
machine # [   68.884590] systemd[1]: Stopped Name Service Cache Daemon (nsncd).
machine # [   68.929289] systemd[1]: Starting Name Service Cache Daemon (nsncd)...
machine # [   69.421821] polkitd[753]: Started polkitd version 122
machine # [   69.464477] systemd[1]: Started Name Service Cache Daemon (nsncd).
machine # [   69.464477] systemd[1]: Reached target Host and Network Name Lookups.
machine # [   69.464477] nsncd[763]: Sep 02 16:10:09.897 INFO started, handoff_timeout: 3s, worker_count: 8, path: "/var/run/nscd/socket"
machine # [   69.464477] systemd[1]: Reached target User and Group Name Lookups.
machine # [   69.464477] polkitd[753]: Loading rules from directory /etc/polkit-1/rules.d
machine # [   69.464477] polkitd[753]: Loading rules from directory /run/current-system/sw/share/polkit-1/rules.d
machine # [   69.464477] polkitd[753]: Finished loading, compiling and executing 4 rules
machine # [   69.464477] dbus-daemon[568]: [system] Successfully activated service 'org.freedesktop.PolicyKit1'
machine # [   69.464477] systemd[1]: Started Authorization Manager.
machine # [   69.464477] polkitd[753]: Acquired the name org.freedesktop.PolicyKit1 on the system bus
machine # [   69.464477] systemd[1]: Started Accounts Service.
machine # [   69.464477] accounts-daemon[587]: started daemon version 23.13.9
machine # [   69.464477] dhcpcd[553]: Failed to reload-or-try-restart ntpd.service: Unit ntpd.service not found.
machine # [   69.464477] dhcpcd[553]: Failed to reload-or-try-restart openntpd.service: Unit openntpd.service not found.
machine # [   69.464477] dhcpcd[553]: Failed to reload-or-try-restart chronyd.service: Unit chronyd.service not found.[   79.242877] input: Power Button as /devices/LNXSYSTM:00/LNXPWRBN:00/>
machine # 
machine # [   79.312460] ACPI: button: Power Button [PWRF]
machine # [   69.643288] dhcpcd[562]: eth0: adding route to 10.0.2.0/24
machine # [   69.668645] dhcpcd[562]: eth0: adding default route via 10.0.2.2
machine # [   69.689650] dhcpcd[562]: eth0: IAID 00:12:34:56
machine # [   69.712669] systemd[1]: Started DHCP Client.
machine # [   69.717574] dhcpcd[562]: eth0: Router Advertisement from fe80::2
machine # [   69.727240] dhcpcd[562]: eth0: adding address fec0::5054:ff:fe12:3456/64
machine # [   79.639204] Floppy drive(s): fd0 is 2.88M AMI BIOS
machine # [   69.860627] dhcpcd[562]: eth0: adding route to fec0::/64
machine # [   69.885148] dhcpcd[562]: eth0: adding default route via fe80::2
machine # [   79.686009] FDC 0 is a S82078B
machine # [   69.955739] mtp-probe[775]: checking bus 1, device 2: "/sys/devices/pci0000:00/0000:00:01.2/usb1/1-1"
machine # [   69.959671] mtp-probe[775]: bus: 1, device: 2 was not an MTP device
machine # [   79.807517] parport_pc 00:03: reported by Plug and Play ACPI
machine # [   79.808303] parport0: PC-style at 0x378, irq 7 [PCSPP(,...)]
machine # [   70.599550] dhcpcd[562]: eth0: rebinding lease of 10.0.2.15
machine # [   70.631069] dhcpcd[562]: eth0: leased 10.0.2.15 for 86400 seconds
machine # [   81.782200] mousedev: PS/2 mouse device common for all mice
machine # [   82.301541] piix4_smbus 0000:00:01.3: SMBus Host Controller at 0x700, revision 0
machine # [   82.374961] input: QEMU Virtio Keyboard as /devices/pci0000:00/0000:00:0a.0/virtio7/input/input4
machine # [   82.407532] Linux agpgart interface v0.103
machine # [   83.177137] bochs-drm 0000:00:02.0: vgaarb: deactivate vga console
machine # [   83.242606] Console: switching to colour dummy device 80x25
machine # [   83.249337] [drm] Found bochs VGA, ID 0xb0c5.
machine # [   83.261496] [drm] Framebuffer size 16384 kB @ 0xfd000000, mmio @ 0xfebd0000.
machine # [   83.284986] [drm] Found EDID data blob.
machine # [   83.298981] [drm] Initialized bochs-drm 1.0.0 20130925 for 0000:00:02.0 on minor 0
machine # [   83.331184] fbcon: bochs-drmdrmfb (fb0) is primary device
machine # [   83.511325] Console: switching to colour frame buffer device 160x50
machine # [   83.789080] bochs-drm 0000:00:02.0: [drm] fb0: bochs-drmdrmfb frame buffer device
machine # [   84.806510] input: VirtualPS/2 VMware VMMouse as /devices/platform/i8042/serio1/input/input6
machine # [   84.817481] input: VirtualPS/2 VMware VMMouse as /devices/platform/i8042/serio1/input/input5
machine # [   85.060158] cryptd: max_cpu_qlen set to 1000
machine # [   75.648793] systemd[1]: Listening on Load/Save RF Kill Switch Status /dev/rfkill Watch.
machine # [   85.556354] AVX2 version of gcm_enc/dec engaged.
machine # [   85.567246] AES CTR mode by8 optimization enabled
machine # [   88.302143] SVM: TSC scaling supported
machine # [   88.302642] kvm: Nested Virtualization enabled
machine # [   88.308025] SVM: kvm: Nested Paging enabled
machine # [   88.310069] SVM: Virtual VMLOAD VMSAVE supported
machine # [   88.310666] SVM: Virtual GIF supported
machine # [   88.312119] SVM: LBR virtualization supported
machine # [   88.629078] EDAC MC: Ver: 3.0.0
machine # [   80.860449] systemd[1]: Finished Firewall.
machine # [   80.895950] systemd[1]: Reached target Preparation for Network.
machine # [   80.961404] systemd[1]: Reached target All Network Interfaces (deprecated).
machine # [   81.000071] systemd[1]: Starting Address configuration of eth1...
machine # [   90.836047] ppdev: user-space parallel port driver
machine # [   82.303729] systemd-logind[590]: Watching system buttons on /dev/input/event0 (AT Translated Set 2 keyboard)
machine # [   82.732164] systemd-logind[590]: Watching system buttons on /dev/input/event2 (Power Button)
machine # [   82.765209] systemd-logind[590]: Watching system buttons on /dev/input/event3 (QEMU Virtio Keyboard)
machine # [   93.105538] 8021q: adding VLAN 0 to HW filter on device eth1
machine # [   83.457183] network-addresses-eth1-start[951]: adding address 192.168.1.1/24... done
machine # [   83.702206] systemd[1]: Finished Address configuration of eth1.
machine # [   83.743151] systemd[1]: Starting Networking Setup...
machine # [   85.982555] systemd[1]: Finished Networking Setup.
machine # [   86.014236] systemd[1]: Starting Extra networking commands....
machine # [   86.219332] systemd[1]: Finished Extra networking commands..
machine # [   86.223857] systemd[1]: Reached target Network.
machine # [   86.227282] systemd[1]: Reached target Network is Online.
machine # [   86.265611] systemd[1]: Starting Permit User Sessions...
machine # [   86.678153] systemd[1]: Finished Permit User Sessions.
machine # [   86.700286] systemd[1]: Starting Display Manager...
machine # [   86.825624] systemd[1]: Started Getty on tty1.
machine # [   86.888199] systemd[1]: Reached target Login Prompts.
machine # [   86.938222] systemd[1]: Reached target Multi-User System.
machine # [   89.884622] systemd[1]: Started Display Manager.
machine # [   89.889633] systemd[1]: Reached target Graphical Interface.
machine # [   90.141449] systemd[1]: Startup finished in 28.552s (kernel) + 1min 1.588s (userspace) = 1min 30.141s.
machine # [   92.958615] (udev-worker)[859]: vtcon0: Process '/nix/store/sabybrrms75zv55a3nx2qsfyp9h5jbr3-systemd-253.6/lib/systemd/systemd-vconsole-setup' failed with exit code 1.
machine # [   93.774647] (udev-worker)[941]: vtcon1: Process '/nix/store/sabybrrms75zv55a3nx2qsfyp9h5jbr3-systemd-253.6/lib/systemd/systemd-vconsole-setup' failed with exit code 1.
machine # [  123.091271] lightdm[1156]: pam_unix(lightdm-autologin:session): session opened for user alice(uid=1000) by (uid=0)
machine # [  123.222591] systemd-logind[590]: New session 1 of user alice.
machine # [  123.266477] systemd[1]: Created slice Slice /user/1000.
machine # [  123.290635] systemd[1]: Starting User Runtime Directory /run/user/1000...
machine # [  123.739474] systemd[1]: Finished User Runtime Directory /run/user/1000.
machine # [  123.761076] systemd[1]: Starting User Manager for UID 1000...
machine # [  124.193860] (systemd)[1166]: pam_unix(systemd-user:session): session opened for user alice(uid=1000) by (uid=0)
machine # [  130.474584] systemd[1166]: Queued start job for default target Main User Target.
machine # [  130.602912] systemd[1166]: Created slice User Application Slice.
machine # [  130.604491] systemd[1166]: Reached target Paths.
machine # [  130.606125] systemd[1166]: Reached target Timers.
machine # [  130.613368] systemd[1166]: Starting D-Bus User Message Bus Socket...
machine # [  130.651139] systemd[1166]: Listening on Sound System.
machine # [  132.089905] systemd[1166]: Listening on D-Bus User Message Bus Socket.
machine # [  132.092259] systemd[1166]: Reached target Sockets.
machine # [  132.125736] systemd[1166]: Reached target Basic System.
machine # [  132.133614] systemd[1]: Started User Manager for UID 1000.
machine # [  132.143285] systemd[1]: Started Session 1 of User alice.
machine # [  132.144461] systemd[1166]: Starting Run user-specific NixOS activation...
machine # [  132.323143] systemd[1166]: Finished Run user-specific NixOS activation.
machine # [  132.340364] systemd[1166]: Reached target Main User Target.
machine # [  132.357326] systemd[1166]: Startup finished in 7.764s.
machine # [  136.370232] systemd[1166]: Reached target Current graphical user session.
machine # [  136.376371] systemd[1166]: Reached target Fake graphical-session target for non-systemd-aware sessions.
machine # [  136.681561] systemd[1166]: Created slice User Core Session Slice.
machine # [  136.700341] systemd[1166]: Starting D-Bus User Message Bus...
(finished: waiting for the X11 server, in 153.12 seconds)
machine: waiting for file '/home/alice/.Xauthority'
(finished: waiting for file '/home/alice/.Xauthority', in 1.19 seconds)
machine: must succeed: xauth merge /home/alice/.Xauthority
machine # xauth:  file /root/.Xauthority does not exist
(finished: must succeed: xauth merge /home/alice/.Xauthority, in 0.92 seconds)
machine: waiting for a window to appear
machine: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d'
(finished: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d', in 1.37 seconds)
machine # [  141.268549] systemd[1166]: Started D-Bus User Message Bus.
machine: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d'
(finished: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d', in 0.48 seconds)
machine: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d'
(finished: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d', in 0.58 seconds)
machine: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d'
(finished: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d', in 0.90 seconds)
machine: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d'
(finished: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d', in 0.69 seconds)
machine: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d'
(finished: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d', in 3.03 seconds)
machine # [  152.324520] dbus-daemon[1217]: [session uid=1000 pid=1217] Activating service name='org.xfce.Xfconf' requested by ':1.3' (uid=1000 pid=1215 comm="xfce4-session" label="kernel")
machine: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d'
machine # [  153.023203] dbus-daemon[1217]: [session uid=1000 pid=1217] Successfully activated service 'org.xfce.Xfconf'
(finished: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d', in 0.84 seconds)
machine # [  153.894256] xsession[1282]: /nix/store/jpky6lvgn1nkbwqsanxfgm8wj6yxcsfy-iceauth-1.0.9/bin/iceauth:  creating new authority file /run/user/1000/ICEauthority
machine # [  154.023258] .xfce4-session-[1215]: No GPG agent found
machine: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d'
(finished: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d', in 0.75 seconds)
machine: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d'
(finished: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d', in 0.52 seconds)
machine # [  157.568158] dbus-daemon[1217]: [session uid=1000 pid=1217] Activating via systemd: service name='org.gtk.vfs.Daemon' unit='gvfs-daemon.service' requested by ':1.6' (uid=1000 pi>
machine # [  157.678290] systemd[1166]: Starting Virtual filesystem service...
machine: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d'
(finished: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d', in 0.73 seconds)
machine # [  158.998144] dbus-daemon[1217]: [session uid=1000 pid=1217] Successfully activated service 'org.gtk.vfs.Daemon'
machine # [  159.039371] systemd[1166]: Started Virtual filesystem service.
machine: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d'
(finished: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d', in 1.03 seconds)
machine: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d'
(finished: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d', in 0.27 seconds)
machine: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d'
(finished: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d', in 0.29 seconds)
machine: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d'
(finished: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d', in 1.01 seconds)
machine: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d'
(finished: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d', in 0.96 seconds)
machine: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d'
(finished: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d', in 0.95 seconds)
machine: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d'
(finished: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d', in 1.01 seconds)
machine: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d'
(finished: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d', in 0.26 seconds)
machine: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d'
(finished: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d', in 0.65 seconds)
(finished: waiting for a window to appear, in 34.38 seconds)
machine: must succeed: sleep 10
machine # [  184.422119] .xfce4-panel-wr[1364]: Plugin "(null)-7" was not found and has been removed from the configuration
(finished: must succeed: sleep 10, in 11.40 seconds)
machine: must succeed: getfacl -p /dev/snd/timer | grep -q alice
(finished: must succeed: getfacl -p /dev/snd/timer | grep -q alice, in 0.86 seconds)
machine: must succeed: su - alice -c 'DISPLAY=:0.0 xfce4-terminal >&2 &'
machine # [  187.525455] su[1403]: Successful su for alice by root
machine # [  187.788533] su[1403]: pam_unix(su:session): session opened for user alice(uid=1000) by (uid=0)
machine # [  188.036617] su[1403]: pam_unix(su:session): session closed for user alice
(finished: must succeed: su - alice -c 'DISPLAY=:0.0 xfce4-terminal >&2 &', in 1.98 seconds)
machine: waiting for a window to appear
machine: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d'
(finished: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d', in 0.66 seconds)
machine: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d'
(finished: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d', in 0.69 seconds)
machine: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d'
(finished: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d', in 0.35 seconds)
machine # [  192.311854] dbus-daemon[1217]: [session uid=1000 pid=1217] Activating via systemd: service name='org.freedesktop.thumbnails.Thumbnailer1' unit='tumblerd.service' requested by '>
machine # [  192.334206] systemd[1166]: Starting Thumbnailing service...
machine: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d'
machine # Failed to connect to session manager: Failed to connect to the session manager: SESSION_MANAGER environment variable not defined
(finished: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d', in 1.30 seconds)
(finished: waiting for a window to appear, in 6.02 seconds)
machine: must succeed: sleep 10
machine # [  199.281976] polkitd[753]: Registered Authentication Agent for unix-session:1 (system bus name :1.12 [/nix/store/0yd10iy2w69qn76bjgazlrgzild0j3l7-polkit-gnome-0.105/libexec/polk>
machine # [  199.281976] dbus-daemon[1217]: [session uid=1000 pid=1217] Activating via systemd: service name='org.freedesktop.Notifications' unit='xfce4-notifyd.service' requested by ':1.20>
machine # [  199.296380] systemd[1166]: Starting XFCE notifications service...
machine # [  203.710238] xfce4-notifyd[1476]: Your sqlite library does not support OFFSET/LIMIT with DELETE; falling back to less-efficient deletion method
machine # [  203.972980] dbus-daemon[1217]: [session uid=1000 pid=1217] Successfully activated service 'org.freedesktop.Notifications'
machine # [  203.976993] systemd[1166]: Started XFCE notifications service.
machine # [  204.025831] dbus-daemon[568]: [system] Activating via systemd: service name='org.freedesktop.UPower' unit='upower.service' requested by ':1.13' (uid=1000 pid=1465 comm="xfce4-p>
machine # [  204.190641] systemd[1]: Starting Daemon for power management...
(finished: must succeed: sleep 10, in 15.83 seconds)
machine: making screenshot /nix/store/4wjbnnzr51w15fq1pr0awiczrcjq258f-vm-test-run-xfce/screen.png
(finished: making screenshot /nix/store/4wjbnnzr51w15fq1pr0awiczrcjq258f-vm-test-run-xfce/screen.png, in 0.10 seconds)
(finished: run the VM test script, in 225.80 seconds)
machine # [  205.772917] .xfwm4-wrapped[1291]: Another compositing manager is running on screen 0
machine # [  206.053476] dbus-daemon[568]: [system] Successfully activated service 'org.freedesktop.UPower'
machine # [  206.065775] systemd[1]: Started Daemon for power management.
machine # [  206.355487] .xfce4-power-ma[1465]: could not map keysym 1008ffa8 to keycode
machine # 
machine # [  206.379778] .xfce4-power-ma[1465]: No outputs have backlight property
test script finished in 226.76s
cleanup
kill machine (pid 8)
machine # qemu-kvm: terminating on signal 15 from pid 6 (/nix/store/wlxpsdzfvdanfzh704qmgyzb42qvy4fr-python3-3.10.12/bin/python3.10)
(finished: cleanup, in 0.40 seconds)
kill vlan (pid 7)
```
Edit: Okay, I think I will do the downgrade now (one version by one version, I will manually squash the changes when it eventually looks fine). Sorry I don't have the capacity right now
