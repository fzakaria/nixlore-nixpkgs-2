From: "ibrokemypie" <ibrokemypie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Mon, 17 Mar 2025 22:58:39 +0000
Message-ID: <225743.c2731137970@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-2731137970
X-GitHub-Login: ibrokemypie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failing on a thinkpad x1 carbon gen10, opening gnome snapshot causes  pipewire to fully crash.
```
sh-5.2$ uname -a
Linux noodlepad 6.13.5-zen1 #1-NixOS ZEN SMP PREEMPT_DYNAMIC Tue Jan  1 00:00:00 UTC 1980 x86_64 GNU/Linux
```
```
sh-5.2$ nixos-version
25.05pre-git (Warbler)
```
```
sh-5.2$  lsmod | grep -Ei "int3472|ipu"
intel_ipu6_psys       118784  0
intel_ipu6_isys       143360  6
videobuf2_dma_sg       24576  1 intel_ipu6_isys
videobuf2_v4l2         40960  2 intel_ipu6_isys,uvcvideo
videobuf2_common       94208  6 videobuf2_vmalloc,videobuf2_v4l2,intel_ipu6_isys,uvcvideo,videobuf2_dma_sg,videobuf2_memops
intel_skl_int3472_tps68470    20480  0
v4l2_fwnode            32768  7 intel_ipu6_isys,ov2740
v4l2_async             32768  3 v4l2_fwnode,intel_ipu6_isys,ov2740
intel_skl_int3472_discrete    28672  1
intel_ipu6             90112  8 intel_ipu6_isys,intel_ipu6_psys
intel_skl_int3472_common    12288  2 intel_skl_int3472_tps68470,intel_skl_int3472_discrete
ipu_bridge             24576  2 intel_ipu6,intel_ipu6_isys
videodev              397312  26 v4l2_async,v4l2_fwnode,videobuf2_v4l2,v4l2loopback,intel_ipu6_isys,uvcvideo,ov2740
mc                     90112  12 v4l2_async,videodev,snd_usb_audio,videobuf2_v4l2,intel_ipu6_isys,uvcvideo,videobuf2_common,ov2740
led_class              24576  7 snd_hda_codec_generic,videodev,input_leds,libphy,iwlmvm,thinkpad_acpi,intel_skl_int3472_discrete
```
```
sh-5.2$ sudo dmesg | grep -Ei "int3472|ipu"
[    0.010568] ACPI: SSDT 0x000000008F810000 000150 (v02 LENOVO IpuSsdt  00001000 INTL 20200717)
[    9.536846] intel-ipu6 0000:00:05.0: enabling device (0000 -> 0002)
[    9.537070] intel-ipu6 0000:00:05.0: IPU6 in secure mode touch 0x0 mask 0xff
[    9.538683] int3472-discrete INT3472:05: cannot find GPIO chip INTC1096:00, deferring
[    9.546168] int3472-discrete INT3472:05: cannot find GPIO chip INTC1096:00, deferring
[    9.549003] int3472-discrete INT3472:06: cannot find GPIO chip INTC1096:00, deferring
[    9.554301] int3472-discrete INT3472:05: cannot find GPIO chip INTC1096:00, deferring
[    9.557611] int3472-discrete INT3472:06: cannot find GPIO chip INTC1096:00, deferring
[    9.558813] intel-ipu6 0000:00:05.0: FW version: 20230925
[    9.560356] intel-ipu6 0000:00:05.0: Found supported sensor INT3474:01
[    9.560542] intel-ipu6 0000:00:05.0: Connected 1 cameras
[    9.561717] intel-ipu6 0000:00:05.0: Sending BOOT_LOAD to CSE
[    9.562222] int3472-discrete INT3472:05: cannot find GPIO chip INTC1096:00, deferring
[    9.564487] int3472-discrete INT3472:06: cannot find GPIO chip INTC1096:00, deferring
[    9.569677] int3472-discrete INT3472:05: cannot find GPIO chip INTC1096:00, deferring
[    9.570714] intel-ipu6 0000:00:05.0: Sending AUTHENTICATE_RUN to CSE
[    9.571771] int3472-discrete INT3472:06: cannot find GPIO chip INTC1096:00, deferring
[    9.574730] int3472-discrete INT3472:05: cannot find GPIO chip INTC1096:00, deferring
[    9.579675] int3472-discrete INT3472:06: cannot find GPIO chip INTC1096:00, deferring
[    9.582688] int3472-discrete INT3472:05: cannot find GPIO chip INTC1096:00, deferring
[    9.587241] int3472-discrete INT3472:06: cannot find GPIO chip INTC1096:00, deferring
[    9.592906] int3472-discrete INT3472:05: cannot find GPIO chip INTC1096:00, deferring
[    9.593632] int3472-discrete INT3472:06: cannot find GPIO chip INTC1096:00, deferring
[    9.594149] int3472-discrete INT3472:05: cannot find GPIO chip INTC1096:00, deferring
[    9.594767] int3472-discrete INT3472:06: cannot find GPIO chip INTC1096:00, deferring
[    9.610981] int3472-discrete INT3472:05: cannot find GPIO chip INTC1096:00, deferring
[    9.611928] int3472-discrete INT3472:06: cannot find GPIO chip INTC1096:00, deferring
[    9.626731] int3472-discrete INT3472:05: cannot find GPIO chip INTC1096:00, deferring
[    9.627604] int3472-discrete INT3472:06: cannot find GPIO chip INTC1096:00, deferring
[    9.628582] int3472-discrete INT3472:05: cannot find GPIO chip INTC1096:00, deferring
[    9.631908] int3472-discrete INT3472:06: cannot find GPIO chip INTC1096:00, deferring
[    9.637757] intel-ipu6 0000:00:05.0: CSE authenticate_run done
[    9.637793] intel-ipu6 0000:00:05.0: IPU6-v3[465d] hardware version 5
[    9.640370] int3472-discrete INT3472:05: cannot find GPIO chip INTC1096:00, deferring
[    9.646652] int3472-discrete INT3472:06: cannot find GPIO chip INTC1096:00, deferring
[    9.649232] int3472-discrete INT3472:05: cannot find GPIO chip INTC1096:00, deferring
[    9.660971] int3472-discrete INT3472:06: cannot find GPIO chip INTC1096:00, deferring
[    9.663721] int3472-discrete INT3472:05: cannot find GPIO chip INTC1096:00, deferring
[    9.667746] int3472-discrete INT3472:06: cannot find GPIO chip INTC1096:00, deferring
[    9.671715] int3472-discrete INT3472:05: cannot find GPIO chip INTC1096:00, deferring
[    9.676797] int3472-discrete INT3472:06: cannot find GPIO chip INTC1096:00, deferring
[    9.677909] int3472-discrete INT3472:05: cannot find GPIO chip INTC1096:00, deferring
[    9.681003] int3472-discrete INT3472:06: cannot find GPIO chip INTC1096:00, deferring
[    9.684859] int3472-discrete INT3472:05: cannot find GPIO chip INTC1096:00, deferring
[    9.687134] int3472-discrete INT3472:06: cannot find GPIO chip INTC1096:00, deferring
[    9.899274] int3472-discrete INT3472:05: cannot find GPIO chip INTC1096:00, deferring
[    9.912658] int3472-discrete INT3472:06: cannot find GPIO chip INTC1096:00, deferring
[    9.957088] int3472-discrete INT3472:05: cannot find GPIO chip INTC1096:00, deferring
[    9.975495] int3472-discrete INT3472:06: cannot find GPIO chip INTC1096:00, deferring
[    9.990729] int3472-discrete INT3472:05: cannot find GPIO chip INTC1096:00, deferring
[   10.007177] int3472-discrete INT3472:06: cannot find GPIO chip INTC1096:00, deferring
[   10.023712] int3472-discrete INT3472:05: cannot find GPIO chip INTC1096:00, deferring
[   10.094332] int3472-discrete INT3472:06: cannot find GPIO chip INTC1096:00, deferring
[   10.111045] intel_ipu6_psys.psys intel_ipu6.psys.40: pkg_dir entry count:8
[   10.111204] intel_ipu6_psys.psys intel_ipu6.psys.40: psys probe minor: 0
[   10.111774] int3472-discrete INT3472:05: cannot find GPIO chip INTC1096:00, deferring
[   10.123233] int3472-discrete INT3472:06: cannot find GPIO chip INTC1096:00, deferring
[   10.140390] int3472-discrete INT3472:05: cannot find GPIO chip INTC1096:00, deferring
[   10.356517] int3472-discrete INT3472:06: cannot find GPIO chip INTC1096:00, deferring
[   10.377055] int3472-discrete INT3472:05: cannot find GPIO chip INTC1096:00, deferring
[   10.480122] int3472-discrete INT3472:06: cannot find GPIO chip INTC1096:00, deferring
[   10.503126] int3472-discrete INT3472:05: cannot find GPIO chip INTC1096:00, deferring
[   10.521482] int3472-discrete INT3472:06: cannot find GPIO chip INTC1096:00, deferring
[   10.535186] int3472-discrete INT3472:05: cannot find GPIO chip INTC1096:00, deferring
[   10.550493] int3472-discrete INT3472:06: cannot find GPIO chip INTC1096:00, deferring
[   10.563086] int3472-discrete INT3472:05: cannot find GPIO chip INTC1096:00, deferring
[   10.580588] int3472-discrete INT3472:06: cannot find GPIO chip INTC1096:00, deferring
[   11.084295] int3472-discrete INT3472:05: cannot find GPIO chip INTC1096:00, deferring
[   11.094743] int3472-discrete INT3472:06: cannot find GPIO chip INTC1096:00, deferring
[   11.104634] int3472-discrete INT3472:05: cannot find GPIO chip INTC1096:00, deferring
[   11.112319] int3472-discrete INT3472:06: cannot find GPIO chip INTC1096:00, deferring
[   11.123294] int3472-discrete INT3472:05: cannot find GPIO chip INTC1096:00, deferring
[   11.133184] int3472-discrete INT3472:06: cannot find GPIO chip INTC1096:00, deferring
[   11.144610] int3472-discrete INT3472:05: cannot find GPIO chip INTC1096:00, deferring
[   11.154313] int3472-discrete INT3472:06: cannot find GPIO chip INTC1096:00, deferring
[   11.164581] int3472-discrete INT3472:05: cannot find GPIO chip INTC1096:00, deferring
[ 1606.823950] intel_ipu6_isys.isys intel_ipu6.isys.40: csi2-1 error: Payload checksum (CRC) error
[ 1607.223692] intel_ipu6_isys.isys intel_ipu6.isys.40: csi2-1 error: Single packet header error corrected
[ 1607.223732] intel_ipu6_isys.isys intel_ipu6.isys.40: csi2-1 error: Payload checksum (CRC) error
[ 1607.223746] intel_ipu6_isys.isys intel_ipu6.isys.40: csi2-1 error: Transfer FIFO overflow
[ 1607.223757] intel_ipu6_isys.isys intel_ipu6.isys.40: csi2-1 error: Incomplete long packet detected
[ 1607.223763] intel_ipu6_isys.isys intel_ipu6.isys.40: csi2-1 error: Frame sync error
[ 1607.223764] intel_ipu6_isys.isys intel_ipu6.isys.40: csi2-1 error: Inter-frame long packet discarded
[ 1607.286301] intel_ipu6_isys.isys intel_ipu6.isys.40: csi2-1 error: Inter-frame short packet discarded
[ 1607.286309] intel_ipu6_isys.isys intel_ipu6.isys.40: csi2-1 error: Inter-frame long packet discarded
[ 1607.396701] intel_ipu6_isys.isys intel_ipu6.isys.40: csi2-1 error: Transfer FIFO overflow
[ 1609.879278] intel_ipu6_isys.isys intel_ipu6.isys.40: stream stop time out
[ 1609.973436] intel_ipu6_isys.isys intel_ipu6.isys.40: stream close error: 3
```
Journal:
```
Mar 18 09:54:06 noodlepad pipewire[3622]: [0:26:46.196226515] [3622]  INFO Camera camera.cpp:1202 configuring streams: (0) 1920x1080-ABGR8888
Mar 18 09:54:06 noodlepad pipewire[3622]: [0:26:46.196392374] [3757]  WARN CameraSensor camera_sensor_legacy.cpp:501 'ov2740 17-0036': No sensor delays found in static properties. Assuming unverified defaults.
Mar 18 09:54:06 noodlepad pipewire[3622]: [0:26:46.196445109] [3757]  INFO IPASoft soft_simple.cpp:251 IPASoft: Exposure 4-1102, gain 1-15.4922 (0.144922)
Mar 18 09:54:06 noodlepad kernel: intel_ipu6_isys.isys intel_ipu6.isys.40: csi2-1 error: Payload checksum (CRC) error
Mar 18 09:54:06 noodlepad kernel: intel_ipu6_isys.isys intel_ipu6.isys.40: csi2-1 error: Single packet header error corrected
Mar 18 09:54:06 noodlepad kernel: intel_ipu6_isys.isys intel_ipu6.isys.40: csi2-1 error: Payload checksum (CRC) error
Mar 18 09:54:06 noodlepad kernel: intel_ipu6_isys.isys intel_ipu6.isys.40: csi2-1 error: Transfer FIFO overflow
Mar 18 09:54:06 noodlepad kernel: intel_ipu6_isys.isys intel_ipu6.isys.40: csi2-1 error: Incomplete long packet detected
Mar 18 09:54:06 noodlepad kernel: intel_ipu6_isys.isys intel_ipu6.isys.40: csi2-1 error: Frame sync error
Mar 18 09:54:06 noodlepad kernel: intel_ipu6_isys.isys intel_ipu6.isys.40: csi2-1 error: Inter-frame long packet discarded
Mar 18 09:54:06 noodlepad kernel: intel_ipu6_isys.isys intel_ipu6.isys.40: csi2-1 error: Inter-frame short packet discarded
Mar 18 09:54:06 noodlepad kernel: intel_ipu6_isys.isys intel_ipu6.isys.40: csi2-1 error: Inter-frame long packet discarded
Mar 18 09:54:06 noodlepad kernel: intel_ipu6_isys.isys intel_ipu6.isys.40: csi2-1 error: Transfer FIFO overflow
Mar 18 09:54:07 noodlepad pipewire[3622]: pipewire: ../include/libcamera/controls.h:189: T libcamera::ControlValue::get() const [with T = int; typename std::enable_if<((! libcamera::details::is_span<U>::value) && (! std::is_same<std::__cxx11::basic_string<char>, typename std::remove_cv< <template-parameter-1-1> >::type>::value)), std::nullptr_t>::type <anonymous> = nullptr]: Assertion `type_ == details::control_type<std::remove_cv_t<T>>::value' failed.
Mar 18 09:54:07 noodlepad systemd-coredump[43739]: Process 3622 (pipewire) of user 1000 terminated abnormally with signal 6/ABRT, processing...
Mar 18 09:54:07 noodlepad systemd[1]: Created slice Slice /system/systemd-coredump.
Mar 18 09:54:07 noodlepad systemd[1]: Started Process Core Dump (PID 43739/UID 0).
Mar 18 09:54:07 noodlepad systemd-timesyncd[544]: Contacted time server [2407:6180:0:a::123:1]:123 (2.nixos.pool.ntp.org).
Mar 18 09:54:07 noodlepad systemd-timesyncd[544]: Contacted time server [2407:6180:0:a::123:1]:123 (2.nixos.pool.ntp.org).
Mar 18 09:54:07 noodlepad systemd-coredump[43740]: Process 3622 (pipewire) of user 1000 dumped core.
                                                   
                                                   Module libspa-audiomixer.so without build-id.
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
                                                   Module libspa-v4l2.so without build-id.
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
                                                   Stack trace of thread 43732:
                                                   #0  0x00007f514249916c __pthread_kill_implementation (libc.so.6 + 0x9916c)
                                                   #1  0x00007f5142440e86 raise (libc.so.6 + 0x40e86)
                                                   #2  0x00007f514242893a abort (libc.so.6 + 0x2893a)
                                                   #3  0x00007f514242885e __assert_fail_base.cold (libc.so.6 + 0x2885e)
                                                   #4  0x00007f51424390a6 __assert_fail (libc.so.6 + 0x390a6)
                                                   #5  0x00007f513b5efd88 _ZN9libcamera3ipa4soft13IPASoftSimple12processStatsEjjRKNS_11ControlListE (ipa_soft_simple.so + 0x18d88)
                                                   #6  0x00007f513b9f5aa4 _ZN9libcamera6Object7messageEPNS_7MessageE (libcamera-base.so.0.4 + 0x12aa4)
                                                   #7  0x00007f513ba030cc _ZN9libcamera6Thread16dispatchMessagesENS_7Message4TypeE (libcamera-base.so.0.4 + 0x200cc)
                                                   #8  0x00007f513b9f93a2 _ZN9libcamera19EventDispatcherPoll13processEventsEv (libcamera-base.so.0.4 + 0x163a2)
                                                   #9  0x00007f513ba02cc9 _ZN9libcamera6Thread4execEv (libcamera-base.so.0.4 + 0x1fcc9)
                                                   #10 0x00007f513b6ed0a4 execute_native_thread_routine (libstdc++.so.6 + 0xed0a4)
                                                   #11 0x00007f51424972e3 start_thread (libc.so.6 + 0x972e3)
                                                   #12 0x00007f514251b0d4 __clone (libc.so.6 + 0x11b0d4)
                                                   
                                                   Stack trace of thread 3629:
                                                   #0  0x00007f514251b7de epoll_wait (libc.so.6 + 0x11b7de)
                                                   #1  0x00007f51426bcf42 impl_pollfd_wait (libspa-support.so + 0x19f42)
                                                   #2  0x00007f51426aca25 loop_iterate (libspa-support.so + 0x9a25)
                                                   #3  0x00007f5142774655 do_loop (libpipewire-0.3.so.0 + 0xaa655)
                                                   #4  0x00007f51424972e3 start_thread (libc.so.6 + 0x972e3)
                                                   #5  0x00007f514251b0d4 __clone (libc.so.6 + 0x11b0d4)
                                                   
                                                   Stack trace of thread 3755:
                                                   #0  0x00007f5142518f5d syscall (libc.so.6 + 0x118f5d)
                                                   #1  0x00007f513b935d1e ust_listener_thread (liblttng-ust.so.1 + 0x13d1e)
                                                   #2  0x00007f51424972e3 start_thread (libc.so.6 + 0x972e3)
                                                   #3  0x00007f514251b0d4 __clone (libc.so.6 + 0x11b0d4)
                                                   
                                                   Stack trace of thread 3631:
                                                   #0  0x00007f514251b7de epoll_wait (libc.so.6 + 0x11b7de)
                                                   #1  0x00007f51426bcf42 impl_pollfd_wait (libspa-support.so + 0x19f42)
                                                   #2  0x00007f51426aca25 loop_iterate (libspa-support.so + 0x9a25)
                                                   #3  0x00007f51427071e0 do_loop (libpipewire-0.3.so.0 + 0x3d1e0)
                                                   #4  0x00007f51424972e3 start_thread (libc.so.6 + 0x972e3)
                                                   #5  0x00007f514251b0d4 __clone (libc.so.6 + 0x11b0d4)
                                                   
                                                   Stack trace of thread 43733:
                                                   #0  0x00007f514250d34e ppoll (libc.so.6 + 0x10d34e)
                                                   #1  0x00007f513b9f8d07 _ZN9libcamera19EventDispatcherPoll4pollEPSt6vectorI6pollfdSaIS2_EE (libcamera-base.so.0.4 + 0x15d07)
                                                   #2  0x00007f513b9f94f9 _ZN9libcamera19EventDispatcherPoll13processEventsEv (libcamera-base.so.0.4 + 0x164f9)
                                                   #3  0x00007f513ba02cc9 _ZN9libcamera6Thread4execEv (libcamera-base.so.0.4 + 0x1fcc9)
                                                   #4  0x00007f513b6ed0a4 execute_native_thread_routine (libstdc++.so.6 + 0xed0a4)
                                                   #5  0x00007f51424972e3 start_thread (libc.so.6 + 0x972e3)
                                                   #6  0x00007f514251b0d4 __clone (libc.so.6 + 0x11b0d4)
                                                   
                                                   Stack trace of thread 3636:
                                                   #0  0x00007f514251b7de epoll_wait (libc.so.6 + 0x11b7de)
                                                   #1  0x00007f51426bcf42 impl_pollfd_wait (libspa-support.so + 0x19f42)
                                                   #2  0x00007f51426aca25 loop_iterate (libspa-support.so + 0x9a25)
                                                   #3  0x00007f5142774655 do_loop (libpipewire-0.3.so.0 + 0xaa655)
                                                   #4  0x00007f51424972e3 start_thread (libc.so.6 + 0x972e3)
                                                   #5  0x00007f514251b0d4 __clone (libc.so.6 + 0x11b0d4)
                                                   
                                                   Stack trace of thread 3622:
                                                   #0  0x00007f514251b7de epoll_wait (libc.so.6 + 0x11b7de)
                                                   #1  0x00007f51426bcf42 impl_pollfd_wait (libspa-support.so + 0x19f42)
                                                   #2  0x00007f51426aca25 loop_iterate (libspa-support.so + 0x9a25)
                                                   #3  0x00007f514272f734 pw_main_loop_run (libpipewire-0.3.so.0 + 0x65734)
                                                   #4  0x000064b233e586df n/a (n/a + 0x0)
                                                   ELF object binary architecture: AMD x86-64
