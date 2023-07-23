From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MTP not working
Date: Sun, 23 Jul 2023 18:37:39 +0000
Message-ID: <186158.c1646926783@nixpkgs.nixlore.dev>
In-Reply-To: <186158@nixpkgs.nixlore.dev>
References: <186158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186158#issuecomment-1646926783
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I tried again today MTP (system is on commit 2caf4ef5005ecc68141ecb4aac271079f7371c44), and the support is still really bad. When I plug my phone for the first time, it does work, I can browse folders etc… (note that I can't preview the thumbnails, as I get an error `Could not load plugin from /run/current-system/sw/lib/qt-5.15.8/plugins/ffmpegthumbs.so: Failed to extract plugin meta data from '/nix/store/1f94pfc7j5hizmpl0b5p7xr29y54vd20-ffmpegthumbs-22.12.1/lib/qt-5.15.8/plugins/ffmpegthumbs.so'` and I also need to manually click in dolphin on the entry, since if I click on the notification on the systray I get an error `kf.service.services: KApplicationTrader: mimeType "x-scheme-handler/file" not found`) but when I try to start a copy, the copy freezes at 0%, and from that point, I can't access my phone anymore even when unplugging/re-plugging the phone (note that android-file-transfer also fails at that point).

Journalctl gives me a bunch of errors, notably `/nix/store/…-udev-rules/99-local.rules:1 Invalid operator for TAGS`, `could not close session` and a segfault:
```
juil. 23 20:19:03 bestos kdeconnectd[5639]: kdeconnect.plugin.contacts: handleResponseVCards: Unable to open "/home/leo/.local/share/kpeoplevcard/kdeconnect-216116310a460c1f/0r10840-2A44304C322A4E3852404E3A443>
juil. 23 20:19:03 bestos kdeconnectd[5639]: kdeconnect.plugin.contacts: handleResponseVCards: Unable to open "/home/leo/.local/share/kpeoplevcard/kdeconnect-216116310a460c1f/0r589-302A543A302A403A2A4E4C46304C3>
juil. 23 20:19:03 bestos kernel: usb 1-2: new high-speed USB device number 12 using xhci_hcd
juil. 23 20:19:03 bestos kernel: usb 1-2: New USB device found, idVendor=04e8, idProduct=6860, bcdDevice= 4.00
juil. 23 20:19:03 bestos kernel: usb 1-2: New USB device strings: Mfr=1, Product=2, SerialNumber=3
juil. 23 20:19:03 bestos kernel: usb 1-2: Product: SAMSUNG_Android
juil. 23 20:19:03 bestos kernel: usb 1-2: Manufacturer: SAMSUNG
juil. 23 20:19:03 bestos kernel: usb 1-2: SerialNumber: R58N7214XCT
juil. 23 20:19:03 bestos kernel: cdc_acm 1-2:1.1: ttyACM0: USB ACM device
juil. 23 20:19:03 bestos cupsd[2820]: Expiring subscriptions...
juil. 23 20:19:03 bestos systemd-udevd[1544]: /nix/store/kamn655xil6kpjyap9gq1dyz2hgdnq6g-udev-rules/99-local.rules:1 Invalid operator for TAGS.
juil. 23 20:19:04 bestos wpa_supplicant[3170]: TDLS: Creating peer entry for fe:2f:9e:f7:00:84
juil. 23 20:19:04 bestos wpa_supplicant[3170]: TDLS: Dialog Token in TPK M1 21
juil. 23 20:19:04 bestos wpa_supplicant[3170]: TDLS: No FTIE or RSN IE in TPK M1
juil. 23 20:19:05 bestos kwin_x11[6774]: kwin_core: XCB error: 152 (BadDamage), sequence: 47851, resource id: 35778990, major code: 143 (DAMAGE), minor code: 3 (Subtract)
juil. 23 20:19:06 bestos ModemManager[9981]: <info>  [base-manager] couldn't check support for device '/sys/devices/pci0000:00/0000:00:14.0/usb1/1-2': not supported by any plugin
[…]
juil. 23 20:19:13 bestos kernel: usb 1-2: USB disconnect, device number 12
juil. 23 20:19:13 bestos systemd-udevd[1544]: /nix/store/kamn655xil6kpjyap9gq1dyz2hgdnq6g-udev-rules/99-local.rules:1 Invalid operator for TAGS.
juil. 23 20:19:13 bestos org.kde.kmtpd5[1953378]: ERROR: Could not close session!
juil. 23 20:19:13 bestos org.kde.kmtpd5[1953378]: inep: usb_get_endpoint_status(): No such device
juil. 23 20:19:13 bestos org.kde.kmtpd5[1953378]: outep: usb_get_endpoint_status(): No such device
juil. 23 20:19:13 bestos plasmashell[7098]: file:///nix/store/jmv2by4r5yxlbl1fvbga8srxs0dcr62s-plasma-framework-5.102.0-bin/lib/qt-5.15.8/qml/org/kde/plasma/extras/ExpandableListItem.qml:291: TypeError: Cannot>
juil. 23 20:19:13 bestos kernel: usb 1-2: new high-speed USB device number 13 using xhci_hcd
juil. 23 20:19:13 bestos kernel: usb 1-2: New USB device found, idVendor=04e8, idProduct=6860, bcdDevice= 4.00
juil. 23 20:19:13 bestos kernel: usb 1-2: New USB device strings: Mfr=1, Product=2, SerialNumber=3
juil. 23 20:19:13 bestos kernel: usb 1-2: Product: SAMSUNG_Android
juil. 23 20:19:13 bestos kernel: usb 1-2: Manufacturer: SAMSUNG
juil. 23 20:19:13 bestos kernel: usb 1-2: SerialNumber: R58N7214XCT
juil. 23 20:19:13 bestos kernel: cdc_acm 1-2:1.1: ttyACM0: USB ACM device

juil. 23 20:19:16 bestos ModemManager[9981]: <info>  [base-manager] couldn't check support for device '/sys/devices/pci0000:00/0000:00:14.0/usb1/1-2': not supported by any plugin
juil. 23 20:19:16 bestos plasmashell[7098]: DeviceServiceAction::execute:  "/org/kde/solid/udev/sys/devices/pci0000:00/0000:00:14.0/usb1/1-2"  is not a StorageAccess device
juil. 23 20:19:16 bestos systemd[5474]: Started Dolphin - Gestionnaire de fichiers.
juil. 23 20:19:17 bestos plasmashell[2886782]: kf.service.services: KApplicationTrader: mimeType "x-scheme-handler/file" not found
juil. 23 20:19:17 bestos systemd[5474]: Started Dolphin - Gestionnaire de fichiers.
juil. 23 20:19:17 bestos cupsd[2820]: Expiring subscriptions...
juil. 23 20:19:17 bestos plasmashell[853769]: QObject::disconnect: Unexpected nullptr parameter
juil. 23 20:19:18 bestos plasmashell[2883269]: kf.coreaddons: Expected a KPluginFactory, got a KIOPluginForMetaData
juil. 23 20:19:18 bestos plasmashell[2883269]: kf.coreaddons: "Could not load plugin from /run/current-system/sw/lib/qt-5.15.8/plugins/ffmpegthumbs.so: Failed to extract plugin meta data from '/nix/store/1f94p>
juil. 23 20:19:18 bestos cupsd[2820]: Expiring subscriptions...
juil. 23 20:19:19 bestos cupsd[2820]: Expiring subscriptions...
juil. 23 20:19:19 bestos kwin_x11[6774]: kwin_core: XCB error: 152 (BadDamage), sequence: 60030, resource id: 35776481, major code: 143 (DAMAGE), minor code: 3 (Subtract)
juil. 23 20:19:20 bestos plasmashell[2883269]: kf.coreaddons: "Could not load plugin from /run/current-system/sw/lib/qt-5.15.8/plugins/gsthumbnail.so: Failed to extract plugin meta data from '/nix/store/hm6h5j>
juil. 23 20:19:20 bestos plasmashell[2887045]: GPL Ghostscript 9.56.1: Unrecoverable error, exit code 1
juil. 23 20:19:20 bestos kernel: QDBusConnection[2883279]: segfault at 7f1490432a28 ip 00007f14ac5953cc sp 00007f1499860980 error 4 in libQt5Core.so.5.15.8[7f14ac333000+315000]
juil. 23 20:19:20 bestos kernel: Code: 06 00 00 48 03 6d 10 0f b6 45 00 83 e0 03 83 e8 01 83 f8 01 0f 87 a1 06 00 00 48 8d 45 01 48 89 44 24 10 48 8b 3c 24 48 8b 07 <ff> 10 48 8b 2d 43 ec 19 00 48 8b 74 24 08 >
juil. 23 20:19:20 bestos systemd[1]: Started Process Core Dump (PID 2887058/UID 0).
juil. 23 20:19:20 bestos cupsd[2820]: Expiring subscriptions...
juil. 23 20:19:21 bestos systemd-coredump[2887060]: [🡕] Process 2883269 (.kioslave5-wrap) of user 1000 dumped core.
                                                    
                                                    Module gsthumbnail.so without build-id.
                                                    Module libgmp.so.10 without build-id.
                                                    Module libhogweed.so.6 without build-id.
[…]
                                                    Module libQt5Network.so.5 without build-id.
                                                    Module libKF5Service.so.5 without build-id.
                                                    Module libKF5KIOCore.so.5 without build-id.
                                                    Module .kioslave5-wrapped without build-id.
                                                    Stack trace of thread 2883279:
                                                    #0  0x00007f14ac5953cc _ZN7QObject10disconnectEPKS_PKcS1_S3_ (libQt5Core.so.5 + 0x2f93cc)
                                                    #1  0x00007f14ac873608 n/a (libQt5DBus.so.5 + 0x27608)
                                                    #2  0x00007f14ac865568 n/a (libQt5DBus.so.5 + 0x19568)
                                                    #3  0x00007f14ac371541 n/a (libQt5Core.so.5 + 0xd5541)
                                                    #4  0x00007f14abe09e86 start_thread (libc.so.6 + 0x88e86)
                                                    #5  0x00007f14abe90d30 __clone3 (libc.so.6 + 0x10fd30)
                                                    
                                                    Stack trace of thread 2886956:
                                                    #0  0x00007f14abe067d5 __futex_abstimed_wait_common (libc.so.6 + 0x857d5)
                                                    #1  0x00007f14abe09524 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x88524)
                                                    #2  0x00007f14ac377538 _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt5Core.so.5 + 0xdb538)
                                                    #3  0x00007f14ac374985 n/a (libQt5Core.so.5 + 0xd8985)
                                                    #4  0x00007f14ac371541 n/a (libQt5Core.so.5 + 0xd5541)
                                                    #5  0x00007f14abe09e86 start_thread (libc.so.6 + 0x88e86)
                                                    #6  0x00007f14abe90d30 __clone3 (libc.so.6 + 0x10fd30)
                                                    
                                                    Stack trace of thread 2883269:
                                                    #0  0x00007f14abe067d5 __futex_abstimed_wait_common (libc.so.6 + 0x857d5)
                                                    #1  0x00007f14abe09202 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x88202)
                                                    #2  0x00007f14ac3775ab _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt5Core.so.5 + 0xdb5ab)
                                                    #3  0x00007f14ac371211 _ZN7QThread4waitE14QDeadlineTimer (libQt5Core.so.5 + 0xd5211)
                                                    #4  0x00007f14ac865363 n/a (libQt5DBus.so.5 + 0x19363)
                                                    #5  0x00007f14ac8653f9 n/a (libQt5DBus.so.5 + 0x193f9)
                                                    #6  0x00007f14abdc10c5 __run_exit_handlers (libc.so.6 + 0x400c5)
                                                    #7  0x00007f14abdc124e exit (libc.so.6 + 0x4024e)
                                                    #8  0x00007f14acd4f9cd _ZN3KIO9SlaveBase4exitEv (libKF5KIOCore.so.5 + 0xa89cd)
                                                    #9  0x00007f14acd53739 _ZN3KIO9SlaveBase5errorEiRK7QString (libKF5KIOCore.so.5 + 0xac739)
                                                    #10 0x00007f14acd6344a _ZN3KIO21WorkerSlaveBaseBridge3getERK4QUrl (libKF5KIOCore.so.5 + 0xbc44a)
                                                    #11 0x00007f14acd57fce _ZN3KIO9SlaveBase8dispatchEiRK10QByteArray (libKF5KIOCore.so.5 + 0xb0fce)
                                                    #12 0x00007f14acd58c16 _ZN3KIO9SlaveBase12dispatchLoopEv (libKF5KIOCore.so.5 + 0xb1c16)
                                                    #13 0x00007f149ab44d67 kdemain (thumbnail.so + 0xad67)
                                                    #14 0x000000000040248e main (.kioslave5-wrapped + 0x248e)
                                                    #15 0x00007f14abdaa24e __libc_start_call_main (libc.so.6 + 0x2924e)
                                                    #16 0x00007f14abdaa309 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x29309)
                                                    #17 0x0000000000402685 _start (.kioslave5-wrapped + 0x2685)
                                                    
                                                    Stack trace of thread 2886958:
                                                    #0  0x00007f14abe067d5 __futex_abstimed_wait_common (libc.so.6 + 0x857d5)
                                                    #1  0x00007f14abe09524 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x88524)
                                                    #2  0x00007f14ac377538 _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt5Core.so.5 + 0xdb538)
                                                    #3  0x00007f14ac374985 n/a (libQt5Core.so.5 + 0xd8985)
                                                    #4  0x00007f14ac371541 n/a (libQt5Core.so.5 + 0xd5541)
                                                    #5  0x00007f14abe09e86 start_thread (libc.so.6 + 0x88e86)
                                                    #6  0x00007f14abe90d30 __clone3 (libc.so.6 + 0x10fd30)
                                                    
                                                    Stack trace of thread 2883281:
                                                    #0  0x00007f14abe83759 __poll (libc.so.6 + 0x102759)
                                                    #1  0x00007f14a84aed12 _xcb_conn_wait (libxcb.so.1 + 0xdd12)
                                                    #2  0x00007f14a84b106a xcb_wait_for_event (libxcb.so.1 + 0x1006a)
                                                    #3  0x00007f14999b0b20 n/a (libQt5XcbQpa.so.5 + 0x69b20)
                                                    #4  0x00007f14ac371541 n/a (libQt5Core.so.5 + 0xd5541)
                                                    #5  0x00007f14abe09e86 start_thread (libc.so.6 + 0x88e86)
                                                    #6  0x00007f14abe90d30 __clone3 (libc.so.6 + 0x10fd30)
                                                    
                                                    Stack trace of thread 2886957:
                                                    #0  0x00007f14abe067d5 __futex_abstimed_wait_common (libc.so.6 + 0x857d5)
                                                    #1  0x00007f14abe09524 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x88524)
                                                    #2  0x00007f14ac377538 _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt5Core.so.5 + 0xdb538)
                                                    #3  0x00007f14ac374985 n/a (libQt5Core.so.5 + 0xd8985)
                                                    #4  0x00007f14ac371541 n/a (libQt5Core.so.5 + 0xd5541)
                                                    #5  0x00007f14abe09e86 start_thread (libc.so.6 + 0x88e86)
                                                    #6  0x00007f14abe90d30 __clone3 (libc.so.6 + 0x10fd30)
                                                    
                                                    Stack trace of thread 2886959:
                                                    #0  0x00007f14abe067d5 __futex_abstimed_wait_common (libc.so.6 + 0x857d5)
                                                    #1  0x00007f14abe09524 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x88524)
                                                    #2  0x00007f14ac377538 _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt5Core.so.5 + 0xdb538)
                                                    #3  0x00007f14ac374985 n/a (libQt5Core.so.5 + 0xd8985)
                                                    #4  0x00007f14ac371541 n/a (libQt5Core.so.5 + 0xd5541)
                                                    #5  0x00007f14abe09e86 start_thread (libc.so.6 + 0x88e86)
                                                    #6  0x00007f14abe90d30 __clone3 (libc.so.6 + 0x10fd30)
                                                    ELF object binary architecture: AMD x86-64

juil. 23 20:20:25 bestos plasmashell[2888443]: kf.i18n.kuit: "Unknown subcue ':whatsthis,' in UI marker in context {@info:whatsthis, %1 the action's text}."
juil. 23 20:20:25 bestos plasmashell[2888443]: org.kde.kdegraphics.gwenview.lib: Unresolved raw mime type  "image/x-samsung-srw"
juil. 23 20:20:25 bestos cupsd[2820]: Expiring subscriptions...
juil. 23 20:20:26 bestos cupsd[2820]: Expiring subscriptions...
juil. 23 20:20:27 bestos systemd[5474]: app-org.kde.gwenview-0e746d89290c4eceae8fe62458adb622.scope: Consumed 1.432s CPU time.
juil. 23 20:20:27 bestos cupsd[2820]: Expiring subscriptions...
juil. 23 20:20:28 bestos plasmashell[853769]: kf.service.services: KApplicationTrader: mimeType "x-scheme-handler/mtp" not found
juil. 23 20:20:28 bestos systemd[5474]: Started Lecteur multimédia VLC - Lecteur multimédia.
juil. 23 20:20:28 bestos plasmashell[2888712]: command= "/nix/store/bxldnwpfg4v2nri65hbcbxaz6awv1wkk-vlc-3.0.18/bin/vlc --started-from-file %U" args= ("/nix/store/bxldnwpfg4v2nri65hbcbxaz6awv1wkk-vlc-3.0.18/bi>
juil. 23 20:20:28 bestos plasmashell[2888712]: kf.kio.core: Protocol Class of url QUrl("mtp:/Galaxy XCover 4s/Phone/DCIM/Camera/20230621_161546.mp4") , isn't ':local', cancelling job.
juil. 23 20:20:28 bestos plasmashell[2888712]: Copying QUrl("mtp:/Galaxy XCover 4s/Phone/DCIM/Camera/20230621_161546.mp4")  to QUrl("file:///home/leo/.cache/kioexec/krun/2888712_0/20230621_161546.mp4")
juil. 23 20:20:28 bestos cupsd[2820]: Expiring subscriptions...
juil. 23 20:20:28 bestos plasmashell[2888712]: Telling kioexecd to watch path "/home/leo/.cache/kioexec/krun/2888712_0/20230621_161546.mp4" dest "mtp:/Galaxy XCover 4s/Phone/DCIM/Camera/20230621_161546.mp4"
juil. 23 20:20:28 bestos plasmashell[2888712]: All files downloaded, will call slotRunApp shortly
juil. 23 20:20:28 bestos org.kde.kmtpd5[1953378]: kf.kio.kiod: loadModule "kioexecd"
juil. 23 20:20:28 bestos plasmashell[2888712]: EXEC "/nix/store/bxldnwpfg4v2nri65hbcbxaz6awv1wkk-vlc-3.0.18/bin/vlc --started-from-file /home/leo/.cache/kioexec/krun/2888712_0/20230621_161546.mp4"
juil. 23 20:20:29 bestos plasmashell[2888726]: [00000000010c3550] main libvlc: Lancement de vlc avec l'interface par défaut. Utiliser « cvlc » pour démarrer VLC sans interface.
juil. 23 20:20:29 bestos kded5[6773]: Registering ":1.2259/StatusNotifierItem" to system tray
juil. 23 20:20:29 bestos plasmashell[2888726]: [00007f3870006890] gl gl: Initialized libplacebo v4.208.0 (API v208)
juil. 23 20:20:29 bestos plasmashell[2888726]: libva info: VA-API version 1.16.0
juil. 23 20:20:29 bestos plasmashell[2888726]: libva info: Trying to open /run/opengl-driver/lib/dri/iHD_drv_video.so
juil. 23 20:20:29 bestos plasmashell[2888726]: libva info: Trying to open /usr/lib/dri/iHD_drv_video.so
juil. 23 20:20:29 bestos plasmashell[2888726]: libva info: Trying to open /usr/lib32/dri/iHD_drv_video.so
juil. 23 20:20:29 bestos plasmashell[2888726]: libva info: Trying to open /usr/lib/x86_64-linux-gnu/dri/iHD_drv_video.so
juil. 23 20:20:29 bestos plasmashell[2888726]: libva info: Trying to open /usr/lib/i386-linux-gnu/dri/iHD_drv_video.so
juil. 23 20:20:29 bestos plasmashell[2888726]: libva info: va_openDriver() returns -1
juil. 23 20:20:29 bestos plasmashell[2888726]: libva info: Trying to open /run/opengl-driver/lib/dri/i965_drv_video.so
juil. 23 20:20:29 bestos plasmashell[2888726]: libva info: Found init function __vaDriverInit_1_16
juil. 23 20:20:29 bestos plasmashell[2888726]: libva info: va_openDriver() returns 0
juil. 23 20:20:29 bestos plasmashell[2888726]: [00007f3878c11ca0] avcodec decoder: Using Intel i965 driver for Intel(R) Coffee Lake - 2.4.1 for hardware decoding
juil. 23 20:22:52 bestos kernel: usb 1-2: USB disconnect, device number 13
juil. 23 20:22:52 bestos systemd-udevd[1544]: /nix/store/kamn655xil6kpjyap9gq1dyz2hgdnq6g-udev-rules/99-local.rules:1 Invalid operator for TAGS.
juil. 23 20:22:52 bestos org.kde.kmtpd5[1953378]: ERROR: Could not close session!
juil. 23 20:22:52 bestos org.kde.kmtpd5[1953378]: inep: usb_get_endpoint_status(): No such device
juil. 23 20:22:52 bestos org.kde.kmtpd5[1953378]: outep: usb_get_endpoint_status(): No such device
juil. 23 20:22:52 bestos plasmashell[7098]: file:///nix/store/jmv2by4r5yxlbl1fvbga8srxs0dcr62s-plasma-framework-5.102.0-bin/lib/qt-5.15.8/qml/org/kde/plasma/extras/ExpandableListItem.qml:291: TypeError: Cannot>

[…]

juil. 23 20:23:51 bestos kernel: usb 1-2: USB disconnect, device number 16
juil. 23 20:23:51 bestos ModemManager[9981]: <info>  [base-manager] port ttyACM0 released by device '/sys/devices/pci0000:00/0000:00:14.0/usb1/1-2'
juil. 23 20:23:51 bestos ModemManager[9981]: <info>  [base-manager] couldn't check support for device '/sys/devices/pci0000:00/0000:00:14.0/usb1/1-2': Operation was cancelled
juil. 23 20:23:51 bestos org.kde.kmtpd5[1953378]: ERROR: Could not close session!
juil. 23 20:23:51 bestos org.kde.kmtpd5[1953378]: inep: usb_get_endpoint_status(): No such device
juil. 23 20:23:51 bestos org.kde.kmtpd5[1953378]: outep: usb_get_endpoint_status(): No such device
juil. 23 20:23:51 bestos plasmashell[7098]: file:///nix/store/jmv2by4r5yxlbl1fvbga8srxs0dcr62s-plasma-framework-5.102.0-bin/lib/qt-5.15.8/qml/org/kde/plasma/extras/ExpandableListItem.qml:291: TypeError: Cannot>
juil. 23 20:23:52 bestos kernel: usb 1-2: new high-speed USB device number 17 using xhci_hcd
juil. 23 20:23:52 bestos cupsd[2820]: Expiring subscriptions...
juil. 23 20:23:52 bestos kernel: usb 1-2: New USB device found, idVendor=04e8, idProduct=6860, bcdDevice= 4.00
juil. 23 20:23:52 bestos kernel: usb 1-2: New USB device strings: Mfr=1, Product=2, SerialNumber=3
juil. 23 20:23:52 bestos kernel: usb 1-2: Product: SAMSUNG_Android
juil. 23 20:23:52 bestos kernel: usb 1-2: Manufacturer: SAMSUNG
juil. 23 20:23:52 bestos kernel: usb 1-2: SerialNumber: R58N7214XCT
juil. 23 20:23:52 bestos kernel: cdc_acm 1-2:1.1: ttyACM0: USB ACM device
juil. 23 20:23:53 bestos cupsd[2820]: Expiring subscriptions...
juil. 23 20:23:54 bestos cupsd[2820]: Expiring subscriptions...
juil. 23 20:23:54 bestos ModemManager[9981]: <info>  [base-manager] couldn't check support for device '/sys/devices/pci0000:00/0000:00:14.0/usb1/1-2': not supported by any plugin

```
This is a major issue for me as it makes it really hard to do any backup on my phone…
