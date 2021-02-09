From: "novoxd" <novoxd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vaapi + i915 is not working (again)
Date: Tue, 09 Feb 2021 12:38:14 +0000
Message-ID: <112031.c775906966@nixpkgs.nixlore.dev>
In-Reply-To: <112031@nixpkgs.nixlore.dev>
References: <112031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112031#issuecomment-775906966
X-GitHub-Login: novoxd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also tried `opengl.driSupport32Bit = true;` but:
```
make[3]: Entering directory '/build/source/src'
  CC       libi965_drv_video_la-dso_utils.lo
  CC       libi965_drv_video_la-gen6_mfc.lo
  CC       libi965_drv_video_la-gen6_mfc_common.lo
  CC       libi965_drv_video_la-gen6_mfd.lo
  CC       libi965_drv_video_la-gen6_vme.lo
  CC       libi965_drv_video_la-gen7_vme.lo
  CC       libi965_drv_video_la-gen7_mfc.lo
  CC       libi965_drv_video_la-gen7_mfd.lo
  CC       libi965_drv_video_la-gen75_mfd.lo
  CC       libi965_drv_video_la-gen75_mfc.lo
  CC       libi965_drv_video_la-gen8_encoder_vp8.lo
  CC       libi965_drv_video_la-gen8_mfc.lo
  CC       libi965_drv_video_la-gen8_mfd.lo
  CC       libi965_drv_video_la-gen8_vme.lo
  CC       libi965_drv_video_la-gen9_encoder_vp8.lo
[  2%] Building CXX object media_driver/CMakeFiles/iHD_drv_video_OBJ.dir/agnostic/common/cm/cm_array.cpp.o
[  2%] Building CXX object media_driver/CMakeFiles/iHD_drv_video_OBJ.dir/agnostic/common/cm/cm_buffer_rt.cpp.o
[  2%] Building CXX object media_driver/CMakeFiles/iHD_drv_video_OBJ.dir/agnostic/common/cm/cm_state_buffer.cpp.o
[  2%] Building CXX object media_driver/CMakeFiles/iHD_drv_video_OBJ.dir/agnostic/common/cm/cm_def.cpp.o
  CC       libi965_drv_video_la-gen9_vme.lo
[  2%] Building CXX object media_driver/CMakeFiles/iHD_drv_video_OBJ.dir/agnostic/common/cm/cm_device_rt_base.cpp.o
[  2%] Building CXX object media_driver/CMakeFiles/iHD_drv_video_OBJ.dir/agnostic/common/cm/cm_group_space.cpp.o
[  2%] Building CXX object media_driver/CMakeFiles/iHD_drv_video_OBJ.dir/agnostic/common/cm/cm_event_rt.cpp.o
[  3%] Building CXX object media_driver/CMakeFiles/iHD_drv_video_OBJ.dir/agnostic/common/cm/cm_hal.cpp.o
cc1plus: sorry, unimplemented: 64-bit mode not compiled in
make[2]: *** [media_driver/CMakeFiles/iHD_drv_video_OBJ.dir/build.make:95: media_driver/CMakeFiles/iHD_drv_video_OBJ.dir/agnostic/common/cm/cm_buffer_rt.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
cc1plus: sorry, unimplemented: 64-bit mode not compiled in
cc1plus: sorry, unimplemented: 64-bit mode not compiled in
make[2]: *** [media_driver/CMakeFiles/iHD_drv_video_OBJ.dir/build.make:173: media_driver/CMakeFiles/iHD_drv_video_OBJ.dir/agnostic/common/cm/cm_hal.cpp.o] Error 1
make[2]: *** [media_driver/CMakeFiles/iHD_drv_video_OBJ.dir/build.make:108: media_driver/CMakeFiles/iHD_drv_video_OBJ.dir/agnostic/common/cm/cm_state_buffer.cpp.o] Error 1
cc1plus: sorry, unimplemented: 64-bit mode not compiled in
make[2]: *** [media_driver/CMakeFiles/iHD_drv_video_OBJ.dir/build.make:82: media_driver/CMakeFiles/iHD_drv_video_OBJ.dir/agnostic/common/cm/cm_array.cpp.o] Error 1
cc1plus: sorry, unimplemented: 64-bit mode not compiled in
make[2]: *** [media_driver/CMakeFiles/iHD_drv_video_OBJ.dir/build.make:134: media_driver/CMakeFiles/iHD_drv_video_OBJ.dir/agnostic/common/cm/cm_device_rt_base.cpp.o] Error 1
cc1plus: sorry, unimplemented: 64-bit mode not compiled in
make[2]: *** [media_driver/CMakeFiles/iHD_drv_video_OBJ.dir/build.make:160: media_driver/CMakeFiles/iHD_drv_video_OBJ.dir/agnostic/common/cm/cm_group_space.cpp.o] Error 1
cc1plus: sorry, unimplemented: 64-bit mode not compiled in
make[2]: *** [media_driver/CMakeFiles/iHD_drv_video_OBJ.dir/build.make:147: media_driver/CMakeFiles/iHD_drv_video_OBJ.dir/agnostic/common/cm/cm_event_rt.cpp.o] Error 1
cc1plus: sorry, unimplemented: 64-bit mode not compiled in
make[2]: *** [media_driver/CMakeFiles/iHD_drv_video_OBJ.dir/build.make:121: media_driver/CMakeFiles/iHD_drv_video_OBJ.dir/agnostic/common/cm/cm_def.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:245: media_driver/CMakeFiles/iHD_drv_video_OBJ.dir/all] Error 2
make: *** [Makefile:171: all] Error 2
builder for '/nix/store/gb8866qiv818yxl50g1yk7zfap2pmlng-intel-media-driver-21.1.1.drv' failed with exit code 2
cannot build derivation '/nix/store/n5skx8imd3m4hgd66c5im7bqq3h62pxr-opengl-drivers-32bit.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/7rrwpyphb21bn5hv2hmmf472c8b7b3sc-nixos-tmpfiles.d.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/g3cc4r728nf3q4b2r9j2nc6cpayp2mxg-tmpfiles.d.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/nfqvk3cphcgwhawj525igkmlzw5qr17a-etc.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/vdjlv068zdgvkyvamnwmm5y0n0cz0j68-nixos-system-nixos-21.03pre268835.8c8731330b5.drv': 1 dependencies couldn't be built
error: build of '/nix/store/vdjlv068zdgvkyvamnwmm5y0n0cz0j68-nixos-system-nixos-21.03pre268835.8c8731330b5.drv' failed
```