Mar 18 09:54:07 noodlepad systemd[1]: systemd-coredump@0-43739-0.service: Deactivated successfully.
Mar 18 09:54:07 noodlepad systemd[1]: systemd-coredump@0-43739-0.service: Consumed 145ms CPU time, 92.1M memory peak, 2.1M read from disk, 1.9M written to disk.
Mar 18 09:54:09 noodlepad kernel: intel_ipu6_isys.isys intel_ipu6.isys.40: stream stop time out
Mar 18 09:54:09 noodlepad kernel: intel_ipu6_isys.isys intel_ipu6.isys.40: stream close error: 3
Mar 18 09:54:09 noodlepad systemd[3287]: pipewire.service: Main process exited, code=dumped, status=6/ABRT
Mar 18 09:54:09 noodlepad wireplumber[3623]: pw.core: 0x3e922330: leaked proxy 0x3e936e40 id:3
Mar 18 09:54:09 noodlepad bluetoothd[1436]: Endpoint unregistered: sender=:1.38 path=/MediaEndpoint/A2DPSource/ldac
Mar 18 09:54:09 noodlepad wireplumber[3623]: pw.core: 0x3e922330: leaked proxy 0x3ea1a220 id:4
Mar 18 09:54:09 noodlepad bluetoothd[1436]: Endpoint unregistered: sender=:1.38 path=/MediaEndpoint/A2DPSink/aptx_hd
Mar 18 09:54:09 noodlepad wireplumber[3623]: pw.core: 0x3e922330: leaked proxy 0x3ea1a340 id:5
Mar 18 09:54:09 noodlepad bluetoothd[1436]: Endpoint unregistered: sender=:1.38 path=/MediaEndpoint/A2DPSource/aptx_hd
Mar 18 09:54:09 noodlepad wireplumber[3623]: pw.core: 0x3e922330: leaked proxy 0x3ea1a460 id:6
Mar 18 09:54:09 noodlepad bluetoothd[1436]: Endpoint unregistered: sender=:1.38 path=/MediaEndpoint/A2DPSink/aptx
Mar 18 09:54:09 noodlepad wireplumber[3623]: pw.core: 0x3e922330: leaked proxy 0x3ea1a660 id:7
Mar 18 09:54:09 noodlepad bluetoothd[1436]: Endpoint unregistered: sender=:1.38 path=/MediaEndpoint/A2DPSource/aptx
Mar 18 09:54:09 noodlepad wireplumber[3623]: pw.core: 0x3e922330: leaked proxy 0x3eb3d250 id:9
Mar 18 09:54:09 noodlepad bluetoothd[1436]: Endpoint unregistered: sender=:1.38 path=/MediaEndpoint/A2DPSink/aac
Mar 18 09:54:09 noodlepad wireplumber[3623]: pw.core: 0x3e922330: leaked proxy 0x3ea30f00 id:12
Mar 18 09:54:09 noodlepad bluetoothd[1436]: Endpoint unregistered: sender=:1.38 path=/MediaEndpoint/A2DPSource/aac
Mar 18 09:54:09 noodlepad wireplumber[3623]: pw.core: 0x3e922330: leaked proxy 0x3eb4c470 id:13
Mar 18 09:54:09 noodlepad bluetoothd[1436]: Endpoint unregistered: sender=:1.38 path=/MediaEndpoint/A2DPSink/opus_g
Mar 18 09:54:09 noodlepad wireplumber[3623]: pw.core: 0x3e922330: leaked proxy 0x3eb4bf60 id:14
Mar 18 09:54:09 noodlepad bluetoothd[1436]: Endpoint unregistered: sender=:1.38 path=/MediaEndpoint/A2DPSource/opus_g
Mar 18 09:54:09 noodlepad wireplumber[3623]: pw.core: 0x3e922330: leaked proxy 0x3eade0d0 id:15
Mar 18 09:54:09 noodlepad bluetoothd[1436]: Endpoint unregistered: sender=:1.38 path=/MediaEndpoint/A2DPSink/sbc
Mar 18 09:54:09 noodlepad wireplumber[3623]: pw.core: 0x3e922330: leaked proxy 0x3e9a7e90 id:16
Mar 18 09:54:09 noodlepad bluetoothd[1436]: Endpoint unregistered: sender=:1.38 path=/MediaEndpoint/A2DPSource/sbc
Mar 18 09:54:09 noodlepad wireplumber[3623]: pw.core: 0x3e922330: leaked proxy 0x3ea80070 id:17
Mar 18 09:54:09 noodlepad bluetoothd[1436]: Endpoint unregistered: sender=:1.38 path=/MediaEndpoint/A2DPSource/aptx_ll_1
Mar 18 09:54:09 noodlepad wireplumber[3623]: pw.core: 0x3e922330: leaked proxy 0x3ea6ca00 id:18
Mar 18 09:54:09 noodlepad bluetoothd[1436]: Endpoint unregistered: sender=:1.38 path=/MediaEndpoint/A2DPSource/aptx_ll_0
Mar 18 09:54:09 noodlepad wireplumber[3623]: pw.core: 0x3e922330: leaked proxy 0x3eb6ee60 id:19
Mar 18 09:54:09 noodlepad bluetoothd[1436]: Endpoint unregistered: sender=:1.38 path=/MediaEndpoint/A2DPSource/aptx_ll_duplex_1
Mar 18 09:54:09 noodlepad wireplumber[3623]: pw.core: 0x3e922330: leaked proxy 0x3e885e10 id:20
Mar 18 09:54:09 noodlepad bluetoothd[1436]: Endpoint unregistered: sender=:1.38 path=/MediaEndpoint/A2DPSource/aptx_ll_duplex_0
Mar 18 09:54:09 noodlepad wireplumber[3623]: pw.core: 0x3e922330: leaked proxy 0x3ea34540 id:21
Mar 18 09:54:09 noodlepad bluetoothd[1436]: Endpoint unregistered: sender=:1.38 path=/MediaEndpoint/A2DPSource/faststream
Mar 18 09:54:09 noodlepad wireplumber[3623]: pw.core: 0x3e922330: leaked proxy 0x3eb21ef0 id:22
Mar 18 09:54:09 noodlepad bluetoothd[1436]: Endpoint unregistered: sender=:1.38 path=/MediaEndpoint/A2DPSource/faststream_duplex
Mar 18 09:54:09 noodlepad wireplumber[3623]: pw.core: 0x3e922330: leaked proxy 0x3ea6df70 id:23
Mar 18 09:54:09 noodlepad bluetoothd[1436]: Endpoint unregistered: sender=:1.38 path=/MediaEndpoint/A2DPSink/opus_05
Mar 18 09:54:09 noodlepad wireplumber[3623]: pw.core: 0x3e922330: leaked proxy 0x3e9909b0 id:24
Mar 18 09:54:09 noodlepad bluetoothd[1436]: Endpoint unregistered: sender=:1.38 path=/MediaEndpoint/A2DPSource/opus_05
Mar 18 09:54:09 noodlepad wireplumber[3623]: pw.core: 0x3e922330: leaked proxy 0x3ea72d20 id:25
Mar 18 09:54:09 noodlepad bluetoothd[1436]: Endpoint unregistered: sender=:1.38 path=/MediaEndpoint/A2DPSink/opus_05_duplex
Mar 18 09:54:09 noodlepad wireplumber[3623]: pw.core: 0x3e922330: leaked proxy 0x3ea56870 id:26
Mar 18 09:54:09 noodlepad bluetoothd[1436]: Endpoint unregistered: sender=:1.38 path=/MediaEndpoint/A2DPSource/opus_05_duplex
Mar 18 09:54:09 noodlepad wireplumber[3623]: pw.core: 0x3e922330: leaked proxy 0x3ea52520 id:27
Mar 18 09:54:09 noodlepad wireplumber[3623]: pw.core: 0x3e922330: leaked proxy 0x3e9a7cd0 id:28
Mar 18 09:54:09 noodlepad wireplumber[3623]: pw.core: 0x3e922330: leaked proxy 0x3eb71ee0 id:29
Mar 18 09:54:09 noodlepad wireplumber[3623]: pw.core: 0x3e922330: leaked proxy 0x3ea70aa0 id:30
Mar 18 09:54:09 noodlepad wireplumber[3623]: pw.core: 0x3e922330: leaked proxy 0x3e9906c0 id:31
Mar 18 09:54:09 noodlepad wireplumber[3623]: pw.core: 0x3e922330: leaked proxy 0x3e9901b0 id:32
Mar 18 09:54:09 noodlepad wireplumber[3623]: pw.core: 0x3e922330: leaked proxy 0x3e9afc60 id:33
Mar 18 09:54:09 noodlepad wireplumber[3623]: pw.core: 0x3e922330: leaked proxy 0x3ea6d530 id:34
Mar 18 09:54:09 noodlepad wireplumber[3623]: pw.core: 0x3e922330: leaked proxy 0x3ea216b0 id:35
Mar 18 09:54:09 noodlepad wireplumber[3623]: pw.core: 0x3e922330: leaked proxy 0x3eaedd80 id:36
Mar 18 09:54:09 noodlepad wireplumber[3623]: pw.core: 0x3e922330: leaked proxy 0x3eb434d0 id:37
Mar 18 09:54:09 noodlepad wireplumber[3623]: pw.core: 0x3e922330: leaked proxy 0x3ea6d060 id:38
Mar 18 09:54:09 noodlepad wireplumber[3623]: pw.core: 0x3e922330: leaked proxy 0x3eb418f0 id:39
Mar 18 09:54:09 noodlepad wireplumber[3623]: pw.core: 0x3e922330: leaked proxy 0x3eb1e760 id:40
Mar 18 09:54:09 noodlepad wireplumber[3623]: pw.core: 0x3e922330: leaked proxy 0x3eadde00 id:41
Mar 18 09:54:09 noodlepad wireplumber[3623]: pw.core: 0x3e922330: leaked proxy 0x3eb51cf0 id:42
Mar 18 09:54:09 noodlepad wireplumber[3623]: pw.core: 0x3e922330: leaked proxy 0x3ea30880 id:43
Mar 18 09:54:09 noodlepad wireplumber[3623]: pw.core: 0x3e922330: leaked proxy 0x3eb6fd80 id:44
Mar 18 09:54:09 noodlepad wireplumber[3623]: pw.core: 0x3e922330: leaked proxy 0x3eb6ffb0 id:45
Mar 18 09:54:09 noodlepad wireplumber[3623]: pw.core: 0x3e922330: leaked proxy 0x3eb70970 id:46
Mar 18 09:54:09 noodlepad wireplumber[3623]: pw.core: 0x3e922330: leaked proxy 0x3e8a0c90 id:49
Mar 18 09:54:09 noodlepad wireplumber[3623]: pw.core: 0x3e922330: leaked proxy 0x3e8a0db0 id:50
Mar 18 09:54:09 noodlepad wireplumber[3623]: pw.core: 0x3e922330: leaked proxy 0x3ec375f0 id:61
Mar 18 09:54:09 noodlepad systemd[3287]: pipewire.service: Failed with result 'core-dump'.
Mar 18 09:54:09 noodlepad systemd[3287]: pipewire.service: Consumed 12.265s CPU time, 47.8M memory peak.
Mar 18 09:54:09 noodlepad systemd[3287]: Stopping Multimedia Service Session Manager...
Mar 18 09:54:09 noodlepad wireplumber[3623]: wireplumber: disconnected from pipewire
Mar 18 09:54:09 noodlepad systemd[3287]: Stopped Multimedia Service Session Manager.
Mar 18 09:54:09 noodlepad systemd[3287]: wireplumber.service: Consumed 1.566s CPU time, 23.2M memory peak.
Mar 18 09:54:09 noodlepad systemd[3287]: pipewire.service: Scheduled restart job, restart counter is at 1.
Mar 18 09:54:09 noodlepad systemd[3287]: Started PipeWire Multimedia Service.
Mar 18 09:54:09 noodlepad systemd[3287]: Started Multimedia Service Session Manager.
Mar 18 09:54:09 noodlepad wireplumber[43758]: wp-internal-comp-loader: Loading profile 'main'
Mar 18 09:54:09 noodlepad rtkit-daemon[3607]: Successfully made thread 43758 of process 43758 owned by '1000' high priority at nice level -11.
Mar 18 09:54:09 noodlepad rtkit-daemon[3607]: Successfully made thread 43757 of process 43757 owned by '1000' high priority at nice level -11.
Mar 18 09:54:09 noodlepad rtkit-daemon[3607]: Successfully made thread 43762 of process 43757 owned by '1000' RT at priority 20.
Mar 18 09:54:09 noodlepad rtkit-daemon[3607]: Successfully made thread 43768 of process 43758 owned by '1000' RT at priority 20.
Mar 18 09:54:09 noodlepad .nm-applet-wrap[3448]: gtk_widget_get_scale_factor: assertion 'GTK_IS_WIDGET (widget)' failed
Mar 18 09:54:09 noodlepad .nm-applet-wrap[3448]: gtk_widget_get_scale_factor: assertion 'GTK_IS_WIDGET (widget)' failed
Mar 18 09:54:10 noodlepad bluetoothd[1436]: Endpoint registered: sender=:1.108 path=/MediaEndpoint/A2DPSource/ldac
Mar 18 09:54:10 noodlepad bluetoothd[1436]: Endpoint registered: sender=:1.108 path=/MediaEndpoint/A2DPSink/aptx_hd
Mar 18 09:54:10 noodlepad bluetoothd[1436]: Endpoint registered: sender=:1.108 path=/MediaEndpoint/A2DPSource/aptx_hd
Mar 18 09:54:10 noodlepad bluetoothd[1436]: Endpoint registered: sender=:1.108 path=/MediaEndpoint/A2DPSink/aptx
Mar 18 09:54:10 noodlepad bluetoothd[1436]: Endpoint registered: sender=:1.108 path=/MediaEndpoint/A2DPSource/aptx
Mar 18 09:54:10 noodlepad bluetoothd[1436]: Endpoint registered: sender=:1.108 path=/MediaEndpoint/A2DPSink/aac
Mar 18 09:54:10 noodlepad bluetoothd[1436]: Endpoint registered: sender=:1.108 path=/MediaEndpoint/A2DPSource/aac
Mar 18 09:54:10 noodlepad bluetoothd[1436]: Endpoint registered: sender=:1.108 path=/MediaEndpoint/A2DPSink/opus_g
Mar 18 09:54:10 noodlepad bluetoothd[1436]: Endpoint registered: sender=:1.108 path=/MediaEndpoint/A2DPSource/opus_g
Mar 18 09:54:10 noodlepad bluetoothd[1436]: Endpoint registered: sender=:1.108 path=/MediaEndpoint/A2DPSink/sbc
Mar 18 09:54:10 noodlepad bluetoothd[1436]: Endpoint registered: sender=:1.108 path=/MediaEndpoint/A2DPSource/sbc
Mar 18 09:54:10 noodlepad bluetoothd[1436]: Endpoint registered: sender=:1.108 path=/MediaEndpoint/A2DPSource/aptx_ll_1
Mar 18 09:54:10 noodlepad bluetoothd[1436]: Endpoint registered: sender=:1.108 path=/MediaEndpoint/A2DPSource/aptx_ll_0
Mar 18 09:54:10 noodlepad bluetoothd[1436]: Endpoint registered: sender=:1.108 path=/MediaEndpoint/A2DPSource/aptx_ll_duplex_1
Mar 18 09:54:10 noodlepad bluetoothd[1436]: Endpoint registered: sender=:1.108 path=/MediaEndpoint/A2DPSource/aptx_ll_duplex_0
Mar 18 09:54:10 noodlepad bluetoothd[1436]: Endpoint registered: sender=:1.108 path=/MediaEndpoint/A2DPSource/faststream
Mar 18 09:54:10 noodlepad bluetoothd[1436]: Endpoint registered: sender=:1.108 path=/MediaEndpoint/A2DPSource/faststream_duplex
Mar 18 09:54:10 noodlepad bluetoothd[1436]: Endpoint registered: sender=:1.108 path=/MediaEndpoint/A2DPSink/opus_05
Mar 18 09:54:10 noodlepad bluetoothd[1436]: Endpoint registered: sender=:1.108 path=/MediaEndpoint/A2DPSource/opus_05
Mar 18 09:54:10 noodlepad bluetoothd[1436]: Endpoint registered: sender=:1.108 path=/MediaEndpoint/A2DPSink/opus_05_duplex
Mar 18 09:54:10 noodlepad bluetoothd[1436]: Endpoint registered: sender=:1.108 path=/MediaEndpoint/A2DPSource/opus_05_duplex
Mar 18 09:54:10 noodlepad wireplumber[43758]: spa.v4l2: Cannot open '/dev/video0': 16, Device or resource busy
Mar 18 09:54:10 noodlepad wireplumber[43758]: [0:26:50.758711247] [43758]  INFO IPAManager ipa_manager.cpp:137 libcamera is not installed. Adding '/nix/store/src/ipa' to the IPA search path
Mar 18 09:54:10 noodlepad wireplumber[43758]: [0:26:50.758822331] [43758]  INFO Camera camera_manager.cpp:327 libcamera v0.4.0
Mar 18 09:54:10 noodlepad wireplumber[43758]: [0:26:50.765904865] [43781]  WARN CameraSensor camera_sensor_legacy.cpp:354 'ov2740 17-0036': Recommended V4L2 control 0x009a0922 not supported
Mar 18 09:54:10 noodlepad wireplumber[43758]: [0:26:50.765913538] [43781] ERROR V4L2 v4l2_subdevice.cpp:1127 'ov2740 17-0036': Unable to get rectangle 2 on pad 0/0: Inappropriate ioctl for device
Mar 18 09:54:10 noodlepad wireplumber[43758]: [0:26:50.765919253] [43781]  WARN CameraSensor camera_sensor_legacy.cpp:401 'ov2740 17-0036': The PixelArraySize property has been defaulted to 1932x1092
Mar 18 09:54:10 noodlepad wireplumber[43758]: [0:26:50.765921629] [43781] ERROR V4L2 v4l2_subdevice.cpp:1127 'ov2740 17-0036': Unable to get rectangle 1 on pad 0/0: Inappropriate ioctl for device
Mar 18 09:54:10 noodlepad wireplumber[43758]: [0:26:50.765923610] [43781]  WARN CameraSensor camera_sensor_legacy.cpp:412 'ov2740 17-0036': The PixelArrayActiveAreas property has been defaulted to (0, 0)/1932x1092
Mar 18 09:54:10 noodlepad wireplumber[43758]: [0:26:50.765926209] [43781] ERROR V4L2 v4l2_subdevice.cpp:1127 'ov2740 17-0036': Unable to get rectangle 0 on pad 0/0: Inappropriate ioctl for device
Mar 18 09:54:10 noodlepad wireplumber[43758]: [0:26:50.765928236] [43781]  WARN CameraSensor camera_sensor_legacy.cpp:420 'ov2740 17-0036': Failed to retrieve the sensor crop rectangle
Mar 18 09:54:10 noodlepad wireplumber[43758]: [0:26:50.765929812] [43781]  WARN CameraSensor camera_sensor_legacy.cpp:426 'ov2740 17-0036': The sensor kernel driver needs to be fixed
Mar 18 09:54:10 noodlepad wireplumber[43758]: [0:26:50.765931337] [43781]  WARN CameraSensor camera_sensor_legacy.cpp:428 'ov2740 17-0036': See Documentation/sensor_driver_requirements.rst in the libcamera sources for more information
Mar 18 09:54:10 noodlepad wireplumber[43758]: [0:26:50.766094412] [43781]  WARN CameraSensor camera_sensor_legacy.cpp:594 'ov2740 17-0036': Failed to retrieve the camera location
Mar 18 09:54:10 noodlepad wireplumber[43758]: [0:26:50.766097577] [43781]  WARN CameraSensor camera_sensor_legacy.cpp:616 'ov2740 17-0036': Rotation control not available, default to 0 degrees
Mar 18 09:54:10 noodlepad wireplumber[43758]: [0:26:50.766760506] [43781]  WARN IPAProxy ipa_proxy.cpp:160 Configuration file 'ov2740.yaml' not found for IPA module 'simple', falling back to 'uncalibrated.yaml'
Mar 18 09:54:11 noodlepad wireplumber[43758]: s-monitors-utils: skipping device libcamera:\_SB_.PC00.XHCI.RHUB.HS01-1.1.3.2.1.2:1.0-046d:08e5
Mar 18 09:54:11 noodlepad pipewire[43757]: [0:26:51.803890233] [43757]  INFO IPAManager ipa_manager.cpp:137 libcamera is not installed. Adding '/nix/store/src/ipa' to the IPA search path
Mar 18 09:54:11 noodlepad pipewire[43757]: [0:26:51.803982798] [43757]  INFO Camera camera_manager.cpp:327 libcamera v0.4.0
Mar 18 09:54:11 noodlepad pipewire[43757]: [0:26:51.814597874] [43784]  WARN CameraSensor camera_sensor_legacy.cpp:354 'ov2740 17-0036': Recommended V4L2 control 0x009a0922 not supported
Mar 18 09:54:11 noodlepad pipewire[43757]: [0:26:51.814607869] [43784] ERROR V4L2 v4l2_subdevice.cpp:1127 'ov2740 17-0036': Unable to get rectangle 2 on pad 0/0: Inappropriate ioctl for device
Mar 18 09:54:11 noodlepad pipewire[43757]: [0:26:51.814670572] [43784]  WARN CameraSensor camera_sensor_legacy.cpp:401 'ov2740 17-0036': The PixelArraySize property has been defaulted to 1932x1092
Mar 18 09:54:11 noodlepad pipewire[43757]: [0:26:51.814673037] [43784] ERROR V4L2 v4l2_subdevice.cpp:1127 'ov2740 17-0036': Unable to get rectangle 1 on pad 0/0: Inappropriate ioctl for device
Mar 18 09:54:11 noodlepad pipewire[43757]: [0:26:51.814675884] [43784]  WARN CameraSensor camera_sensor_legacy.cpp:412 'ov2740 17-0036': The PixelArrayActiveAreas property has been defaulted to (0, 0)/1932x1092
Mar 18 09:54:11 noodlepad pipewire[43757]: [0:26:51.814678551] [43784] ERROR V4L2 v4l2_subdevice.cpp:1127 'ov2740 17-0036': Unable to get rectangle 0 on pad 0/0: Inappropriate ioctl for device
Mar 18 09:54:11 noodlepad pipewire[43757]: [0:26:51.814680485] [43784]  WARN CameraSensor camera_sensor_legacy.cpp:420 'ov2740 17-0036': Failed to retrieve the sensor crop rectangle
Mar 18 09:54:11 noodlepad pipewire[43757]: [0:26:51.814682060] [43784]  WARN CameraSensor camera_sensor_legacy.cpp:426 'ov2740 17-0036': The sensor kernel driver needs to be fixed
Mar 18 09:54:11 noodlepad pipewire[43757]: [0:26:51.814683573] [43784]  WARN CameraSensor camera_sensor_legacy.cpp:428 'ov2740 17-0036': See Documentation/sensor_driver_requirements.rst in the libcamera sources for more information
Mar 18 09:54:11 noodlepad pipewire[43757]: [0:26:51.814772954] [43784]  WARN CameraSensor camera_sensor_legacy.cpp:594 'ov2740 17-0036': Failed to retrieve the camera location
Mar 18 09:54:11 noodlepad pipewire[43757]: [0:26:51.814775040] [43784]  WARN CameraSensor camera_sensor_legacy.cpp:616 'ov2740 17-0036': Rotation control not available, default to 0 degrees
Mar 18 09:54:11 noodlepad pipewire[43757]: [0:26:51.815439779] [43784]  WARN IPAProxy ipa_proxy.cpp:160 Configuration file 'ov2740.yaml' not found for IPA module 'simple', falling back to 'uncalibrated.yaml'
```
Snapshot output:
```

