From: "p-alik" <p-alik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Sun, 14 Dec 2025 11:27:12 +0000
Message-ID: <225743.c3650741059@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-3650741059
X-GitHub-Login: p-alik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@r-burns,
on my _Dell XPS 13 Plus (9320)_ `nixos-rebuild switch` fails with
```
  boot.kernelPatches = [
    {
      name = "dma-mapping-fix-dma_bit_mask";
      patch = pkgs.fetchpatch {
        url = "https://github.com/torvalds/linux/commit/31b931bebd11a0f00967114f62c8c38952f483e5.patch";
        hash = "sha256-SRVozzu1wc79wG3T0kEVuL3vcWMjN5QDN+llqwjxGlg=";
      };
    }
  ];

  nixpkgs.overlays = [
    (final: prev: {
      # Disable gtksourceview5 tests to avoid timeout during large rebuild
      gtksourceview5 = prev.gtksourceview5.overrideAttrs (oa: {
        doCheck = false;
      });

      # Disable libsecret tests to avoid SIGTRAP failures
      libsecret = prev.libsecret.overrideAttrs (oa: {
        doCheck = false;
      });

      libcamera = prev.libcamera.overrideAttrs (oa: rec {
        version = "0.6.0";
        src = pkgs.fetchgit {
          url = "https://git.libcamera.org/libcamera/libcamera.git";
          rev = "v${version}";
          hash = "sha256-zGcbzL1Q2hUaj/s9NjBlp7hVjmSFb0GF8CnCoDS82Tw=";
        };
        buildInputs = oa.buildInputs ++ [
          final.libunwind
        ];
      });
    })
  ];
```
```
Error: CliError { error: Some(1 job failed), exit_code: 101 }
FAILED: [code=1] plugins/libgstrsaudiofx.so plugins/libgstclaxon.so plugins/libgstlewton.so plugins/libgstspotify.so plugins/libgstrsfile.so plugins/libgstsodium.so plugins/libgstthreadshare.so plugins/libgstmp4.so plugins/libgstfmp4.so plugins/libgstaws.so plugins/libgsthlssink3.so plugins/libgstndi.so plugins/libgstrsonvif.so plugins/libgstraptorq.so plugins/libgstreqwest.so plugins/libgstrsrtp.so plugins/libgstwebrtchttp.so plugins/libgstrswebrtc.so plugins/libgsttextahead.so plugins/libgstjson.so plugins/libgstregex.so plugins/libgsttextwrap.so plugins/libgstfallbackswitch.so plugins/libgsttogglerecord.so plugins/libgstrstracers.so plugins/libgsturiplaylistbin.so plugins/libgstcdg.so plugins/libgstrsclosedcaption.so plugins/libgstdav1d.so plugins/libgstffv1.so plugins/libgstrsflv.so plugins/libgstgif.so plugins/libgstgtk4.so plugins/libgsthsv.so plugins/libgstrspng.so plugins/libgstrav1e.so plugins/libgstrsvideofx.so plugins/libgstrswebp.so 
env SODIUM_USE_PKG_CONFIG=1 NASM=/nix/store/q18jfxnilx7yc8zm0in2gk10fm2g802w-nasm-2.16.03/bin/nasm PKG_CONFIG=/nix/store/8vdiwpbh0g4avsd6x5v4s0di32vcl3dp-pkg-config-wrapper-0.29.2/bin/pkg-config PKG_CONFIG_PATH=/nix/store/8r624kms6cvfcg6mzl3arrxcjzzyjcs7-gstreamer-1.26.5-dev/lib/pkgconfig:/nix/store/g1zvzj5msg1d92jj2z9hn3b9n68rp8ap-glib-2.86.1-dev/lib/pkgconfig:/nix/store/hqvsiah013yzb17b13fn18fpqk7m13cg-zlib-1.3.1-dev/lib/pkgconfig:/nix/store/9pvv6nip8hbk19ca24wmncjir9pv8vas-libffi-3.5.2-dev/lib/pkgconfig:/nix/store/xxhrcqg9v2rb000r4jgffmi4n0iaq13q-gst-plugins-base-1.26.5-dev/lib/pkgconfig:/nix/store/vb7mcmb8sq7ab2x7d0ihph62falar66q-libdrm-2.4.128-dev/lib/pkgconfig:/nix/store/ydrckgnllgg8nmhdwni81h7xhcpnrlhd-openssl-3.6.0-dev/lib/pkgconfig:/nix/store/why5pbcax1xhy1g18qbhh54l3zvm8csl-pango-1.57.0-dev/lib/pkgconfig:/nix/store/kx95a2drx2mgkxb61k65xlvp0dcbpsly-cairo-1.18.4-dev/lib/pkgconfig:/nix/store/m4yklwaw26d8hhyl82fl6jmx1waqrakg-fontconfig-2.17.1-dev/lib/pkgconfig:/nix/store/zykjcxzj7mg1x325xxfnrymf50daqvgb-freetype-2.13.3-dev/lib/pkgconfig:/nix/store/q1a3bjhg3b4plgb7fk7zis1gi09rbi1d-bzip2-1.0.8-dev/lib/pkgconfig:/nix/store/9jixqayj11r1b2r4ikrwb3kc51innr6j-brotli-1.1.0-dev/lib/pkgconfig:/nix/store/251366801cw3qn4bqka2pp21hlpzwj1v-libpng-apng-1.6.50-dev/lib/pkgconfig:/nix/store/pw03xfrnb6a7nz6ivq6jijsx0n52afnp-pixman-0.46.4/lib/pkgconfig:/nix/store/1315vzcs2vm98pgsdzwsxm7i2mzjc0g7-libxext-1.3.6-dev/lib/pkgconfig:/nix/store/l7mab2s2kjsz2pz8dfgvh39af7w7gji1-xorgproto-2024.1/share/pkgconfig:/nix/store/qcw1za21lgqfpxr7365p64mlladhi2cc-libxau-1.0.12-dev/lib/pkgconfig:/nix/store/wkrn5svcggds11pbkyjfka7b2i3wbmhj-libxrender-0.9.12-dev/lib/pkgconfig:/nix/store/sbhg4bnrg0l22936dbwrnl33vzd3kcmf-libx11-1.8.12-dev/lib/pkgconfig:/nix/store/p7c0w266jlbzwh84qw6d5g5glbr8mzyp-libxcb-1.17.0-dev/lib/pkgconfig:/nix/store/fyf45yywbqkfzli3k153lngkkdhk7w58-harfbuzz-12.1.0-dev/lib/pkgconfig:/nix/store/3b62m9y45l3na95fl09jn7f5gdqgr9nj-graphite2-1.3.14-dev/lib/pkgconfig:/nix/store/mn1fbbhyy4y74143n7rl93qhxngyr1mw-libxft-2.3.9-dev/lib/pkgconfig:/nix/store/7zbigzd1c07fr50yfmsk0jyvlfvi8cn5-dav1d-1.5.2-dev/lib/pkgconfig:/nix/store/vpdmhakvz5ypm2q2rcsjz6hrybbdiak6-gtk4-4.20.3-dev/lib/pkgconfig:/nix/store/y66pci58v5axqy1zyfw6ny2akl2hfmc1-gdk-pixbuf-2.44.4-dev/lib/pkgconfig:/nix/store/xwljpgkz2akmk4yi6rlhxps8zly3rbgz-libtiff-4.7.1-dev/lib/pkgconfig:/nix/store/978afdy60i94ffw14rxsmpxr552v8xry-libjpeg-turbo-3.1.2-dev/lib/pkgconfig:/nix/store/6rva9sb5q040rndmc259xssc7f0ankc2-graphene-1.10.8-dev/lib/pkgconfig:/nix/store/qxvgjcqizyz0rhrwlm49i0ys2gcgavf0-wayland-1.24.0-dev/lib/pkgconfig:/nix/store/dqb6iv5hms21nhrp29q5dr08sxlc0nmx-vulkan-loader-1.4.328.0-dev/lib/pkgconfig:/nix/store/6546hslddlnvg5fmx8vv3man2blcprib-gsettings-desktop-schemas-49.1/share/pkgconfig:/nix/store/iwdrbfqmbxd62d50sg2ixx6lq40xm5pm-libsodium-1.0.20-dev/lib/pkgconfig:/nix/store/bcv98jffnvqxvyncf1bayz50r9wj7g3q-libwebp-1.6.0/lib/pkgconfig:/nix/store/5kwh3zivzr5qxbxmgcn3kw9jddpwxh1y-gst-plugins-bad-1.26.5-dev/lib/pkgconfig 'RUSTC=rustc -C linker=gcc' /nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/bin/python3.13 /build/source/cargo_wrapper.py build /build/source/build/plugins /build/source/plugins/.. /build/source/build release /nix/store/f2d5vzl8rdpxrfhrnab0595fsnlqbqcl-gst-plugins-rs-0.14.4 lib --packages gst-plugin-audiofx gst-plugin-claxon gst-plugin-lewton gst-plugin-spotify gst-plugin-file gst-plugin-sodium gst-plugin-threadshare gst-plugin-mp4 gst-plugin-fmp4 gst-plugin-aws gst-plugin-hlssink3 gst-plugin-ndi gst-plugin-onvif gst-plugin-raptorq gst-plugin-reqwest gst-plugin-rtp gst-plugin-webrtchttp gst-plugin-webrtc gst-plugin-textahead gst-plugin-json gst-plugin-regex gst-plugin-textwrap gst-plugin-fallbackswitch gst-plugin-togglerecord gst-plugin-tracers gst-plugin-uriplaylistbin gst-plugin-cdg gst-plugin-closedcaption gst-plugin-dav1d gst-plugin-ffv1 gst-plugin-flavors gst-plugin-gif gst-plugin-gtk4 gst-plugin-hsv gst-plugin-png gst-plugin-rav1e gst-plugin-videofx gst-plugin-webp --depfile plugins/gst-plugins-rs.dep --lib-suffixes so --target-dir /build/source/build/plugins/../target --features gst-plugin-rav1e/asm serde serde_json clap v1_20 gst/v1_20 v1_26 gst/v1_22 v1_22 gst/v1_26 clap gst-base/v1_26 v1_26 gst/v1_18 gst-base/v1_18 gst-video/v1_18 waylandegl x11egl x11glx dmabuf gio/v2_74 glib/v2_74 gtk_v4_20
ninja: build stopped: subcommand failed.
error: Cannot build '/nix/store/nnw2f5h4bxssddwl2wsaxvkm5r09h268-gst-plugins-rs-0.14.4.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/4w778z66y23kldks7z63gb7521l0k7h9-gst-plugins-rs-0.14.4-dev
         /nix/store/f2d5vzl8rdpxrfhrnab0595fsnlqbqcl-gst-plugins-rs-0.14.4
error: Cannot build '/nix/store/ny6lzjphrg4cl29jfwbgvglpziqxk815-gnome-contacts-49.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/sa8vzdb1ywwf4x55pvxmw5hs2m62y42z-gnome-contacts-49.0
error: Cannot build '/nix/store/8j315pcb97dc85dgyg415dg3cp6x9m63-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/j7inwj2m8hvnqy71mw9xkmd267ncdjpv-system-path
error: Cannot build '/nix/store/k9xl0gh1yly4rh6jfq76lnqxcfba5ysb-nixos-system-ls03064-25.11.1335.09eb77e94fa2.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/jx7pm7sch9vrrjaia7zpy8wg2ri5b5gl-nixos-system-ls03064-25.11.1335.09eb77e94fa2
Command 'nix-build '<nixpkgs/nixos>' --attr config.system.build.toplevel --no-out-link' returned non-zero exit status 100.
```
