From: "teekuningas" <teekuningas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Mon, 10 Mar 2025 08:12:23 +0000
Message-ID: <225743.c2709745168@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-2709745168
X-GitHub-Login: teekuningas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### reporting failure (almost success) with Dell Precision 5490

It actually almost works out of the box with the latest kernel and latest unstable nixpkgs, but the camera is really fragile. When e.g running cheese, the camera might work at the first time and then if I re-open cheese, I get a black screen. And then it might start again. I can take a picture or a video but it might suddenly crash. I think this might not be a ipu driver issue anymore but perhaps a libcamera or even a pipewire issue. It does not matter if I have hardware.ipu6.enable set or not. The cam-utility in the libcamera package does seem to work fine. At failure, journalctl shows an error:
```
maalis 10 10:06:54 procyon-nixos nix-daemon[3744]: accepted connection from pid 6401, user erpipehe (trusted)
maalis 10 10:06:54 procyon-nixos pipewire[4033]: [0:34:40.901724152] [4033]  INFO Camera camera.cpp:1202 configuring streams: (0) 1024x768-XBGR8888
maalis 10 10:06:54 procyon-nixos pipewire[4033]: [0:34:40.901805558] [4056]  WARN CameraSensor camera_sensor_legacy.cpp:501 'ov01a10 12-0036': No sensor delays found in static properties. Assuming unverified defaults.
maalis 10 10:06:54 procyon-nixos pipewire[4033]: [0:34:40.901835126] [4056]  INFO IPASoft soft_simple.cpp:251 IPASoft: Exposure 4-888, gain 0-65535 (1)
maalis 10 10:06:55 procyon-nixos pipewire[4033]: [0:34:41.498427732] [4033]  INFO Camera camera.cpp:1202 configuring streams: (0) 1024x768-XBGR8888
maalis 10 10:06:55 procyon-nixos pipewire[4033]: [0:34:41.498503335] [4056]  WARN CameraSensor camera_sensor_legacy.cpp:501 'ov01a10 12-0036': No sensor delays found in static properties. Assuming unverified defaults.
maalis 10 10:06:55 procyon-nixos pipewire[4033]: [0:34:41.498531920] [4056]  INFO IPASoft soft_simple.cpp:251 IPASoft: Exposure 4-888, gain 0-65535 (1)
maalis 10 10:06:55 procyon-nixos pipewire[4033]: [0:34:41.502056104] [4033]  INFO Camera camera.cpp:1202 configuring streams: (0) 1024x768-XBGR8888
maalis 10 10:06:55 procyon-nixos pipewire[4033]: [0:34:41.502221625] [4056]  WARN CameraSensor camera_sensor_legacy.cpp:501 'ov01a10 12-0036': No sensor delays found in static properties. Assuming unverified defaults.
maalis 10 10:06:55 procyon-nixos pipewire[4033]: [0:34:41.502242882] [4056]  INFO IPASoft soft_simple.cpp:251 IPASoft: Exposure 4-888, gain 0-65535 (1)
maalis 10 10:06:55 procyon-nixos pipewire[4033]: [0:34:42.118914076] [4033]  INFO Camera camera.cpp:1202 configuring streams: (0) 1024x768-XBGR8888
maalis 10 10:06:55 procyon-nixos pipewire[4033]: [0:34:42.119015321] [4056]  WARN CameraSensor camera_sensor_legacy.cpp:501 'ov01a10 12-0036': No sensor delays found in static properties. Assuming unverified defaults.
maalis 10 10:06:55 procyon-nixos pipewire[4033]: [0:34:42.119042752] [4056]  INFO IPASoft soft_simple.cpp:251 IPASoft: Exposure 4-888, gain 0-65535 (1)
maalis 10 10:06:55 procyon-nixos pipewire[4033]: [0:34:42.121921204] [4033]  INFO Camera camera.cpp:1202 configuring streams: (0) 1024x768-XBGR8888
maalis 10 10:06:55 procyon-nixos pipewire[4033]: [0:34:42.121976868] [4056]  WARN CameraSensor camera_sensor_legacy.cpp:501 'ov01a10 12-0036': No sensor delays found in static properties. Assuming unverified defaults.
maalis 10 10:06:55 procyon-nixos pipewire[4033]: [0:34:42.121996815] [4056]  INFO IPASoft soft_simple.cpp:251 IPASoft: Exposure 4-888, gain 0-65535 (1)
maalis 10 10:06:56 procyon-nixos kernel: traps: pipewire[6439] trap divide error ip:7f9c80b39e58 sp:7f9c808a1460 error:0 in ipa_soft_simple.so[1be58,7f9c80b34000+a000]
maalis 10 10:06:56 procyon-nixos systemd-coredump[6441]: Process 4033 (pipewire) of user 1000 terminated abnormally with signal 8/FPE, processing...
maalis 10 10:06:56 procyon-nixos systemd[1]: Started Process Core Dump (PID 6441/UID 0).
maalis 10 10:06:56 procyon-nixos systemd-resolved[1057]: mDNS-IPv4: There appears to be another mDNS responder running, or previously systemd-resolved crashed with some outstanding transfers.
maalis 10 10:06:56 procyon-nixos systemd-resolved[1057]: mDNS-IPv6: There appears to be another mDNS responder running, or previously systemd-resolved crashed with some outstanding transfers.
maalis 10 10:06:56 procyon-nixos systemd-resolved[1057]: mDNS-IPv4: There appears to be another mDNS responder running, or previously systemd-resolved crashed with some outstanding transfers.
maalis 10 10:06:56 procyon-nixos systemd-resolved[1057]: mDNS-IPv6: There appears to be another mDNS responder running, or previously systemd-resolved crashed with some outstanding transfers.
maalis 10 10:06:56 procyon-nixos systemd-resolved[1057]: mDNS-IPv4: There appears to be another mDNS responder running, or previously systemd-resolved crashed with some outstanding transfers.
maalis 10 10:06:56 procyon-nixos systemd-resolved[1057]: mDNS-IPv6: There appears to be another mDNS responder running, or previously systemd-resolved crashed with some outstanding transfers.
maalis 10 10:06:56 procyon-nixos systemd-timesyncd[744]: Contacted time server 95.216.138.141:123 (2.nixos.pool.ntp.org).
maalis 10 10:06:56 procyon-nixos systemd-coredump[6442]: [🡕] Process 4033 (pipewire) of user 1000 dumped core.
                                                         
                                                         Module libspa-audiomixer.so without build-id.
                                                         Module libspa-v4l2.so without build-id.
                                                         Module ipa_soft_simple.so without build-id.
                                                         Module libatomic.so.1 without build-id.
                                                         Module liblttng-ust-tracepoint.so.1 without build-id.
                                                         Module liblttng-ust-common.so.1 without build-id.
                                                         Module libnuma.so.1 without build-id.
                                                         Module libyaml-0.so.2 without build-id.
                                                         Module liblttng-ust.so.1 without build-id.
                                                         Module libgcc_s.so.1 without build-id.
                                                         Module libstdc++.so.6 without build-id.
                                                         Module libcamera-base.so.0.4 without build-id.
                                                         Module libcamera.so.0.4 without build-id.
                                                         Module libspa-libcamera.so without build-id.
                                                         Module libspa-audioconvert.so without build-id.
                                                         Module libasound.so.2 without build-id.
                                                         Module libspa-alsa.so without build-id.
                                                         Module libpipewire-module-jackdbus-detect.so without build-id.
                                                         Module libogg.so.0 without build-id.
                                                         Module libvorbis.so.0 without build-id.
                                                         Module libXdmcp.so.6 without build-id.
                                                         Module libXau.so.6 without build-id.
                                                         Module libltdl.so.7 without build-id.
                                                         Module libvorbisfile.so.3 without build-id.
                                                         Module libxcb.so.1 without build-id.
                                                         Module libcanberra.so.0 without build-id.
                                                         Module libXfixes.so.3 without build-id.
                                                         Module libX11.so.6 without build-id.
                                                         Module libpipewire-module-x11-bell.so without build-id.
                                                         Module libpipewire-module-session-manager.so without build-id.
                                                         Module libpipewire-module-link-factory.so without build-id.
                                                         Module libpipewire-module-adapter.so without build-id.
                                                         Module libpipewire-module-access.so without build-id.
                                                         Module libpipewire-module-portal.so without build-id.
                                                         Module libpipewire-module-client-device.so without build-id.
                                                         Module libpipewire-module-client-node.so without build-id.
                                                         Module libpipewire-module-spa-node-factory.so without build-id.
                                                         Module libpipewire-module-spa-device-factory.so without build-id.
                                                         Module libpipewire-module-metadata.so without build-id.
                                                         Module libpipewire-module-profiler.so without build-id.
                                                         Module libpcre2-8.so.0 without build-id.
                                                         Module libselinux.so.1 without build-id.
                                                         Module libpipewire-module-protocol-native.so without build-id.
                                                         Module libpipewire-module-rt.so without build-id.
                                                         Module libspa-dbus.so without build-id.
                                                         Module libcap.so.2 without build-id.
                                                         Module libspa-journal.so without build-id.
                                                         Module libspa-support.so without build-id.
                                                         Module libpipewire-0.3.so.0 without build-id.
                                                         Stack trace of thread 6439:
                                                         #0  0x00007f9c80b39e58 _ZN9libcamera3ipa4soft10algorithms3Agc7processERNS1_10IPAContextEjRNS1_15IPAFrameContextEPKNS_10SwIspStatsERNS_11ControlListE (ipa_soft_simple.so + 0x1be58)
                                                         #1  0x00007f9c80b36a0f _ZN9libcamera3ipa4soft13IPASoftSimple12processStatsEjjRKNS_11ControlListE (ipa_soft_simple.so + 0x18a0f)
                                                         #2  0x00007f9c82cd7aa4 _ZN9libcamera6Object7messageEPNS_7MessageE (libcamera-base.so.0.4 + 0x12aa4)
                                                         #3  0x00007f9c82ce50cc _ZN9libcamera6Thread16dispatchMessagesENS_7Message4TypeE (libcamera-base.so.0.4 + 0x200cc)
                                                         #4  0x00007f9c82cdb3a2 _ZN9libcamera19EventDispatcherPoll13processEventsEv (libcamera-base.so.0.4 + 0x163a2)
                                                         #5  0x00007f9c82ce4cc9 _ZN9libcamera6Thread4execEv (libcamera-base.so.0.4 + 0x1fcc9)
                                                         #6  0x00007f9c82aed0a4 execute_native_thread_routine (libstdc++.so.6 + 0xed0a4)
                                                         #7  0x00007f9c89a972e3 start_thread (libc.so.6 + 0x972e3)
                                                         #8  0x00007f9c89b1b0d4 __clone (libc.so.6 + 0x11b0d4)
                                                         
                                                         Stack trace of thread 4033:
                                                         #0  0x00007f9c89b1b7de epoll_wait (libc.so.6 + 0x11b7de)
                                                         #1  0x00007f9c899f5f42 impl_pollfd_wait (libspa-support.so + 0x19f42)
                                                         #2  0x00007f9c899e5a25 loop_iterate (libspa-support.so + 0x9a25)
                                                         #3  0x00007f9c89c85734 pw_main_loop_run (libpipewire-0.3.so.0 + 0x65734)
                                                         #4  0x0000563d7dde66df n/a (n/a + 0x0)
                                                         ELF object binary architecture: AMD x86-64
maalis 10 10:06:56 procyon-nixos systemd[1]: systemd-coredump@1-6441-0.service: Deactivated successfully.
maalis 10 10:06:56 procyon-nixos systemd[1]: systemd-coredump@1-6441-0.service: Consumed 101ms CPU time, 84.7M memory peak, 820K written to disk.
maalis 10 10:06:56 procyon-nixos .xdg-desktop-po[3062]: Caught PipeWire error: connection error
maalis 10 10:06:56 procyon-nixos systemd[2367]: pipewire.service: Main process exited, code=dumped, status=8/FPE
maalis 10 10:06:56 procyon-nixos systemd[2367]: pipewire.service: Failed with result 'core-dump'.
maalis 10 10:06:56 procyon-nixos systemd[2367]: Stopping Multimedia Service Session Manager...
maalis 10 10:06:56 procyon-nixos wireplumber[4034]: wireplumber: disconnected from pipewire
maalis 10 10:06:56 procyon-nixos wireplumber[4034]: pw.core: 0x17b1e130: leaked proxy 0x17bca260 id:3
maalis 10 10:06:56 procyon-nixos wireplumber[4034]: pw.core: 0x17b1e130: leaked proxy 0x17c2dde0 id:5
maalis 10 10:06:56 procyon-nixos wireplumber[4034]: pw.core: 0x17b1e130: leaked proxy 0x17cacfe0 id:13
maalis 10 10:06:56 procyon-nixos wireplumber[4034]: pw.core: 0x17b1e130: leaked proxy 0x17bd2e30 id:14
maalis 10 10:06:56 procyon-nixos wireplumber[4034]: pw.core: 0x17b1e130: leaked proxy 0x17cdf790 id:15
maalis 10 10:06:56 procyon-nixos wireplumber[4034]: pw.core: 0x17b1e130: leaked proxy 0x17cb34e0 id:16
maalis 10 10:06:56 procyon-nixos wireplumber[4034]: pw.core: 0x17b1e130: leaked proxy 0x17cb0fc0 id:17
maalis 10 10:06:56 procyon-nixos wireplumber[4034]: pw.core: 0x17b1e130: leaked proxy 0x17d9f320 id:18
maalis 10 10:06:56 procyon-nixos wireplumber[4034]: pw.core: 0x17b1e130: leaked proxy 0x17cc9310 id:19
maalis 10 10:06:56 procyon-nixos wireplumber[4034]: pw.core: 0x17b1e130: leaked proxy 0x17ce34c0 id:20
maalis 10 10:06:56 procyon-nixos wireplumber[4034]: pw.core: 0x17b1e130: leaked proxy 0x17da48b0 id:21
maalis 10 10:06:56 procyon-nixos wireplumber[4034]: pw.core: 0x17b1e130: leaked proxy 0x17cdf4e0 id:22
maalis 10 10:06:56 procyon-nixos wireplumber[4034]: pw.core: 0x17b1e130: leaked proxy 0x17d9e7b0 id:23
maalis 10 10:06:56 procyon-nixos wireplumber[4034]: pw.core: 0x17b1e130: leaked proxy 0x17ccb580 id:24
maalis 10 10:06:56 procyon-nixos wireplumber[4034]: pw.core: 0x17b1e130: leaked proxy 0x17da1790 id:25
maalis 10 10:06:56 procyon-nixos wireplumber[4034]: pw.core: 0x17b1e130: leaked proxy 0x17cb3230 id:26
maalis 10 10:06:56 procyon-nixos wireplumber[4034]: pw.core: 0x17b1e130: leaked proxy 0x17ce3770 id:27
maalis 10 10:06:56 procyon-nixos wireplumber[4034]: pw.core: 0x17b1e130: leaked proxy 0x17cab270 id:28
maalis 10 10:06:56 procyon-nixos wireplumber[4034]: pw.core: 0x17b1e130: leaked proxy 0x17cd7520 id:29
maalis 10 10:06:56 procyon-nixos wireplumber[4034]: pw.core: 0x17b1e130: leaked proxy 0x17ceb2a0 id:30
maalis 10 10:06:56 procyon-nixos wireplumber[4034]: pw.core: 0x17b1e130: leaked proxy 0x17ca9000 id:31
maalis 10 10:06:56 procyon-nixos wireplumber[4034]: pw.core: 0x17b1e130: leaked proxy 0x17cd12d0 id:32
maalis 10 10:06:56 procyon-nixos wireplumber[4034]: pw.core: 0x17b1e130: leaked proxy 0x17da0450 id:33
maalis 10 10:06:56 procyon-nixos wireplumber[4034]: pw.core: 0x17b1e130: leaked proxy 0x17da11b0 id:34
maalis 10 10:06:56 procyon-nixos wireplumber[4034]: pw.core: 0x17b1e130: leaked proxy 0x17a2c230 id:35
maalis 10 10:06:56 procyon-nixos wireplumber[4034]: pw.core: 0x17b1e130: leaked proxy 0x17c4aea0 id:36
maalis 10 10:06:56 procyon-nixos wireplumber[4034]: pw.core: 0x17b1e130: leaked proxy 0x17c4afc0 id:37
maalis 10 10:06:56 procyon-nixos wireplumber[4034]: pw.core: 0x17b1e130: leaked proxy 0x17c4b0e0 id:38
maalis 10 10:06:56 procyon-nixos wireplumber[4034]: pw.core: 0x17b1e130: leaked proxy 0x17c38640 id:39
maalis 10 10:06:56 procyon-nixos wireplumber[4034]: pw.core: 0x17b1e130: leaked proxy 0x17c38760 id:40
maalis 10 10:06:56 procyon-nixos wireplumber[4034]: pw.core: 0x17b1e130: leaked proxy 0x17c38880 id:41
maalis 10 10:06:56 procyon-nixos wireplumber[4034]: pw.core: 0x17b1e130: leaked proxy 0x17c389a0 id:42
maalis 10 10:06:56 procyon-nixos wireplumber[4034]: pw.core: 0x17b1e130: leaked proxy 0x17c38ac0 id:43
maalis 10 10:06:56 procyon-nixos wireplumber[4034]: pw.core: 0x17b1e130: leaked proxy 0x17c427d0 id:44
maalis 10 10:06:56 procyon-nixos wireplumber[4034]: pw.core: 0x17b1e130: leaked proxy 0x17c428f0 id:45
maalis 10 10:06:56 procyon-nixos wireplumber[4034]: pw.core: 0x17b1e130: leaked proxy 0x17c42a10 id:46
maalis 10 10:06:56 procyon-nixos wireplumber[4034]: pw.core: 0x17b1e130: leaked proxy 0x17c42b30 id:47
maalis 10 10:06:56 procyon-nixos wireplumber[4034]: pw.core: 0x17b1e130: leaked proxy 0x17c42c50 id:48
maalis 10 10:06:56 procyon-nixos wireplumber[4034]: pw.core: 0x17b1e130: leaked proxy 0x17c49c10 id:49
maalis 10 10:06:56 procyon-nixos wireplumber[4034]: pw.core: 0x17b1e130: leaked proxy 0x17c49d30 id:50
maalis 10 10:06:56 procyon-nixos wireplumber[4034]: pw.core: 0x17b1e130: leaked proxy 0x17c49e50 id:51
maalis 10 10:06:56 procyon-nixos wireplumber[4034]: pw.core: 0x17b1e130: leaked proxy 0x17c49f70 id:52
maalis 10 10:06:56 procyon-nixos wireplumber[4034]: pw.core: 0x17b1e130: leaked proxy 0x17c4a090 id:53
maalis 10 10:06:56 procyon-nixos wireplumber[4034]: pw.core: 0x17b1e130: leaked proxy 0x17da7ec0 id:54
maalis 10 10:06:56 procyon-nixos wireplumber[4034]: pw.core: 0x17b1e130: leaked proxy 0x17da7fe0 id:55
maalis 10 10:06:56 procyon-nixos wireplumber[4034]: pw.core: 0x17b1e130: leaked proxy 0x17da8100 id:56
maalis 10 10:06:56 procyon-nixos wireplumber[4034]: pw.core: 0x17b1e130: leaked proxy 0x17da8220 id:57
maalis 10 10:06:56 procyon-nixos wireplumber[4034]: pw.core: 0x17b1e130: leaked proxy 0x17da8340 id:58
maalis 10 10:06:56 procyon-nixos wireplumber[4034]: pw.core: 0x17b1e130: leaked proxy 0x17c3c850 id:59
maalis 10 10:06:56 procyon-nixos wireplumber[4034]: pw.core: 0x17b1e130: leaked proxy 0x17c3c970 id:60
maalis 10 10:06:56 procyon-nixos wireplumber[4034]: pw.core: 0x17b1e130: leaked proxy 0x17c3ca90 id:61
maalis 10 10:06:56 procyon-nixos bluetoothd[1242]: Endpoint unregistered: sender=:1.118 path=/MediaEndpoint/A2DPSource/ldac
maalis 10 10:06:56 procyon-nixos bluetoothd[1242]: Endpoint unregistered: sender=:1.118 path=/MediaEndpoint/A2DPSink/aptx_hd
maalis 10 10:06:56 procyon-nixos bluetoothd[1242]: Endpoint unregistered: sender=:1.118 path=/MediaEndpoint/A2DPSource/aptx_hd
maalis 10 10:06:56 procyon-nixos bluetoothd[1242]: Endpoint unregistered: sender=:1.118 path=/MediaEndpoint/A2DPSink/aptx
maalis 10 10:06:56 procyon-nixos bluetoothd[1242]: Endpoint unregistered: sender=:1.118 path=/MediaEndpoint/A2DPSource/aptx
maalis 10 10:06:56 procyon-nixos bluetoothd[1242]: Endpoint unregistered: sender=:1.118 path=/MediaEndpoint/A2DPSink/aac
maalis 10 10:06:56 procyon-nixos systemd[2367]: Stopped Multimedia Service Session Manager.
maalis 10 10:06:56 procyon-nixos bluetoothd[1242]: Endpoint unregistered: sender=:1.118 path=/MediaEndpoint/A2DPSource/aac
maalis 10 10:06:56 procyon-nixos bluetoothd[1242]: Endpoint unregistered: sender=:1.118 path=/MediaEndpoint/A2DPSink/opus_g
maalis 10 10:06:56 procyon-nixos bluetoothd[1242]: Endpoint unregistered: sender=:1.118 path=/MediaEndpoint/A2DPSource/opus_g
maalis 10 10:06:56 procyon-nixos bluetoothd[1242]: Endpoint unregistered: sender=:1.118 path=/MediaEndpoint/A2DPSink/sbc
maalis 10 10:06:56 procyon-nixos bluetoothd[1242]: Endpoint unregistered: sender=:1.118 path=/MediaEndpoint/A2DPSource/sbc
maalis 10 10:06:56 procyon-nixos bluetoothd[1242]: Endpoint unregistered: sender=:1.118 path=/MediaEndpoint/A2DPSource/aptx_ll_1
maalis 10 10:06:56 procyon-nixos bluetoothd[1242]: Endpoint unregistered: sender=:1.118 path=/MediaEndpoint/A2DPSource/aptx_ll_0
maalis 10 10:06:56 procyon-nixos bluetoothd[1242]: Endpoint unregistered: sender=:1.118 path=/MediaEndpoint/A2DPSource/aptx_ll_duplex_1
maalis 10 10:06:56 procyon-nixos bluetoothd[1242]: Endpoint unregistered: sender=:1.118 path=/MediaEndpoint/A2DPSource/aptx_ll_duplex_0
maalis 10 10:06:56 procyon-nixos bluetoothd[1242]: Endpoint unregistered: sender=:1.118 path=/MediaEndpoint/A2DPSource/faststream
maalis 10 10:06:56 procyon-nixos bluetoothd[1242]: Endpoint unregistered: sender=:1.118 path=/MediaEndpoint/A2DPSource/faststream_duplex
maalis 10 10:06:56 procyon-nixos bluetoothd[1242]: Endpoint unregistered: sender=:1.118 path=/MediaEndpoint/A2DPSink/opus_05
maalis 10 10:06:56 procyon-nixos bluetoothd[1242]: Endpoint unregistered: sender=:1.118 path=/MediaEndpoint/A2DPSource/opus_05
maalis 10 10:06:56 procyon-nixos bluetoothd[1242]: Endpoint unregistered: sender=:1.118 path=/MediaEndpoint/A2DPSink/opus_05_duplex
maalis 10 10:06:56 procyon-nixos bluetoothd[1242]: Endpoint unregistered: sender=:1.118 path=/MediaEndpoint/A2DPSource/opus_05_duplex
maalis 10 10:06:56 procyon-nixos systemd[2367]: pipewire.service: Scheduled restart job, restart counter is at 2.
maalis 10 10:06:56 procyon-nixos systemd[2367]: Started PipeWire Multimedia Service.
maalis 10 10:06:56 procyon-nixos systemd[2367]: Started Multimedia Service Session Manager.
maalis 10 10:06:56 procyon-nixos wireplumber[6455]: wp-internal-comp-loader: Loading profile 'main'
maalis 10 10:06:56 procyon-nixos rtkit-daemon[1562]: Successfully made thread 6454 of process 6454 owned by '1000' high priority at nice level -11.
maalis 10 10:06:56 procyon-nixos rtkit-daemon[1562]: Successfully made thread 6457 of process 6454 owned by '1000' RT at priority 20.
maalis 10 10:06:56 procyon-nixos rtkit-daemon[1562]: Successfully made thread 6455 of process 6455 owned by '1000' high priority at nice level -11.
maalis 10 10:06:56 procyon-nixos rtkit-daemon[1562]: Successfully made thread 6471 of process 6455 owned by '1000' RT at priority 20.
maalis 10 10:06:57 procyon-nixos bluetoothd[1242]: Endpoint registered: sender=:1.145 path=/MediaEndpoint/A2DPSource/ldac
maalis 10 10:06:57 procyon-nixos bluetoothd[1242]: Endpoint registered: sender=:1.145 path=/MediaEndpoint/A2DPSink/aptx_hd
maalis 10 10:06:57 procyon-nixos bluetoothd[1242]: Endpoint registered: sender=:1.145 path=/MediaEndpoint/A2DPSource/aptx_hd
maalis 10 10:06:57 procyon-nixos bluetoothd[1242]: Endpoint registered: sender=:1.145 path=/MediaEndpoint/A2DPSink/aptx
maalis 10 10:06:57 procyon-nixos bluetoothd[1242]: Endpoint registered: sender=:1.145 path=/MediaEndpoint/A2DPSource/aptx
maalis 10 10:06:57 procyon-nixos bluetoothd[1242]: Endpoint registered: sender=:1.145 path=/MediaEndpoint/A2DPSink/aac
maalis 10 10:06:57 procyon-nixos bluetoothd[1242]: Endpoint registered: sender=:1.145 path=/MediaEndpoint/A2DPSource/aac
maalis 10 10:06:57 procyon-nixos bluetoothd[1242]: Endpoint registered: sender=:1.145 path=/MediaEndpoint/A2DPSink/opus_g
maalis 10 10:06:57 procyon-nixos bluetoothd[1242]: Endpoint registered: sender=:1.145 path=/MediaEndpoint/A2DPSource/opus_g
maalis 10 10:06:57 procyon-nixos bluetoothd[1242]: Endpoint registered: sender=:1.145 path=/MediaEndpoint/A2DPSink/sbc
maalis 10 10:06:57 procyon-nixos bluetoothd[1242]: Endpoint registered: sender=:1.145 path=/MediaEndpoint/A2DPSource/sbc
maalis 10 10:06:57 procyon-nixos bluetoothd[1242]: Endpoint registered: sender=:1.145 path=/MediaEndpoint/A2DPSource/aptx_ll_1
maalis 10 10:06:57 procyon-nixos bluetoothd[1242]: Endpoint registered: sender=:1.145 path=/MediaEndpoint/A2DPSource/aptx_ll_0
maalis 10 10:06:57 procyon-nixos bluetoothd[1242]: Endpoint registered: sender=:1.145 path=/MediaEndpoint/A2DPSource/aptx_ll_duplex_1
maalis 10 10:06:57 procyon-nixos bluetoothd[1242]: Endpoint registered: sender=:1.145 path=/MediaEndpoint/A2DPSource/aptx_ll_duplex_0
maalis 10 10:06:57 procyon-nixos bluetoothd[1242]: Endpoint registered: sender=:1.145 path=/MediaEndpoint/A2DPSource/faststream
maalis 10 10:06:57 procyon-nixos bluetoothd[1242]: Endpoint registered: sender=:1.145 path=/MediaEndpoint/A2DPSource/faststream_duplex
maalis 10 10:06:57 procyon-nixos bluetoothd[1242]: Endpoint registered: sender=:1.145 path=/MediaEndpoint/A2DPSink/opus_05
maalis 10 10:06:57 procyon-nixos bluetoothd[1242]: Endpoint registered: sender=:1.145 path=/MediaEndpoint/A2DPSource/opus_05
maalis 10 10:06:57 procyon-nixos bluetoothd[1242]: Endpoint registered: sender=:1.145 path=/MediaEndpoint/A2DPSink/opus_05_duplex
maalis 10 10:06:57 procyon-nixos bluetoothd[1242]: Endpoint registered: sender=:1.145 path=/MediaEndpoint/A2DPSource/opus_05_duplex
maalis 10 10:06:57 procyon-nixos wireplumber[6455]: [0:34:43.549229131] [6455]  INFO IPAManager ipa_manager.cpp:137 libcamera is not installed. Adding '/nix/store/src/ipa' to the IPA search path
maalis 10 10:06:57 procyon-nixos wireplumber[6455]: [0:34:43.549315829] [6455]  INFO Camera camera_manager.cpp:327 libcamera v0.4.0
maalis 10 10:06:57 procyon-nixos wireplumber[6455]: [0:34:43.559571788] [6478]  WARN CameraSensorProperties camera_sensor_properties.cpp:458 No static properties available for 'ov01a10'
maalis 10 10:06:57 procyon-nixos wireplumber[6455]: [0:34:43.559578486] [6478]  WARN CameraSensorProperties camera_sensor_properties.cpp:460 Please consider updating the camera sensor properties database
maalis 10 10:06:57 procyon-nixos wireplumber[6455]: [0:34:43.560188538] [6478]  WARN IPAProxy ipa_proxy.cpp:160 Configuration file 'ov01a10.yaml' not found for IPA module 'simple', falling back to 'uncalibrated.yaml'
maalis 10 10:06:57 procyon-nixos wireplumber[6455]: [0:34:43.560222029] [6478]  WARN IPASoft soft_simple.cpp:96 IPASoft: Failed to create camera sensor helper for ov01a10
maalis 10 10:06:58 procyon-nixos pipewire[6454]: [0:34:44.649398894] [6454]  INFO IPAManager ipa_manager.cpp:137 libcamera is not installed. Adding '/nix/store/src/ipa' to the IPA search path
maalis 10 10:06:58 procyon-nixos pipewire[6454]: [0:34:44.649494796] [6454]  INFO Camera camera_manager.cpp:327 libcamera v0.4.0
maalis 10 10:06:58 procyon-nixos pipewire[6454]: [0:34:44.660926784] [6481]  WARN CameraSensorProperties camera_sensor_properties.cpp:458 No static properties available for 'ov01a10'
maalis 10 10:06:58 procyon-nixos pipewire[6454]: [0:34:44.660934091] [6481]  WARN CameraSensorProperties camera_sensor_properties.cpp:460 Please consider updating the camera sensor properties database
maalis 10 10:06:58 procyon-nixos pipewire[6454]: [0:34:44.661505074] [6481]  WARN IPAProxy ipa_proxy.cpp:160 Configuration file 'ov01a10.yaml' not found for IPA module 'simple', falling back to 'uncalibrated.yaml'
maalis 10 10:06:58 procyon-nixos pipewire[6454]: [0:34:44.661538119] [6481]  WARN IPASoft soft_simple.cpp:96 IPASoft: Failed to create camera sensor helper for ov01a10
```
It might be that the next libcamera or pipewire update fixes the situation.. Any suggestions?