2025-03-17T22:54:03.957521Z  INFO snapshot::application::imp: Snapshot (org.gnome.Snapshot)    
2025-03-17T22:54:03.957541Z  INFO snapshot::application::imp: Version: 47.1    
2025-03-17T22:54:03.957545Z  INFO snapshot::application::imp: Datadir: /nix/store/xklpc4paxrlxql7bb8kzaq8wf44k2km9-snapshot-47.1/share/snapshot    

(snapshot:43672): Gtk-WARNING **: 09:54:03.972: Theme parser error: gtk.css:5389:3-9: No property named "filder"

(snapshot:43672): Gtk-WARNING **: 09:54:03.973: Theme parser error: gtk.css:6586:16-17: Expected a number

(snapshot:43672): Gtk-WARNING **: 09:54:03.975: Theme parser error: gtk.css:6770:22-27: Junk at end of value for outline-width
MESA-INTEL: warning: ../src/intel/vulkan/anv_formats.c:802: FINISHME: support YUV colorspace with DRM format modifiers
MESA-INTEL: warning: ../src/intel/vulkan/anv_formats.c:834: FINISHME: support more multi-planar formats with DRM modifiers
2025-03-17T22:54:05.873200Z  WARN snapshot::widgets::camera: Could not use the camera portal: A portal frontend implementing `org.freedesktop.portal.Camera` was not found    

