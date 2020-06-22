From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some Mesa drivers break with patchelf 0.11
Date: Mon, 22 Jun 2020 11:40:52 +0000
Message-ID: <91145.c647463264@nixpkgs.nixlore.dev>
In-Reply-To: <91145@nixpkgs.nixlore.dev>
References: <91145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91145#issuecomment-647463264
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To make this issue more searchmachine discoverable I also append the backtraces in this case:

This is how the crash looks like in xorg:
```
$ sudo coredumpctl debug /nix/store/q71hsmwan6zk0nwh1awbyw6m9js3w62n-xorg-server-1.20.8/bin/Xorg
(gdb) bt
#0  0x00007f207105317a in raise () from /nix/store/c2rlh7xa8fcgg7qz8pl76ipvvb172c6k-glibc-2.30/lib/libc.so.6
#1  0x00007f207103d548 in abort () from /nix/store/c2rlh7xa8fcgg7qz8pl76ipvvb172c6k-glibc-2.30/lib/libc.so.6
#2  0x000000000059e90a in OsAbort ()
#3  0x00000000005a3c43 in AbortServer ()
#4  0x00000000005a4966 in FatalError ()
#5  0x000000000059bc15 in OsSigHandler ()
#6  <signal handler called>
#7  0x00007f206f500d29 in os_read_file () from /run/opengl-driver/lib/dri/iris_dri.so
#8  0x00007fff61fd03e0 in ?? ()
#9  0x827990036893cc00 in ?? ()
#10 0x00000000021d2770 in ?? ()
#11 0x00007fff61fd03f0 in ?? ()
#12 0x00000000021d2770 in ?? ()
#13 0x00000000021d4208 in ?? ()
#14 0x00007f206ff910e1 in ?? () from /run/opengl-driver/lib/dri/iris_dri.so
#15 0x00007f206ff910f2 in ?? () from /run/opengl-driver/lib/dri/iris_dri.so
#16 0x00000000021d4280 in ?? ()
#17 0x00007f206f194a77 in pipe_iris_create_screen () from /run/opengl-driver/lib/dri/iris_dri.so
#18 0x00007f206f194a77 in pipe_iris_create_screen () from /run/opengl-driver/lib/dri/iris_dri.so
#19 0x00007f206f787548 in ?? () from /run/opengl-driver/lib/dri/iris_dri.so
#20 0x00000000021d42a0 in ?? ()
#21 0x827990036893cc00 in ?? ()
#22 0x00000000021d4160 in ?? ()
#23 0x00007f206f1970f8 in dri2_init_screen () from /run/opengl-driver/lib/dri/iris_dri.so
#24 0x00007f206f6b4947 in driCreateNewScreen2 () from /run/opengl-driver/lib/dri/iris_dri.so
#25 0x00007fff61fd0f58 in ?? ()
#26 0x0000000002180d70 in ?? ()
#27 0x00007f20708c25b6 in dri_screen_create_dri2 () from /nix/store/j49s35llg57p2cpshf7xhajzzrmhrkqp-mesa-20.0.8/lib/libgbm.so.1
#28 0x00007f20708c2968 in dri_device_create () from /nix/store/j49s35llg57p2cpshf7xhajzzrmhrkqp-mesa-20.0.8/lib/libgbm.so.1
#29 0x00007f20708c0637 in gbm_create_device () from /nix/store/j49s35llg57p2cpshf7xhajzzrmhrkqp-mesa-20.0.8/lib/libgbm.so.1
#30 0x00007f20708d7393 in glamor_egl_init () from /nix/store/q71hsmwan6zk0nwh1awbyw6m9js3w62n-xorg-server-1.20.8/lib/xorg/modules/libglamoregl.so
#31 0x00007f2070910251 in PreInit () from /nix/store/q71hsmwan6zk0nwh1awbyw6m9js3w62n-xorg-server-1.20.8/lib/xorg/modules/drivers/modesetting_drv.so
#32 0x000000000048262f in InitOutput ()
#33 0x0000000000445344 in dix_main ()
#34 0x00007f207103ed8b in __libc_start_main () from /nix/store/c2rlh7xa8fcgg7qz8pl76ipvvb172c6k-glibc-2.30/lib/libc.so.6
#35 0x000000000042f33a in _start ()
```
This is the crash in sway (wayland)
```
$ sudo coredumpctl debug /nix/store/zqxzz9d0rdgpxwsyivzdrs8qa264yxbs-sway-unwrapped-1.4/bin/sway
(gdb) bt
#0  0x00007f41a158ad29 in os_read_file () from /run/opengl-driver/lib/dri/iris_dri.so
#1  0x00007fffd05d6150 in ?? ()
#2  0x9356315f1737e200 in ?? ()
#3  0x00000000021443d0 in ?? ()
#4  0x00007fffd05d6160 in ?? ()
#5  0x00000000021443d0 in ?? ()
#6  0x0000000002145e68 in ?? ()
#7  0x00007f41a201b0e1 in ?? () from /run/opengl-driver/lib/dri/iris_dri.so
#8  0x00007f41a201b0f2 in ?? () from /run/opengl-driver/lib/dri/iris_dri.so
#9  0x0000000002145bb0 in ?? ()
#10 0x00007f41a121ea77 in pipe_iris_create_screen () from /run/opengl-driver/lib/dri/iris_dri.so
#11 0x00007f41a121ea77 in pipe_iris_create_screen () from /run/opengl-driver/lib/dri/iris_dri.so
#12 0x00007f41a1811548 in ?? () from /run/opengl-driver/lib/dri/iris_dri.so
#13 0x0000000002145bd0 in ?? ()
#14 0x9356315f1737e200 in ?? ()
#15 0x0000000002145dc0 in ?? ()
#16 0x00007f41a12210f8 in dri2_init_screen () from /run/opengl-driver/lib/dri/iris_dri.so
#17 0x00007f41a173e947 in driCreateNewScreen2 () from /run/opengl-driver/lib/dri/iris_dri.so
#18 0x0000000002106060 in ?? ()
#19 0x0000000002106060 in ?? ()
#20 0x00007f41a2e2f5b6 in dri_screen_create_dri2 () from /nix/store/j49s35llg57p2cpshf7xhajzzrmhrkqp-mesa-20.0.8/lib/libgbm.so.1
#21 0x00007f41a2e2f968 in dri_device_create () from /nix/store/j49s35llg57p2cpshf7xhajzzrmhrkqp-mesa-20.0.8/lib/libgbm.so.1
#22 0x00007f41a2e2d637 in gbm_create_device () from /nix/store/j49s35llg57p2cpshf7xhajzzrmhrkqp-mesa-20.0.8/lib/libgbm.so.1
#23 0x00007f41a36c7df5 in init_drm_renderer () from /nix/store/6amfxnsdjnr0r0icwy2a1qy3l21j9fl6-wlroots-0.10.1/lib/libwlroots.so.5
#24 0x00007f41a36c37f2 in wlr_drm_backend_create () from /nix/store/6amfxnsdjnr0r0icwy2a1qy3l21j9fl6-wlroots-0.10.1/lib/libwlroots.so.5
#25 0x00007f41a36c1bb3 in attempt_drm_backend () from /nix/store/6amfxnsdjnr0r0icwy2a1qy3l21j9fl6-wlroots-0.10.1/lib/libwlroots.so.5
#26 0x00007f41a36c2396 in wlr_backend_autocreate () from /nix/store/6amfxnsdjnr0r0icwy2a1qy3l21j9fl6-wlroots-0.10.1/lib/libwlroots.so.5
#27 0x00000000004191e1 in server_privileged_prepare ()
#28 0x000000000040e5fb in main ()
```
