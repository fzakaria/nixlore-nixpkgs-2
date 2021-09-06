From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libjxl: unstable-2021-06-22 -> 0.5
Date: Mon, 06 Sep 2021 14:27:43 +0000
Message-ID: <136795.c913691513@nixpkgs.nixlore.dev>
In-Reply-To: <136795@nixpkgs.nixlore.dev>
References: <136795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136795#issuecomment-913691513
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs-review` on Linux `x86_64` says:
```
1 package failed to build:
photoflow

10 packages built:
imgproxy joplin libjxl nip2 python38Packages.pyvips python39Packages.pyvips rubyPackages.ruby-vips rubyPackages_2_6.ruby-vips rubyPackages_3_0.ruby-vips vips
```
`photoflow` fails most likely unrelatedly:
```
-- Checking for module 'vips>=8.5.1'
--   Found vips, version 8.11.3
...
error: builder for '/nix/store/xb0cjk8sn970vj8ryjjbjsymjz2wq2fr-photoflow-2020-08-28.drv' failed with exit code 1;
       last 10 log lines:
       > [130/402] Building CXX object src/CMakeFiles/pfbase.dir/operations/denoise.cc.onance.cc.ooonfig.cc.o
       > FAILED: src/CMakeFiles/pfbase.dir/operations/denoise.cc.o
       > /nix/store/4xs1xyj8728yvh9y5v6ji819kwgfy2fv-gcc-wrapper-10.3.0/bin/g++ -DVIPS_GET_BLOB_REQUIRES_CONST_VOID_POINTER=1 -I/nix/store/ifrd1cxpxqx8iwmnc57z4hrxhln01rbw-glib-2.68.3-dev/include/glib-2.0 -I/nix/store/94iv84rv2d1cl0fk1l1mkmmbnxg7fyzz-glib-2.68.3/lib/glib-2.0/include -I/nix/store/1y7fvm9jrx7wk0cd230w9xjgia73bprp-gtkmm-2.24.5-dev/include/gtkmm-2.4 -I/nix/store/ig8vmnr4xdm0z3dwh96hw5c2awzsgkym-gtkmm-2.24.5/lib/gtkmm-2.4/include -I/nix/store/1y7fvm9jrx7wk0cd230w9xjgia73bprp-gtkmm-2.24.5-dev/include/gdkmm-2.4 -I/nix/store/ig8vmnr4xdm0z3dwh96hw5c2awzsgkym-gtkmm-2.24.5/lib/gdkmm-2.4/include -I/nix/store/3m6l330m7g3wirrvypx7bkahw0dal04v-glibmm-2.64.5-dev/include/giomm-2.4 -I/nix/store/yq3g8lb365akgrkknl6ah73cdzgd2m1x-glibmm-2.64.5/lib/giomm-2.4/include -I/nix/store/3m6l330m7g3wirrvypx7bkahw0dal04v-glibmm-2.64.5-dev/include/glibmm-2.4 -I/nix/store/yq3g8lb365akgrkknl6ah73cdzgd2m1x-glibmm-2.64.5/lib/glibmm-2.4/include -I/nix/store/9qq90apywx0y1az406jkic7yz9hdv6fj-libsigc++-2.10.6/include/sigc++-2.0 -I/nix/store/9qq90apywx0y1az406jkic7yz9hdv6fj-libsigc++-2.10.6/lib/sigc++-2.0/include -I/nix/store/70cmzdx6mj4r6grnzf8hh3w7kz7zqwdw-gtk+-2.24.32-dev/include/gtk-unix-print-2.0 -I/nix/store/70cmzdx6mj4r6grnzf8hh3w7kz7zqwdw-gtk+-2.24.32-dev/include/gtk-2.0 -I/nix/store/qxx0lyvlw9b9m25gn59fw6rgj5qzllc8-gtk+-2.24.32/lib/gtk-2.0/include -I/nix/store/7i0zq8rd4wadxy3r0b18ga3cmc793gr8-cairo-1.16.0-dev/include/cairo -I/nix/store/gpvwn9wl6x4cg8jfr2njj7cxyk8zk6v0-pango-1.48.5-dev/include/pango-1.0 -I/nix/store/q2hi3bjmacy1wjvm758fd0cd29vl1d7k-harfbuzz-2.8.2-dev/include/harfbuzz -I/nix/store/avwgxwkdxal2gir7pznb4k65xxnkv9kx-gdk-pixbuf-2.42.6-dev/include/gdk-pixbuf-2.0 -I/nix/store/dclw14xqnwjssn4cqhbhypk30n2wqwxn-atk-2.36.0-dev/include/atk-1.0 -I/nix/store/7fzi5i81anbyd28v2785pn3x4jxspbf8-atkmm-2.28.0-dev/include/atkmm-1.6 -I/nix/store/il324p84mfnd2y3pbv6ap3mddzs7z4mi-cairomm-1.12.2-dev/include/cairomm-1.0 -I/nix/store/gkdzd8915gwlqpfv0pkp6vbv7ilv1vdp-cairomm-1.12.2/lib/cairomm-1.0/include -I/nix/store/b1w65rhzmz17pdkj8p8kspwrkmyq71nb-pangomm-2.42.2-dev/include/pangomm-1.4 -I/nix/store/4m5ximbz2b8rqgbpz3dq9fnpxswchyba-pangomm-2.42.2/lib/pangomm-1.4/include -I../src/external -I/nix/store/78vdgr1kfhkyyrjhfvspxqdkaa5m39il-openexr-2.5.7-dev/include/OpenEXR -I/nix/store/q8xy99la4sn3ak4h4l0gram0k3d1j2q6-libxml2-2.9.12-dev/include/libxml2 -I../src -I../src/external/rawspeed/src/librawspeed -I../src/external/rawspeed/src/external -Isrc/external/rawspeed/src -I/nix/store/g7gp2ac41344w9sb7j654r1wjhq2b0fl-lensfun-0.3.95/include/lensfun -I../src/external/librtprocess/src/include -DPF_HAS_LENSFUN   -O3 -ftree-vectorize -funroll-loops -fomit-frame-pointer -DNDEBUG  -std=gnu++14 -march=nocona -mno-sse3 -mtune=generic -Wno-error=narrowing -Dgmic_build -Dcimg_use_vt100 -Dgmic_is_parallel -Dcimg_use_fftw3 -Dcimg_use_tiff -Dcimg_use_zlib -Dcimg_display=0 -fno-ipa-sra -fpermissive -I/build/source/src/dt -DLIBRAW_NODLL -DINSTALL_PREFIX='"/nix/store/7s8rbnrxbihks3pyz3n6x41n9nkxmzda-photoflow-2020-08-28"'  -Wno-deprecated-register -Wno-deprecated-declarations -DLOCALEDIR="/nix/store/7s8rbnrxbihks3pyz3n6x41n9nkxmzda-photoflow-2020-08-28/share/locale" -DGTKMM_2  -Wno-unused-parameter -fPIC -MD -MT src/CMakeFiles/pfbase.dir/operations/denoise.cc.o -MF src/CMakeFiles/pfbase.dir/operations/denoise.cc.o.d -o src/CMakeFiles/pfbase.dir/operations/denoise.cc.o -c ../src/operations/denoise.cc
       > ../src/operations/denoise.cc:30:10: fatal error: vips/cimg_funcs.h: No such file or directory
       >    30 | #include <vips/cimg_funcs.h>
       >       |          ^~~~~~~~~~~~~~~~~~~
       > compilation terminated.
       > [137/402] Building CXX object src/CMakeFiles/pfbase.dir/operations/dynamic_range_compressor_v2.cc.o
       > ninja: build stopped: subcommand failed.
       > builder for '/nix/store/xb0cjk8sn970vj8ryjjbjsymjz2wq2fr-photoflow-2020-08-28.drv' failed with exit code 1
```
Merging.