(snapshot:43672): Gtk-WARNING **: 09:54:13.645: GtkImage 0x5aa729e803a0 reported baselines of minimum -2147483648 and natural -2147483648, but sizes of minimum 16 and natural 16. Baselines must be inside the widget size.

(snapshot:43672): Gtk-WARNING **: 09:54:13.645: GtkImage 0x5aa729d0dcf0 reported baselines of minimum -2147483648 and natural -2147483648, but sizes of minimum 16 and natural 16. Baselines must be inside the widget size.

(snapshot:43672): Gtk-WARNING **: 09:54:13.645: GtkImage 0x5aa729d14170 reported baselines of minimum -2147483648 and natural -2147483648, but sizes of minimum 16 and natural 16. Baselines must be inside the widget size.

(snapshot:43672): Gtk-WARNING **: 09:54:13.645: GtkImage 0x5aa729d146f0 reported baselines of minimum -2147483648 and natural -2147483648, but sizes of minimum 16 and natural 16. Baselines must be inside the widget size.

(snapshot:43672): Gtk-WARNING **: 09:54:13.646: GtkImage 0x5aa729c8d1c0 reported baselines of minimum -2147483648 and natural -2147483648, but sizes of minimum 16 and natural 16. Baselines must be inside the widget size.

(snapshot:43672): Gtk-WARNING **: 09:54:13.646: GtkImage 0x5aa729c8d7b0 reported baselines of minimum -2147483648 and natural -2147483648, but sizes of minimum 16 and natural 16. Baselines must be inside the widget size.

