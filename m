From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cagebreak: 1.6.0 -> 1.7.0
Date: Tue, 20 Apr 2021 16:49:35 +0000
Message-ID: <119963.c823439106@nixpkgs.nixlore.dev>
In-Reply-To: <119963@nixpkgs.nixlore.dev>
References: <119963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119963#issuecomment-823439106
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But in this one I got an actual backtrace with `-fsanitize=address`!
```
00:00:00.572 [ERROR] [backend/drm/atomic.c:35] connector DP-1: Atomic commit failed (modeset): Invalid argument
00:00:01.848 [ERROR] [../cagebreak.c:186] Could not open config file "/home/synthetica/.config/cagebreak/config"
=================================================================
==88383==ERROR: AddressSanitizer: heap-use-after-free on address 0x61500002df88 at pc 0x000000420744 bp 0x7ffed0623660 sp 0x7ffed0623658
READ of size 8 at 0x61500002df88 thread T0
    #0 0x420743 in seat_set_focus (/nix/store/r1n5267ndk9rf4qcp55lkjkid1mkm0ij-cagebreak-1.7.0/bin/.cagebreak-wrapped+0x420743)
    #1 0x40eadf in keybinding_cycle_outputs (/nix/store/r1n5267ndk9rf4qcp55lkjkid1mkm0ij-cagebreak-1.7.0/bin/.cagebreak-wrapped+0x40eadf)
    #2 0x41518f in output_clear (/nix/store/r1n5267ndk9rf4qcp55lkjkid1mkm0ij-cagebreak-1.7.0/bin/.cagebreak-wrapped+0x41518f)
    #3 0x415343 in output_destroy (/nix/store/r1n5267ndk9rf4qcp55lkjkid1mkm0ij-cagebreak-1.7.0/bin/.cagebreak-wrapped+0x415343)
    #4 0x7f093ebc144b in wlr_signal_emit_safe (/nix/store/jvkgicprzd0sq9akf6kjx9fgcyfljibz-wlroots-0.13.0/lib/libwlroots.so.8+0x7744b)
    #5 0x7f093ebad7e8 in wlr_output_damage_destroy (/nix/store/jvkgicprzd0sq9akf6kjx9fgcyfljibz-wlroots-0.13.0/lib/libwlroots.so.8+0x637e8)
    #6 0x7f093ebc144b in wlr_signal_emit_safe (/nix/store/jvkgicprzd0sq9akf6kjx9fgcyfljibz-wlroots-0.13.0/lib/libwlroots.so.8+0x7744b)
    #7 0x7f093ebb31b9 in wlr_output_destroy (/nix/store/jvkgicprzd0sq9akf6kjx9fgcyfljibz-wlroots-0.13.0/lib/libwlroots.so.8+0x691b9)
    #8 0x7f093eb7f934 in destroy_drm_connector (/nix/store/jvkgicprzd0sq9akf6kjx9fgcyfljibz-wlroots-0.13.0/lib/libwlroots.so.8+0x35934)
    #9 0x7f093eb7c49c in backend_destroy.part.0 (/nix/store/jvkgicprzd0sq9akf6kjx9fgcyfljibz-wlroots-0.13.0/lib/libwlroots.so.8+0x3249c)
    #10 0x7f093eb87964 in multi_backend_destroy (/nix/store/jvkgicprzd0sq9akf6kjx9fgcyfljibz-wlroots-0.13.0/lib/libwlroots.so.8+0x3d964)
    #11 0x7f093ec10dbc in wl_display_destroy (/nix/store/7fnq0qvpvgj04gdf2l6hmgpz8dk72r1z-wayland-1.19.0/lib/libwayland-server.so.0+0x8dbc)
    #12 0x408da4 in main (/nix/store/r1n5267ndk9rf4qcp55lkjkid1mkm0ij-cagebreak-1.7.0/bin/.cagebreak-wrapped+0x408da4)
    #13 0x7f093e96cdec in __libc_start_main (/nix/store/1jn6apz0fa9h9x7rl3v6vwiymwnjznwv-glibc-2.32-40/lib/libc.so.6+0x27dec)
    #14 0x40a429 in _start (/nix/store/r1n5267ndk9rf4qcp55lkjkid1mkm0ij-cagebreak-1.7.0/bin/.cagebreak-wrapped+0x40a429)

0x61500002df88 is located 8 bytes inside of 504-byte region [0x61500002df80,0x61500002e178)
freed by thread T0 here:
    #0 0x7f093f112b6f in __interceptor_free (/nix/store/hsw0sq8y0a46fxc2d7krgyr6p5dy71kd-gcc-10.2.0-lib/lib/libasan.so.6+0xacb6f)
    #1 0x7f093ebc144b in wlr_signal_emit_safe (/nix/store/jvkgicprzd0sq9akf6kjx9fgcyfljibz-wlroots-0.13.0/lib/libwlroots.so.8+0x7744b)
    #2 0x60f0000088bf  (<unknown module>)

previously allocated by thread T0 here:
    #0 0x7f093f113037 in __interceptor_calloc (/nix/store/hsw0sq8y0a46fxc2d7krgyr6p5dy71kd-gcc-10.2.0-lib/lib/libasan.so.6+0xad037)
    #1 0x41f7d2 in seat_create (/nix/store/r1n5267ndk9rf4qcp55lkjkid1mkm0ij-cagebreak-1.7.0/bin/.cagebreak-wrapped+0x41f7d2)
    #2 0x60d00000044f  (<unknown module>)

SUMMARY: AddressSanitizer: heap-use-after-free (/nix/store/r1n5267ndk9rf4qcp55lkjkid1mkm0ij-cagebreak-1.7.0/bin/.cagebreak-wrapped+0x420743) in seat_set_focus
Shadow bytes around the buggy address:
  0x0c2a7fffdba0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
  0x0c2a7fffdbb0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
  0x0c2a7fffdbc0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
  0x0c2a7fffdbd0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 fa fa
  0x0c2a7fffdbe0: fa fa fa fa fa fa fa fa fa fa fa fa fa fa fa fa
=>0x0c2a7fffdbf0: fd[fd]fd fd fd fd fd fd fd fd fd fd fd fd fd fd
  0x0c2a7fffdc00: fd fd fd fd fd fd fd fd fd fd fd fd fd fd fd fd
  0x0c2a7fffdc10: fd fd fd fd fd fd fd fd fd fd fd fd fd fd fd fd
  0x0c2a7fffdc20: fd fd fd fd fd fd fd fd fd fd fd fd fd fd fd fa
  0x0c2a7fffdc30: fa fa fa fa fa fa fa fa fa fa fa fa fa fa fa fa
  0x0c2a7fffdc40: fd fd fd fd fd fd fd fd fd fd fd fd fd fd fd fd
Shadow byte legend (one shadow byte represents 8 application bytes):
  Addressable:           00
  Partially addressable: 01 02 03 04 05 06 07 
  Heap left redzone:       fa
  Freed heap region:       fd
  Stack left redzone:      f1
  Stack mid redzone:       f2
  Stack right redzone:     f3
  Stack after return:      f5
  Stack use after scope:   f8
  Global redzone:          f9
  Global init order:       f6
  Poisoned by user:        f7
  Container overflow:      fc
  Array cookie:            ac
  Intra object redzone:    bb
  ASan internal:           fe
  Left alloca redzone:     ca
  Right alloca redzone:    cb
  Shadow gap:              cc
==88383==ABORTING
```