### Additional information
```
❯ uname -a
Linux procyon-nixos 6.13.5 #1-NixOS SMP PREEMPT_DYNAMIC Thu Feb 27 12:34:22 UTC 2025 x86_64 GNU/Linux

❯ nixos-version
25.05.20250307.36fd87b (Warbler)

❯ lsmod | grep -Ei "int3472|ipu"
intel_ipu6_isys       143360  6
videobuf2_dma_sg       24576  1 intel_ipu6_isys
videobuf2_v4l2         40960  1 intel_ipu6_isys
videobuf2_common       94208  4 videobuf2_v4l2,intel_ipu6_isys,videobuf2_dma_sg,videobuf2_memops
v4l2_fwnode            32768  8 ov01a10,ivsc_csi,intel_ipu6_isys
intel_ipu6             90112  9 intel_ipu6_isys
v4l2_async             32768  4 v4l2_fwnode,ov01a10,ivsc_csi,intel_ipu6_isys
intel_skl_int3472_tps68470    20480  0
ipu_bridge             24576  3 intel_ipu6,ivsc_csi,intel_ipu6_isys
videodev              401408  16 v4l2_async,v4l2_fwnode,videobuf2_v4l2,ov01a10,ivsc_csi,intel_ipu6_isys
mc                     90112  9 v4l2_async,videodev,videobuf2_v4l2,ov01a10,ivsc_csi,intel_ipu6_isys,videobuf2_common
intel_skl_int3472_discrete    28672  0
intel_skl_int3472_common    12288  2 intel_skl_int3472_tps68470,intel_skl_int3472_discrete
led_class              24576  5 videodev,input_leds,iwlmvm,dell_laptop,intel_skl_int3472_discrete

❯ sudo dmesg | grep -Ei "int3472|ipu"
[sudo] erpipehe-käyttäjän salasana: 
[    0.005551] ACPI: SSDT 0x0000000051FDD000 0000F9 (v02 INTEL  IpuSsdt  00001000 INTL 20210930)
[    1.770979] int3472-discrete INT3472:01: INT3472 seems to have no dependents.
[    1.778657] int3472-discrete INT3472:0c: power-enable \_SB.GPI0 pin number mismatch _DSM 20 resource 116
[    1.781425] int3472-discrete INT3472:0c: unknown \_SB.GPI0 pin number mismatch _DSM 4 resource 356
[    1.781430] int3472-discrete INT3472:0c: GPIO type 0x02 unknown; the sensor may not work
[    1.856288] intel-ipu6 0000:00:05.0: enabling device (0000 -> 0002)
[    1.856558] intel-ipu6 0000:00:05.0: IPU6 in secure mode touch 0x80000000 mask 0x0
[    1.861953] intel-ipu6 0000:00:05.0: FW version: 20230925
[    1.862332] intel-ipu6 0000:00:05.0: IPU6 in secure mode touch 0x80000000 mask 0x0
[    1.873388] intel-ipu6 0000:00:05.0: FW version: 20230925
[    1.873678] intel-ipu6 0000:00:05.0: IPU6 in secure mode touch 0x80000000 mask 0x0
[    1.879129] intel-ipu6 0000:00:05.0: FW version: 20230925
[    1.913532] intel-ipu6 0000:00:05.0: IPU6 in secure mode touch 0x80000000 mask 0x0
[    1.919726] intel-ipu6 0000:00:05.0: FW version: 20230925
[    1.921511] intel-ipu6 0000:00:05.0: IPU6 in secure mode touch 0x80000000 mask 0x0
[    1.926958] intel-ipu6 0000:00:05.0: FW version: 20230925
[    1.927520] intel-ipu6 0000:00:05.0: IPU6 in secure mode touch 0x80000000 mask 0x0
[    1.931208] intel-ipu6 0000:00:05.0: FW version: 20230925
[    1.932146] intel-ipu6 0000:00:05.0: IPU6 in secure mode touch 0x80000000 mask 0x0
[    1.936027] intel-ipu6 0000:00:05.0: FW version: 20230925
[    1.938997] intel-ipu6 0000:00:05.0: IPU6 in secure mode touch 0x80000000 mask 0x0
[    1.942590] intel-ipu6 0000:00:05.0: FW version: 20230925
[    2.032582] intel-ipu6 0000:00:05.0: IPU6 in secure mode touch 0x80000000 mask 0x0
[    2.037769] intel-ipu6 0000:00:05.0: FW version: 20230925
[    2.042964] intel-ipu6 0000:00:05.0: IPU6 in secure mode touch 0x80000000 mask 0x0
[    2.048124] intel-ipu6 0000:00:05.0: FW version: 20230925
[    2.169359] intel-ipu6 0000:00:05.0: IPU6 in secure mode touch 0x80000000 mask 0x0
[    2.174299] intel-ipu6 0000:00:05.0: FW version: 20230925
[    2.229684] intel-ipu6 0000:00:05.0: IPU6 in secure mode touch 0x80000000 mask 0x0
[    2.234677] intel-ipu6 0000:00:05.0: FW version: 20230925
[    2.240075] intel-ipu6 0000:00:05.0: IPU6 in secure mode touch 0x80000000 mask 0x0
[    2.245363] intel-ipu6 0000:00:05.0: FW version: 20230925
[    2.308810] intel-ipu6 0000:00:05.0: IPU6 in secure mode touch 0x80000000 mask 0x0
[    2.314870] intel-ipu6 0000:00:05.0: FW version: 20230925
[    2.318025] intel-ipu6 0000:00:05.0: IPU6 in secure mode touch 0x80000000 mask 0x0
[    2.324574] intel-ipu6 0000:00:05.0: FW version: 20230925
[    2.327347] intel-ipu6 0000:00:05.0: IPU6 in secure mode touch 0x80000000 mask 0x0
[    2.334382] intel-ipu6 0000:00:05.0: FW version: 20230925
[    2.337139] intel-ipu6 0000:00:05.0: IPU6 in secure mode touch 0x80000000 mask 0x0
[    2.340393] intel-ipu6 0000:00:05.0: FW version: 20230925
[    2.341062] intel-ipu6 0000:00:05.0: IPU6 in secure mode touch 0x80000000 mask 0x0
[    2.344770] intel-ipu6 0000:00:05.0: FW version: 20230925
[    2.345274] intel-ipu6 0000:00:05.0: IPU6 in secure mode touch 0x80000000 mask 0x0
[    2.348971] intel-ipu6 0000:00:05.0: FW version: 20230925
[    2.349404] intel-ipu6 0000:00:05.0: IPU6 in secure mode touch 0x80000000 mask 0x0
[    2.352584] intel-ipu6 0000:00:05.0: FW version: 20230925
[    2.355933] intel-ipu6 0000:00:05.0: IPU6 in secure mode touch 0x80000000 mask 0x0
[    2.358999] intel-ipu6 0000:00:05.0: FW version: 20230925
[    2.378462] intel-ipu6 0000:00:05.0: IPU6 in secure mode touch 0x80000000 mask 0x0
[    2.381831] intel-ipu6 0000:00:05.0: FW version: 20230925
[    2.385996] intel-ipu6 0000:00:05.0: IPU6 in secure mode touch 0x80000000 mask 0x0
[    2.389361] intel-ipu6 0000:00:05.0: FW version: 20230925
[    2.390119] intel-ipu6 0000:00:05.0: IPU6 in secure mode touch 0x80000000 mask 0x0
[    2.393420] intel-ipu6 0000:00:05.0: FW version: 20230925
[    2.440093] intel-ipu6 0000:00:05.0: IPU6 in secure mode touch 0x80000000 mask 0x0
[    2.443406] intel-ipu6 0000:00:05.0: FW version: 20230925
[    2.620480] intel-ipu6 0000:00:05.0: IPU6 in secure mode touch 0x80000000 mask 0x0
[    2.623298] intel-ipu6 0000:00:05.0: FW version: 20230925
[    2.667023] intel-ipu6 0000:00:05.0: IPU6 in secure mode touch 0x80000000 mask 0x0
[    2.670304] intel-ipu6 0000:00:05.0: FW version: 20230925
[    2.710606] intel-ipu6 0000:00:05.0: IPU6 in secure mode touch 0x80000000 mask 0x0
[    2.715868] intel-ipu6 0000:00:05.0: FW version: 20230925
[    2.720955] intel-ipu6 0000:00:05.0: IPU6 in secure mode touch 0x80000000 mask 0x0
[    2.726767] intel-ipu6 0000:00:05.0: FW version: 20230925
[    2.764103] intel-ipu6 0000:00:05.0: IPU6 in secure mode touch 0x80000000 mask 0x0
[    2.771433] intel-ipu6 0000:00:05.0: FW version: 20230925
[    2.777834] intel-ipu6 0000:00:05.0: IPU6 in secure mode touch 0x80000000 mask 0x0
[    2.780970] intel-ipu6 0000:00:05.0: FW version: 20230925
[    2.796376] intel-ipu6 0000:00:05.0: IPU6 in secure mode touch 0x80000000 mask 0x0
[    2.800134] intel-ipu6 0000:00:05.0: FW version: 20230925
[    2.802015] intel-ipu6 0000:00:05.0: IPU6 in secure mode touch 0x80000000 mask 0x0
[    2.806809] intel-ipu6 0000:00:05.0: FW version: 20230925
[    2.823716] intel-ipu6 0000:00:05.0: IPU6 in secure mode touch 0x80000000 mask 0x0
[    2.828619] intel-ipu6 0000:00:05.0: FW version: 20230925
[    2.829883] intel-ipu6 0000:00:05.0: IPU6 in secure mode touch 0x80000000 mask 0x0
[    2.834445] intel-ipu6 0000:00:05.0: FW version: 20230925
[    2.855758] intel-ipu6 0000:00:05.0: IPU6 in secure mode touch 0x80000000 mask 0x0
[    2.859931] intel-ipu6 0000:00:05.0: FW version: 20230925
[    2.860440] intel-ipu6 0000:00:05.0: IPU6 in secure mode touch 0x80000000 mask 0x0
[    2.864169] intel-ipu6 0000:00:05.0: FW version: 20230925
[    2.866984] intel-ipu6 0000:00:05.0: IPU6 in secure mode touch 0x80000000 mask 0x0
[    2.869982] intel-ipu6 0000:00:05.0: FW version: 20230925
[    2.872147] intel-ipu6 0000:00:05.0: IPU6 in secure mode touch 0x80000000 mask 0x0
[    2.875274] intel-ipu6 0000:00:05.0: FW version: 20230925
[    2.875767] intel-ipu6 0000:00:05.0: IPU6 in secure mode touch 0x80000000 mask 0x0
[    2.880428] intel-ipu6 0000:00:05.0: FW version: 20230925
[    2.934557] intel-ipu6 0000:00:05.0: IPU6 in secure mode touch 0x80000000 mask 0x0
[    2.938712] intel-ipu6 0000:00:05.0: FW version: 20230925
[    3.043724] intel-ipu6 0000:00:05.0: IPU6 in secure mode touch 0x80000000 mask 0x0
[    3.047967] intel-ipu6 0000:00:05.0: FW version: 20230925
[   12.401797] intel-ipu6 0000:00:05.0: IPU6 in secure mode touch 0x80000000 mask 0x0
[   12.416864] intel-ipu6 0000:00:05.0: FW version: 20230925
[   12.417374] intel-ipu6 0000:00:05.0: IPU6 in secure mode touch 0x80000000 mask 0x0
[   12.421072] intel-ipu6 0000:00:05.0: FW version: 20230925
[   12.421469] intel-ipu6 0000:00:05.0: IPU6 in secure mode touch 0x80000000 mask 0x0
[   12.424223] intel-ipu6 0000:00:05.0: FW version: 20230925
[   12.424535] intel-ipu6 0000:00:05.0: IPU6 in secure mode touch 0x80000000 mask 0x0
[   12.427857] intel-ipu6 0000:00:05.0: FW version: 20230925
[   12.428158] intel-ipu6 0000:00:05.0: IPU6 in secure mode touch 0x80000000 mask 0x0
[   12.432464] intel-ipu6 0000:00:05.0: FW version: 20230925
[   12.432770] intel-ipu6 0000:00:05.0: IPU6 in secure mode touch 0x80000000 mask 0x0
[   12.436160] intel-ipu6 0000:00:05.0: FW version: 20230925
[   12.439475] intel-ipu6 0000:00:05.0: IPU6 in secure mode touch 0x80000000 mask 0x0
[   12.442845] intel-ipu6 0000:00:05.0: FW version: 20230925
[   12.443232] intel-ipu6 0000:00:05.0: IPU6 in secure mode touch 0x80000000 mask 0x0
[   12.446139] intel-ipu6 0000:00:05.0: FW version: 20230925
[   12.446528] intel-ipu6 0000:00:05.0: IPU6 in secure mode touch 0x80000000 mask 0x0
[   12.449284] intel-ipu6 0000:00:05.0: FW version: 20230925
[   12.449721] intel-ipu6 0000:00:05.0: IPU6 in secure mode touch 0x80000000 mask 0x0
[   12.452521] intel-ipu6 0000:00:05.0: FW version: 20230925
[   12.452906] intel-ipu6 0000:00:05.0: IPU6 in secure mode touch 0x80000000 mask 0x0
[   12.455534] intel-ipu6 0000:00:05.0: Found supported sensor OVTI01A0:00
[   12.455597] intel-ipu6 0000:00:05.0: Connected 1 cameras
[   12.455830] intel-ipu6 0000:00:05.0: FW version: 20230925
[   12.456841] intel-ipu6 0000:00:05.0: Sending BOOT_LOAD to CSE
[   12.491244] intel-ipu6 0000:00:05.0: Sending AUTHENTICATE_RUN to CSE
[   12.543463] intel-ipu6 0000:00:05.0: CSE authenticate_run done
[   12.543473] intel-ipu6 0000:00:05.0: IPU6-v4[7d19] hardware version 6
[ 1022.578736] intel-ipu6 0000:00:05.0: IPU6 in secure mode

❯ grep -A4 '(CAM' dsdt.dsl
        Device (CAM0)
        {
            Name (_HID, "INT3471")  // _HID: Hardware ID
            Name (_CID, "INT3471")  // _CID: Compatible ID
            Name (_DDN, "IMX135-CRDG2")  // _DDN: DOS Device Name
--
        Device (CAM1)
        {
            Name (_HID, "INT3474")  // _HID: Hardware ID
            Name (_CID, "INT3474")  // _CID: Compatible ID
            Name (_DDN, "OV2740-CRDG2")  // _DDN: DOS Device Name

```