(snapshot:43672): Gtk-WARNING **: 09:54:13.650: GtkImage 0x5aa729e803a0 reported baselines of minimum -2147483648 and natural -2147483648, but sizes of minimum 16 and natural 16. Baselines must be inside the widget size.

(snapshot:43672): Gtk-WARNING **: 09:54:13.650: GtkImage 0x5aa729d0dcf0 reported baselines of minimum -2147483648 and natural -2147483648, but sizes of minimum 16 and natural 16. Baselines must be inside the widget size.

(snapshot:43672): Gtk-WARNING **: 09:54:13.650: GtkImage 0x5aa729d14170 reported baselines of minimum -2147483648 and natural -2147483648, but sizes of minimum 16 and natural 16. Baselines must be inside the widget size.

(snapshot:43672): Gtk-WARNING **: 09:54:13.650: GtkImage 0x5aa729d146f0 reported baselines of minimum -2147483648 and natural -2147483648, but sizes of minimum 16 and natural 16. Baselines must be inside the widget size.

(snapshot:43672): Gtk-WARNING **: 09:54:13.650: GtkImage 0x5aa729c8d1c0 reported baselines of minimum -2147483648 and natural -2147483648, but sizes of minimum 16 and natural 16. Baselines must be inside the widget size.

(snapshot:43672): Gtk-WARNING **: 09:54:13.650: GtkImage 0x5aa729c8d7b0 reported baselines of minimum -2147483648 and natural -2147483648, but sizes of minimum 16 and natural 16. Baselines must be inside the widget size.

