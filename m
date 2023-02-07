From: "nesnera" <nesnera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: glXChooseVisual failed
Date: Tue, 07 Feb 2023 12:40:04 +0000
Message-ID: <213983.c1420707722@nixpkgs.nixlore.dev>
In-Reply-To: <213983@nixpkgs.nixlore.dev>
References: <213983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213983#issuecomment-1420707722
X-GitHub-Login: nesnera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I installed [GDB](https://search.nixos.org/packages?channel=22.11&from=0&size=50&sort=relevance&type=packages&query=GDB) (`coredumpctl debug` reported "Failed to invoke gdb: No such file or directory"), but I don't see any significant difference.😕

coredumpctl info (via tee)
```
           PID: 9782 (steam)
           UID: 1000 (helena)
           GID: 100 (users)
        Signal: 11 (SEGV)
     Timestamp: Tue 2023-02-07 13:21:40 CET (2min 45s ago)
  Command Line: /home/helena/.local/share/Steam/ubuntu12_32/steam
    Executable: /home/helena/.local/share/Steam/ubuntu12_32/steam
 Control Group: /user.slice/user-1000.slice/user@1000.service/session.slice/vte-spawn-e521e0bb-81fd-4cb9-80b3-f1d7a56abc0a.scope
          Unit: user@1000.service
     User Unit: vte-spawn-e521e0bb-81fd-4cb9-80b3-f1d7a56abc0a.scope
         Slice: user-1000.slice
     Owner UID: 1000 (helena)
       Boot ID: f8af9b3f55e84517a320979a32d543c3
    Machine ID: caacb1d79f51477787db151488bbff47
      Hostname: e530c
       Storage: /var/lib/systemd/coredump/core.steam.1000.f8af9b3f55e84517a320979a32d543c3.9782.1675772500000000.zst (present)
     Disk Size: 6.9M
       Message: Process 9782 (steam) of user 1000 dumped core.
                
                Module /home/helena/.local/share/Steam/ubuntu12_32/steam with build-id 5860d2a2dfade6a1675ea4dfcff0fb8f3ae1c87d
                Module /home/helena/.local/share/Steam/ubuntu12_32/chromehtml.so with build-id cb04aa3a04013eb76021b9b5834747f0bc2ae5a2
                Module /nix/store/v05b89pr4z5l4gdcx1lh5vdhzb7hb1p6-util-linux-minimal-2.38.1-lib/lib/libuuid.so.1.3.0 with build-id aea9847322636a2a4d4147aeae65bc3807b73728
                Module /nix/store/0zzx5mgfjb3nz0skp0qyx0gjnij5ha5j-gcc-11.3.0-lib/lib/libatomic.so.1.2.0 without build-id.
                Module /nix/store/k2l273k960y2q92m0k9hfkgadl7kkbhz-alsa-lib-1.2.7.2/lib/libasound.so.2.0.0 without build-id.
                Module /nix/store/c1w89z3c6v4cff3wdgis4v7m80yiik9l-libICE-1.0.10/lib/libICE.so.6.3.0 without build-id.
                Module /nix/store/6f35rgi71dpy6c9f1f4qy0lmmw4bki1x-libSM-1.2.3/lib/libSM.so.6.0.1 without build-id.
                Module /nix/store/h8hkbpfry7fzm5l2zm14vfjvqjw93xy6-openal-soft-1.22.2/lib/libopenal.so.1.22.2 without build-id.
                Module /home/helena/.local/share/Steam/ubuntu12_32/vgui2_s.so with build-id e8fecf0b5ef88b5aa4545c3be24aa0b2d3e95e09
                Module /home/helena/.local/share/Steam/ubuntu12_32/filesystem_stdio.so with build-id 6118c99da0577de88e8c292528cad6bd8cd6a4ad
                Module /nix/store/ijaj8s4i53wrc7q35cfyng23ahls80cm-systemd-251.10/lib/libudev.so.1.7.4 without build-id.
                Module /nix/store/a8cm4ydsmmhkijaggdsaw3q9kvjhgcvb-libudev0-shim-1/lib/libudev.so.0.0.9999 without build-id.
                Module /home/helena/.local/share/Steam/ubuntu12_32/libvorbis.so.0 with build-id cb40c3a2fd4c2e54822da9789d01113970595af6
                Module /home/helena/.local/share/Steam/ubuntu12_32/libogg.so.0 with build-id 4c91d8f0dd8581b0ba6780e60808dc1db9ff5151
                Module /home/helena/.local/share/Steam/ubuntu12_32/libvorbisenc.so.2 with build-id 5de455f0c9fcd36426e121b47995d9a75bfcecbf
                Module /home/helena/.local/share/Steam/ubuntu12_32/steam-runtime/usr/lib/i386-linux-gnu/libFLAC.so.8.2.0 with build-id cfafa818ceba8ef7427b1a387cc3b76dc7a9f944
                Module /home/helena/.local/share/Steam/ubuntu12_32/steam-runtime/usr/lib/i386-linux-gnu/libsndfile.so.1.0.25 with build-id cc582e7dc49bdb745fa0f8c9965226ccf9d3feeb
                Module /home/helena/.local/share/Steam/ubuntu12_32/steam-runtime/lib/i386-linux-gnu/libdbus-1.so.3.5.8 with build-id bea6597c238951c70269c034fdf4097216e2c970
                Module /home/helena/.local/share/Steam/ubuntu12_32/libswscale.so.5 with build-id 899463f29a2dc17e253fdc44d8c5c1f857d3790d
                Module /home/helena/.local/share/Steam/ubuntu12_32/libavresample.so.4 with build-id 0e506657c7e0388a8d89e6f13c694ba77ab1587b
                Module /home/helena/.local/share/Steam/ubuntu12_32/libavformat.so.58 with build-id f2588eeac146259fed0991e2c626bbf0fe466f53
                Module /nix/store/hx6l220vbl9zdlmbgn0ykyqrg3yw71gg-libdrm-2.4.113/lib/libdrm.so.2.4.0 without build-id.
                Module /nix/store/3yc6bjxjyl3zb9dvcbp07kbjpwzp0fyr-libvdpau-1.5/lib/libvdpau.so.1.0.0 without build-id.
                Module /nix/store/llbmhzdxxgcr20jzwscjjssaxn25h2bw-libva-2.16.0/lib/libva.so.2.1600.0 without build-id.
                Module /home/helena/.local/share/Steam/ubuntu12_32/libvpx.so.6 with build-id e7262af22bb742de3a1af404c1fcc02cea202365
                Module /nix/store/0zzx5mgfjb3nz0skp0qyx0gjnij5ha5j-gcc-11.3.0-lib/lib/libgcc_s.so.1 without build-id.
                Module /nix/store/0zzx5mgfjb3nz0skp0qyx0gjnij5ha5j-gcc-11.3.0-lib/lib/libstdc++.so.6.0.29 without build-id.
                Module /home/helena/.local/share/Steam/ubuntu12_32/libicuuc.so with build-id 7bca947cbb088c5ea46ae03b4e96f2ff4efc8253
                Module /home/helena/.local/share/Steam/ubuntu12_32/libicui18n.so with build-id 88bf0deef8375bf4848f1fd853b1da471cfa8b7b
                Module /nix/store/r879ah7srr5142xgph41b30v7baiddqx-libpulseaudio-16.1/lib/libpulse.so.0.24.2 without build-id.
                Module /nix/store/568nf829vpp6dbxbj72qsjd421sh20rn-pipewire-0.3.60-lib/lib/libpipewire-0.3.so.0.360.0 without build-id.
                Module /nix/store/2ida6vnv3zksl6qkm8b9dmir720lqv35-libXtst-1.2.3/lib/libXtst.so.6.1.0 without build-id.
                Module /home/helena/.local/share/Steam/ubuntu12_32/libvideo.so with build-id c0b5678ef44b040ac10bbba3e55bcc6a9f8cde87
                Module /home/helena/.local/share/Steam/ubuntu12_32/libavutil.so.56 with build-id 5412c3cc5bfe9858a657963c58d0e2a8dc2f021d
                Module /home/helena/.local/share/Steam/ubuntu12_32/libavcodec.so.58 with build-id 148cef6f617f420f9e8332878f0ec4d229f9776c
                Module /home/helena/.local/share/Steam/ubuntu12_32/libv8.so with build-id c46f89eda7dcdedd846d2d6879a7d51e17ee8f64
                Module /home/helena/.local/share/Steam/ubuntu12_32/libSDL3.so.0 with build-id 0059fdb0d8c9949d972c36f09c14f4009e19439c
                Module /home/helena/.local/share/Steam/ubuntu12_32/libvstdlib_s.so with build-id 60aeadd40f66fc780d8b3d7d08c85c36f5068664
                Module /home/helena/.local/share/Steam/ubuntu12_32/libtier0_s.so with build-id afc1df27b8c096c8069e79a0684f4daf9687302c
                Module /home/helena/.local/share/Steam/ubuntu12_32/steamui.so with build-id 39be3525d332269edfddbb19e575628d952c87cb
                Module /nix/store/v05b89pr4z5l4gdcx1lh5vdhzb7hb1p6-util-linux-minimal-2.38.1-lib/lib/libblkid.so.1.1.0 with build-id 1a77f488a7f19fce3d281147e3607014f714ea2b
                Module /nix/store/wj8c9ka0k2ywfprfs0b7wn06bdhxdcv6-expat-2.5.0/lib/libexpat.so.1.8.10 without build-id.
                Module /nix/store/vbja5jgwdl5wgxjwap9xca8j9aqr133q-libthai-0.1.29/lib/libthai.so.0.3.1 without build-id.
                Module /home/helena/.local/share/Steam/ubuntu12_32/steam-runtime/lib/i386-linux-gnu/libselinux.so.1 with build-id 816de8385509506723e74b4b99a8c6775b029608
                Module /nix/store/v05b89pr4z5l4gdcx1lh5vdhzb7hb1p6-util-linux-minimal-2.38.1-lib/lib/libmount.so.1.1.0 with build-id b3685029c5ca5c8349e6c7d4d4bfb9e16f240f2f
                Module /nix/store/k2z5wrqqq3as4ssdd9wpf1hxiyi6jrgb-libjpeg-turbo-2.1.4/lib/libjpeg.so.62.3.0 without build-id.
                Module /nix/store/pf4iqv8zhzw15sjjdxgblh6ssq48vf66-glib-2.74.3/lib/libgmodule-2.0.so.0.7400.3 with build-id c8d743e3180889659fd612a0c611cac08ad12091
                Module /nix/store/x332604bsrp8yz5q0igi0qpnz9r01dxs-libxcb-1.14/lib/libxcb-render.so.0.0.0 without build-id.
                Module /nix/store/x332604bsrp8yz5q0igi0qpnz9r01dxs-libxcb-1.14/lib/libxcb-shm.so.0.0.0 without build-id.
                Module /nix/store/s21dj4wgvqr89myp2n18l6k2w0lvmsr0-libglvnd-1.5.0/lib/libEGL.so.1.1.0 without build-id.
                Module /nix/store/34cnvkb1762f2qp0yv1zp0z7llb5yqdr-pixman-0.42.2/lib/libpixman-1.so.0.42.2 with build-id b9ff2cd0b92c4c0a90d5899606dbe124c80c652a
                Module /nix/store/kxfc4hipf81v1bsvn5rx70zdvxdqvaax-libXcomposite-0.4.5/lib/libXcomposite.so.1.0.0 without build-id.
                Module /nix/store/r4wj4rylwz489z3l227lca4lay5lwm3b-libXcursor-1.2.0/lib/libXcursor.so.1.0.2 without build-id.
                Module /nix/store/yhf3ryj0lx5amzjjdq6fyxfsnivi86ga-libXrandr-1.5.2/lib/libXrandr.so.2.2.0 without build-id.
                Module /nix/store/pg2nkwldkb9bayxy2si8qczvyljg2rir-libXi-1.8/lib/libXi.so.6.1.0 without build-id.
                Module /nix/store/jadk7w17k4nqmcrzg76gc8v5x9hlpiwj-libXinerama-1.1.4/lib/libXinerama.so.1.0.0 without build-id.
                Module /nix/store/mi32j7nyka0j8p8k9jvmvpnl6gaxncln-libXrender-0.9.10/lib/libXrender.so.1.3.0 without build-id.
                Module /nix/store/zb9icgzgb1r5z7mxz979f30pyg44lcf4-zlib-1.2.13/lib/libz.so.1.2.13 without build-id.
                Module /nix/store/rcys1aiayv8abrp585zmyzy95q9lki9i-libpng-apng-1.6.37/lib/libpng16.so.16.37.0 without build-id.
                Module /nix/store/5rlkggpd7g2r1h0zcp7df1kqgs3j2lrc-bzip2-1.0.8/lib/libbz2.so.1.0.8 without build-id.
                Module /nix/store/rgwdndd1w18gcmcj0ayw6m2v0agh2b6n-freetype-2.12.1/lib/libfreetype.so.6.18.3 without build-id.
                Module /nix/store/w03zlzww09avh2s1i4za7j5f2138g3k5-fontconfig-2.14.0-lib/lib/libfontconfig.so.1.12.0 without build-id.
                Module /nix/store/2mf2sh5qv1zslx3hcy16fywk9rjzrwk0-harfbuzz-5.2.0/lib/libharfbuzz.so.0.50200.0 without build-id.
                Module /nix/store/pf4iqv8zhzw15sjjdxgblh6ssq48vf66-glib-2.74.3/lib/libglib-2.0.so.0.7400.3 with build-id 95454e7f3aba68ffec63eb81e43dc900e7db56df
                Module /nix/store/pf4iqv8zhzw15sjjdxgblh6ssq48vf66-glib-2.74.3/lib/libgobject-2.0.so.0.7400.3 with build-id 5816009909ecbee2291a0ebb87c017474c421b0c
                Module /nix/store/7lyrk48s512x3sg6b0x30ms5j39hzkrg-pango-1.50.12/lib/libpango-1.0.so.0.5000.12 without build-id.
                Module /nix/store/pf4iqv8zhzw15sjjdxgblh6ssq48vf66-glib-2.74.3/lib/libgio-2.0.so.0.7400.3 with build-id aa2be4bdcdb9962d29dde8dbe0859fb33ff2fbec
                Module /nix/store/8yl62h86i3qh23x4616vb7116bbmjdn8-gdk-pixbuf-2.42.10/lib/libgdk_pixbuf-2.0.so.0.4200.10 with build-id ad5e11e844ecb6c917ecc2b5c5783900b72bc818
                Module /nix/store/a0kmh8riavknphn369mni2sqvhpwmmr6-cairo-1.16.0/lib/libcairo.so.2.11600.0 with build-id b6e049fa4625bcf11828f80fdfe932eb79d4e769
                Module /nix/store/ap7kzr20n80q6gw6nrxiylwk8bqdnh54-at-spi2-core-2.46.0/lib/libatk-1.0.so.0.24609.1 without build-id.
                Module /nix/store/jx8rs49n5c3bpn8p5pfkx8sfqic7gfmx-gtk+-2.24.33/lib/libgdk-x11-2.0.so.0.2400.33 without build-id.
                Module /home/helena/.local/share/Steam/ubuntu12_32/steam-runtime/usr/lib/i386-linux-gnu/libgtk-x11-2.0.so.0.2400.10 with build-id 48830dfc7e581fa5fbb5e7a2d2956b980a1e8ccc
                Module /nix/store/7qxgc5p2bhlh1qbgiski4n5y40b0k177-libXfixes-6.0.0/lib/libXfixes.so.3.1.0 without build-id.
                Module /nix/store/7lyrk48s512x3sg6b0x30ms5j39hzkrg-pango-1.50.12/lib/libpangoft2-1.0.so.0.5000.12 without build-id.
                Module /nix/store/7lyrk48s512x3sg6b0x30ms5j39hzkrg-pango-1.50.12/lib/libpangocairo-1.0.so.0.5000.12 without build-id.
                Module /home/helena/.local/share/Steam/ubuntu12_32/steam-runtime/usr/lib/i386-linux-gnu/libdbusmenu-glib.so.4.0.13 with build-id 2d09183a661a81cdf7be0291101109ef60158d54
                Module /home/helena/.local/share/Steam/ubuntu12_32/steam-runtime/usr/lib/i386-linux-gnu/libdbusmenu-gtk.so.4.0.13 with build-id 6e7466e1f39bdb6f5178c100f15cc1ebd73d0a40
                Module /nix/store/qas519nhrfqlqvnxmpqc8qf8y1hjb5zf-libappindicator-gtk2-12.10.1+20.10.20200706.1/lib/libappindicator.so.1.0.0 without build-id.
                Module /nix/store/s21dj4wgvqr89myp2n18l6k2w0lvmsr0-libglvnd-1.5.0/lib/libGLdispatch.so.0.0.0 without build-id.
                Module /nix/store/p882s3ma4yk11w72w8flvnl03f2lii0s-libXext-1.3.4/lib/libXext.so.6.4.0 without build-id.
                Module /nix/store/s21dj4wgvqr89myp2n18l6k2w0lvmsr0-libglvnd-1.5.0/lib/libGLX.so.0.0.0 without build-id.
                Module /nix/store/s21dj4wgvqr89myp2n18l6k2w0lvmsr0-libglvnd-1.5.0/lib/libGL.so.1.7.0 without build-id.
                Module /home/helena/.local/share/Steam/ubuntu12_32/crashhandler.so with build-id 81c4bec7f7db702963ac2d2a4decc2c31122f7cf
                Module /home/helena/.local/share/Steam/ubuntu12_32/steam-runtime/usr/lib/i386-linux-gnu/libXdmcp.so.6.0.0 with build-id 8fe86e8a37bfb05bb49dd02c58fa9a839fafd542
                Module /home/helena/.local/share/Steam/ubuntu12_32/steam-runtime/usr/lib/i386-linux-gnu/libXau.so.6.0.0 with build-id c967f7d9f5aa44e5cbfd0e1e08980a5c89f247c0
                Module /nix/store/x332604bsrp8yz5q0igi0qpnz9r01dxs-libxcb-1.14/lib/libxcb.so.1.1.0 without build-id.
                Module /nix/store/vnvpyxc1vjdq5jlg10ixbcbrf0imizx5-glibc-2.35-224/lib/libc.so.6 with build-id d163d15fdd9ca2866e1ae4360265e87433989fd1
                Module /nix/store/vnvpyxc1vjdq5jlg10ixbcbrf0imizx5-glibc-2.35-224/lib/libpthread.so.0 with build-id 48d227a00926f26a35c55fdfacbb2d03483b0d2d
                Module /nix/store/vnvpyxc1vjdq5jlg10ixbcbrf0imizx5-glibc-2.35-224/lib/libm.so.6 with build-id 9ce87655781b35d0e193d02f4b76f20dfb6a4d18
                Module /nix/store/avxxxm89ria7cyqbf533ka2gicq79s4n-libX11-1.8.1/lib/libX11.so.6.4.0 without build-id.
                Module /nix/store/vnvpyxc1vjdq5jlg10ixbcbrf0imizx5-glibc-2.35-224/lib/librt.so.1 with build-id 30ad041a4c0fb7dd2a7bea23728504337291bbd3
                Module /nix/store/vnvpyxc1vjdq5jlg10ixbcbrf0imizx5-glibc-2.35-224/lib/libdl.so.2 with build-id bc21ab7688cbd99a7e95bd473c3677774d68949d
                Module linux-gate.so.1 with build-id 58afc94f8b80558d09ae3877b3d395b1ddf74409
                Module /nix/store/vnvpyxc1vjdq5jlg10ixbcbrf0imizx5-glibc-2.35-224/lib/ld-linux.so.2 with build-id fd9dcb522b593b2183c6fa88f1542d4abf9d7f76
                Module libpulsecommon-16.1.so without build-id.
                Module libdatrie.so.1 without build-id.
                Module libgraphite2.so.3 without build-id.
                Module libpcre2-8.so.0 without build-id.
                Module libffi.so.8 without build-id.
                Module libfribidi.so.0 without build-id.
                Stack trace of thread 9782:
                #0  0x00000000f11e288f n/a (/home/helena/.local/share/Steam/ubuntu12_32/vgui2_s.so + 0x5c88f)
                ELF object binary architecture: Intel 80386

GNU gdb (GDB) 12.1
Copyright (C) 2022 Free Software Foundation, Inc.
License GPLv3+: GNU GPL version 3 or later <http://gnu.org/licenses/gpl.html>
This is free software: you are free to change and redistribute it.
There is NO WARRANTY, to the extent permitted by law.
Type "show copying" and "show warranty" for details.
This GDB was configured as "x86_64-unknown-linux-gnu".
Type "show configuration" for configuration details.
For bug reporting instructions, please see:
<https://www.gnu.org/software/gdb/bugs/>.
Find the GDB manual and other documentation resources online at:
    <http://www.gnu.org/software/gdb/documentation/>.

For help, type "help".
Type "apropos word" to search for commands related to "word"...
Reading symbols from /home/helena/.local/share/Steam/ubuntu12_32/steam...
(No debugging symbols found in /home/helena/.local/share/Steam/ubuntu12_32/steam)

warning: core file may not match specified executable file.
[New LWP 9782]
[New LWP 9783]
[New LWP 9786]

warning: Could not load shared library symbols for 62 libraries, e.g. /lib32/libdl.so.2.
Use the "info sharedlibrary" command to see the complete listing.
Do you need "set solib-search-path" or "set sysroot"?
Core was generated by `/home/helena/.local/share/Steam/ubuntu12_32/steam'.
Program terminated with signal SIGSEGV, Segmentation fault.
#0  0xf11e288f in ?? () from /home/helena/.local/share/Steam/ubuntu12_32/vgui2_s.so
[Current thread is 1 (LWP 9782)]
[?2004h(gdb) bt
[?2004l
#0  0xf11e288f in ?? () from /home/helena/.local/share/Steam/ubuntu12_32/vgui2_s.so
#1  0xf11d9ff1 in ?? () from /home/helena/.local/share/Steam/ubuntu12_32/vgui2_s.so
#2  0xf11cebaa in ?? () from /home/helena/.local/share/Steam/ubuntu12_32/vgui2_s.so
#3  0xf4c6c777 in ?? () from /home/helena/.local/share/Steam/ubuntu12_32/steamui.so
#4  0xf4c6d45a in ?? () from /home/helena/.local/share/Steam/ubuntu12_32/steamui.so
#5  0x5666acc9 in ?? ()
#6  0x5666bbde in ?? ()
#7  0x56655bc0 in ?? ()
#8  0xf7b3d2fa in ?? ()
[?2004h(gdb) exit
[?2004l
```