(snapshot:43672): Gtk-WARNING **: 09:54:13.650: GtkGizmo 0x5aa729d049b0 (slider) reported min width -1, but sizes must be >= 0

(snapshot:43672): Gtk-WARNING **: 09:54:13.650: GtkGizmo 0x5aa729d02c60 (slider) reported min height -1, but sizes must be >= 0
2025-03-17T22:54:46.282680Z ERROR aperture::viewfinder: Could not start camerabin: Element failed to change its state    
2025-03-17T22:54:46.376078Z ERROR aperture::viewfinder: Previous camerabin state changed failed: Element failed to change its state    
2025-03-17T22:55:16.377931Z ERROR aperture::viewfinder: Could not start camerabin: Element failed to change its state    
2025-03-17T22:55:16.399566Z ERROR aperture::viewfinder: Bus Error from Some("/GstCameraBin:camerabin0/GstFileSink:videobin-filesink")
No file name specified for writing.
Some("../plugins/elements/gstfilesink.c(501): gst_file_sink_open_file (): /GstCameraBin:camerabin0/GstFileSink:videobin-filesink")    
2025-03-17T22:55:16.399598Z ERROR aperture::viewfinder: Bus Error from Some("/GstCameraBin:camerabin0/GstFileSink:videobin-filesink")
GStreamer error: state change failed and some element failed to post a proper error message with the reason for the failure.
Some("../libs/gst/base/gstbasesink.c(5906): gst_base_sink_change_state (): /GstCameraBin:camerabin0/GstFileSink:videobin-filesink:\nFailed to start")    
2025-03-17T22:55:16.399651Z ERROR aperture::viewfinder: Bus Error from Some("/GstCameraBin:camerabin0/GstWrapperCameraBinSrc:wrappercamerabinsrc0/GstBin:bin0/GstPipeWireSrc:pipewiresrc0")
Internal data stream error.
Some("../libs/gst/base/gstbasesrc.c(3177): gst_base_src_loop (): /GstCameraBin:camerabin0/GstWrapperCameraBinSrc:wrappercamerabinsrc0/GstBin:bin0/GstPipeWireSrc:pipewiresrc0:\nstreaming stopped, reason not-negotiated (-4)")    
2025-03-17T22:55:16.401494Z ERROR aperture::viewfinder: Bus Error from Some("/GstCameraBin:camerabin0/GstFileSink:videobin-filesink")
No file name specified for writing.
Some("../plugins/elements/gstfilesink.c(501): gst_file_sink_open_file (): /GstCameraBin:camerabin0/GstFileSink:videobin-filesink")    
2025-03-17T22:55:16.401530Z ERROR aperture::viewfinder: Bus Error from Some("/GstCameraBin:camerabin0/GstFileSink:videobin-filesink")
GStreamer error: state change failed and some element failed to post a proper error message with the reason for the failure.
Some("../libs/gst/base/gstbasesink.c(5906): gst_base_sink_change_state (): /GstCameraBin:camerabin0/GstFileSink:videobin-filesink:\nFailed to start")    
```
