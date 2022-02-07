From: "rbozan" <rbozan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: react-native-debugger doesn't work (missing libdrm and more)
Date: Mon, 07 Feb 2022 15:11:15 +0000
Message-ID: <158478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158478
X-GitHub-Login: rbozan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.
```
/etc/nixos(master) » nix-shell -p react-native-debugger                                                             rbozan@DESKTOP-Robin
these paths will be fetched (59.17 MiB download, 224.54 MiB unpacked):
  /nix/store/qf0iy1n37x1g9vmszn5z4zfn05xmphdp-react-native-debugger-0.12.1
copying path '/nix/store/qf0iy1n37x1g9vmszn5z4zfn05xmphdp-react-native-debugger-0.12.1' from 'https://cache.nixos.org'...
react-native-debugger

[nix-shell:/etc/nixos]$ react-native-debugger
react-native-debugger: error while loading shared libraries: libdrm.so.2: cannot open shared object file: No such file or directory
```
```
ldd /nix/store/qf0iy1n37x1g9vmszn5z4zfn05xmphdp-react-native-debugger-0.12.1/bin/react-native-debugger
	linux-vdso.so.1 (0x00007ffe66102000)
	libffmpeg.so => /nix/store/qf0iy1n37x1g9vmszn5z4zfn05xmphdp-react-native-debugger-0.12.1/lib/libffmpeg.so (0x00007fc8ee169000)
	libdl.so.2 => /nix/store/41dj1v3qz9a5kjncpkxhmq50yg9r24dn-glibc-2.33-62/lib/libdl.so.2 (0x00007fc8ee164000)
	libpthread.so.0 => /nix/store/41dj1v3qz9a5kjncpkxhmq50yg9r24dn-glibc-2.33-62/lib/libpthread.so.0 (0x00007fc8ee144000)
	librt.so.1 => /nix/store/41dj1v3qz9a5kjncpkxhmq50yg9r24dn-glibc-2.33-62/lib/librt.so.1 (0x00007fc8ee139000)
	libgobject-2.0.so.0 => /nix/store/3gblis6mvxq4lw1j1lw0rzp9d3zz1w76-glib-2.70.1/lib/libgobject-2.0.so.0 (0x00007fc8ee0de000)
	libglib-2.0.so.0 => /nix/store/3gblis6mvxq4lw1j1lw0rzp9d3zz1w76-glib-2.70.1/lib/libglib-2.0.so.0 (0x00007fc8edfa4000)
	libgio-2.0.so.0 => /nix/store/3gblis6mvxq4lw1j1lw0rzp9d3zz1w76-glib-2.70.1/lib/libgio-2.0.so.0 (0x00007fc8eddc8000)
	libnss3.so => /nix/store/ykwa8l6kr783qk3zjn33qj9n12gsbz73-nss-3.73/lib/libnss3.so (0x00007fc8edc8a000)
	libnssutil3.so => /nix/store/ykwa8l6kr783qk3zjn33qj9n12gsbz73-nss-3.73/lib/libnssutil3.so (0x00007fc8edc57000)
	libsmime3.so => /nix/store/ykwa8l6kr783qk3zjn33qj9n12gsbz73-nss-3.73/lib/libsmime3.so (0x00007fc8edc2c000)
	libnspr4.so => /nix/store/60yb5vj1gb1lpms3r3zw63zfb9siqcyw-nspr-4.32/lib/libnspr4.so (0x00007fc8edbe9000)
	libatk-1.0.so.0 => /nix/store/9bdygknb508dqr27396j1q7v8j53f7qa-atk-2.36.0/lib/libatk-1.0.so.0 (0x00007fc8edbbd000)
	libatk-bridge-2.0.so.0 => /nix/store/z3nippfnkiy4c0gcdi9y44ayszpqqfk6-at-spi2-atk-2.38.0/lib/libatk-bridge-2.0.so.0 (0x00007fc8edb85000)
	libX11.so.6 => /nix/store/rhh49m3g22dwsajcrzws43yzmmb5j1sz-libX11-1.7.2/lib/libX11.so.6 (0x00007fc8eda40000)
	libX11-xcb.so.1 => /nix/store/rhh49m3g22dwsajcrzws43yzmmb5j1sz-libX11-1.7.2/lib/libX11-xcb.so.1 (0x00007fc8eda3b000)
	libxcb.so.1 => /nix/store/iswd1yqvdjjsvbsqnyz3x78bmp8dccak-libxcb-1.14/lib/libxcb.so.1 (0x00007fc8eda0f000)
	libdbus-1.so.3 => /nix/store/pmzqwrngypx1x4m5yzbyqnh6qz8f3avj-dbus-1.12.20-lib/lib/libdbus-1.so.3 (0x00007fc8ed9b7000)
	libgdk_pixbuf-2.0.so.0 => /nix/store/2nxwlyv24whl9fmi7i7n8cspic1ilzba-gdk-pixbuf-2.42.6/lib/libgdk_pixbuf-2.0.so.0 (0x00007fc8ed989000)
	libgtk-3.so.0 => /nix/store/70afygp86vrskfjfgdclgjwzgy2ch3gg-gtk+3-3.24.30/lib/libgtk-3.so.0 (0x00007fc8ed1ba000)
	libgdk-3.so.0 => /nix/store/70afygp86vrskfjfgdclgjwzgy2ch3gg-gtk+3-3.24.30/lib/libgdk-3.so.0 (0x00007fc8ed0b3000)
	libpangocairo-1.0.so.0 => /nix/store/7x76vbd8f2n87sdm0g6v99anck2d6a5p-pango-1.48.10/lib/libpangocairo-1.0.so.0 (0x00007fc8ed0a2000)
	libpango-1.0.so.0 => /nix/store/7x76vbd8f2n87sdm0g6v99anck2d6a5p-pango-1.48.10/lib/libpango-1.0.so.0 (0x00007fc8ed04c000)
	libcairo.so.2 => /nix/store/m37ciz0sfip23z79qmn3zn9an8jpf0hd-cairo-1.16.0/lib/libcairo.so.2 (0x00007fc8ecf0f000)
	libm.so.6 => /nix/store/41dj1v3qz9a5kjncpkxhmq50yg9r24dn-glibc-2.33-62/lib/libm.so.6 (0x00007fc8ecdce000)
	libXcomposite.so.1 => /nix/store/r3fkzzbqwv3d80r124xirb1zysx6jv97-libXcomposite-0.4.5/lib/libXcomposite.so.1 (0x00007fc8ecdc9000)
	libXdamage.so.1 => /nix/store/6jrcrdw9qsh32c0xjvkm10b41lifv05i-libXdamage-1.1.5/lib/libXdamage.so.1 (0x00007fc8ecdc4000)
	libXext.so.6 => /nix/store/jswcdywaxfikb1dm1jx5r67mcrqqqsc1-libXext-1.3.4/lib/libXext.so.6 (0x00007fc8ecdaf000)
	libXfixes.so.3 => /nix/store/2qb8j3lrdnfdnxflq623hirka3im8a9n-libXfixes-6.0.0/lib/libXfixes.so.3 (0x00007fc8ecda4000)
	libXrandr.so.2 => /nix/store/0hh91566fp5j4i5zm3lzkm9rzw1xv4jz-libXrandr-1.5.2/lib/libXrandr.so.2 (0x00007fc8ecd97000)
	libexpat.so.1 => /nix/store/if63r73rnr3xf6i25vv276cdbga2q9zn-expat-2.4.1/lib/libexpat.so.1 (0x00007fc8ecd66000)
	libdrm.so.2 => not found
	libxkbcommon.so.0 => not found
	libgbm.so.1 => not found
	libasound.so.2 => /nix/store/y6lxfmmk56mfc13h1r743xmd6idhhmnj-alsa-lib-1.2.5.1/lib/libasound.so.2 (0x00007fc8ecc5a000)
	libcups.so.2 => /nix/store/i6g6qpllq38l9brxr9a06k237k3j92cn-cups-2.3.3op2-lib/lib/libcups.so.2 (0x00007fc8ecbd0000)
	libatspi.so.0 => /nix/store/07mdlh09zg22fqwzwi5na2xf1avh3l7w-at-spi2-core-2.42.0/lib/libatspi.so.0 (0x00007fc8ecb94000)
	libgcc_s.so.1 => /nix/store/rv5vk9jzy8sifdqkyl9wj8ib8hgwf2xn-gcc-10.3.0-lib/lib/libgcc_s.so.1 (0x00007fc8ecb7a000)
	libc.so.6 => /nix/store/41dj1v3qz9a5kjncpkxhmq50yg9r24dn-glibc-2.33-62/lib/libc.so.6 (0x00007fc8ec9b5000)
	/nix/store/41dj1v3qz9a5kjncpkxhmq50yg9r24dn-glibc-2.33-62/lib/ld-linux-x86-64.so.2 => /nix/store/41dj1v3qz9a5kjncpkxhmq50yg9r24dn-glibc-2.33-62/lib64/ld-linux-x86-64.so.2 (0x00007fc8f6872000)
	libffi.so.8 => /nix/store/854qgdxv2zzmral9vbyqq7sybnxx6w67-libffi-3.4.2/lib/libffi.so.8 (0x00007fc8ec9a6000)
	libpcre.so.1 => /nix/store/dr3vpqrla3csqvd6n0b3dhnibmb3i52y-pcre-8.44/lib/libpcre.so.1 (0x00007fc8ec92d000)
	libgmodule-2.0.so.0 => /nix/store/3gblis6mvxq4lw1j1lw0rzp9d3zz1w76-glib-2.70.1/lib/libgmodule-2.0.so.0 (0x00007fc8ec926000)
	libz.so.1 => /nix/store/jjc6qxbjq4ghs6ibp3j1s904qp32zr3s-zlib-1.2.11/lib/libz.so.1 (0x00007fc8ec909000)
	libmount.so.1 => /nix/store/rm4vjqxwxs3n0w1n7nnna52s0z33mav8-util-linux-2.37.2-lib/lib/libmount.so.1 (0x00007fc8ec8a7000)
	libselinux.so.1 => /nix/store/7d1d606n9j581hhhsfk0ksxfmvjlayy6-libselinux-3.0/lib/libselinux.so.1 (0x00007fc8ec87a000)
	libresolv.so.2 => /nix/store/41dj1v3qz9a5kjncpkxhmq50yg9r24dn-glibc-2.33-62/lib/libresolv.so.2 (0x00007fc8ec862000)
	libplds4.so => /nix/store/60yb5vj1gb1lpms3r3zw63zfb9siqcyw-nspr-4.32/lib/libplds4.so (0x00007fc8ec85d000)
	libplc4.so => /nix/store/60yb5vj1gb1lpms3r3zw63zfb9siqcyw-nspr-4.32/lib/libplc4.so (0x00007fc8ec856000)
	libXau.so.6 => /nix/store/vdk0bwl7290jdsbxxyabbkfmmnck7fx2-libXau-1.0.9/lib/libXau.so.6 (0x00007fc8ec84f000)
	libXdmcp.so.6 => /nix/store/rwj3kwaajgkll1597k81gb784sh3iyc7-libXdmcp-1.1.3/lib/libXdmcp.so.6 (0x00007fc8ec847000)
	libsystemd.so.0 => /nix/store/zc9r3iin18bccr3sjgwsgd6snp8g9g27-systemd-249.7/lib/libsystemd.so.0 (0x00007fc8ec764000)
	libpng16.so.16 => /nix/store/q2hpg96cfgx0lh4gygdl4y2aj5qqflfi-libpng-apng-1.6.37/lib/libpng16.so.16 (0x00007fc8ec72a000)
	libjpeg.so.62 => /nix/store/jc8dc61kwyb6s9ijwby6db23l9szdpgl-libjpeg-turbo-2.1.2/lib/libjpeg.so.62 (0x00007fc8ec671000)
	libharfbuzz.so.0 => /nix/store/f2lkn9mvn5xkszqln41j7n0dzgxy650b-harfbuzz-3.0.0/lib/libharfbuzz.so.0 (0x00007fc8ec57e000)
	libpangoft2-1.0.so.0 => /nix/store/7x76vbd8f2n87sdm0g6v99anck2d6a5p-pango-1.48.10/lib/libpangoft2-1.0.so.0 (0x00007fc8ec564000)
	libfontconfig.so.1 => /nix/store/4ssgnyxqmcw5vw96g3inmg31m1f901m9-fontconfig-2.13.94-lib/lib/libfontconfig.so.1 (0x00007fc8ec518000)
	libfreetype.so.6 => /nix/store/bq559f84iwqj1jhklwsih67ww4j4gn1a-freetype-2.11.0/lib/libfreetype.so.6 (0x00007fc8ec44c000)
	libfribidi.so.0 => /nix/store/5y2h8n1apwlfnz1msafcf69md6f4h4mw-fribidi-1.0.10/lib/libfribidi.so.0 (0x00007fc8ec42d000)
	libcairo-gobject.so.2 => /nix/store/m37ciz0sfip23z79qmn3zn9an8jpf0hd-cairo-1.16.0/lib/libcairo-gobject.so.2 (0x00007fc8ec421000)
	libepoxy.so.0 => /nix/store/pj9hysb49x9021pmkimz0k8223qqfshn-libepoxy-1.5.4/lib/libepoxy.so.0 (0x00007fc8ec2eb000)
	libXi.so.6 => /nix/store/kv9k24xh1ma6ji273a61503mr56ac9a2-libXi-1.8/lib/libXi.so.6 (0x00007fc8ec2d7000)
	libtracker-sparql-3.0.so.0 => /nix/store/1zrdpl9n4cisfsk2vvrbca1fadk9g8ri-tracker-3.2.1/lib/libtracker-sparql-3.0.so.0 (0x00007fc8ec1c1000)
	libxkbcommon.so.0 => /nix/store/7rdrb8g6isprd53g7lzk3by1qln85is3-libxkbcommon-1.3.1/lib/libxkbcommon.so.0 (0x00007fc8ec17b000)
	libwayland-client.so.0 => /nix/store/my2mp5qmyk0l56fs9c12c16r61ivkgg7-wayland-1.19.0/lib/libwayland-client.so.0 (0x00007fc8ec169000)
	libwayland-cursor.so.0 => /nix/store/my2mp5qmyk0l56fs9c12c16r61ivkgg7-wayland-1.19.0/lib/libwayland-cursor.so.0 (0x00007fc8ec15f000)
	libwayland-egl.so.1 => /nix/store/my2mp5qmyk0l56fs9c12c16r61ivkgg7-wayland-1.19.0/lib/libwayland-egl.so.1 (0x00007fc8ec158000)
	libXcursor.so.1 => /nix/store/byyd0v25sr3fyzqhkdj151pcdyxndc3l-libXcursor-1.2.0/lib/libXcursor.so.1 (0x00007fc8ec14b000)
	libXinerama.so.1 => /nix/store/pfps23xygsm6llb8kvhkjd7s71xzxvgs-libXinerama-1.1.4/lib/libXinerama.so.1 (0x00007fc8ec146000)
	libthai.so.0 => /nix/store/8p5fp8nnzg0lzgfps09yj0lqsiqafa60-libthai-0.1.28/lib/libthai.so.0 (0x00007fc8ec13a000)
	libpixman-1.so.0 => /nix/store/qch0midyw24vzb746xa9j4k3bjva8f4b-pixman-0.38.4/lib/libpixman-1.so.0 (0x00007fc8ec08e000)
	libEGL.so.1 => /nix/store/8s29vfqn2agmqgxl4qba26sw7lf8511v-libglvnd-1.3.4/lib/libEGL.so.1 (0x00007fc8ec078000)
	libxcb-shm.so.0 => /nix/store/iswd1yqvdjjsvbsqnyz3x78bmp8dccak-libxcb-1.14/lib/libxcb-shm.so.0 (0x00007fc8ec073000)
	libxcb-render.so.0 => /nix/store/iswd1yqvdjjsvbsqnyz3x78bmp8dccak-libxcb-1.14/lib/libxcb-render.so.0 (0x00007fc8ec063000)
	libXrender.so.1 => /nix/store/q35a27s1yk4pgazdnzhi9qb2qv7czdan-libXrender-0.9.10/lib/libXrender.so.1 (0x00007fc8ec056000)
	libGL.so.1 => /nix/store/8s29vfqn2agmqgxl4qba26sw7lf8511v-libglvnd-1.3.4/lib/libGL.so.1 (0x00007fc8ebfc6000)
	libavahi-common.so.3 => /nix/store/fhvkz4fs7p4csxywx8cwszx85c44lipx-avahi-0.8/lib/libavahi-common.so.3 (0x00007fc8ebfb6000)
	libavahi-client.so.3 => /nix/store/fhvkz4fs7p4csxywx8cwszx85c44lipx-avahi-0.8/lib/libavahi-client.so.3 (0x00007fc8ebfa2000)
	libgnutls.so.30 => /nix/store/r5g5if63q1yvbwq3g4gyfndmk6387rwp-gnutls-3.7.2/lib/libgnutls.so.30 (0x00007fc8ebd9f000)
	libcrypt.so.1 => /nix/store/41dj1v3qz9a5kjncpkxhmq50yg9r24dn-glibc-2.33-62/lib/libcrypt.so.1 (0x00007fc8ebd63000)
	libblkid.so.1 => /nix/store/rm4vjqxwxs3n0w1n7nnna52s0z33mav8-util-linux-2.37.2-lib/lib/libblkid.so.1 (0x00007fc8ebd0d000)
	liblzma.so.5 => /nix/store/r3fp76bzvgh1gy57xssscnr87zrjagqf-xz-5.2.5/lib/liblzma.so.5 (0x00007fc8ebce3000)
	libzstd.so.1 => /nix/store/dmsyx31mzhrl07jjyabc5d3vgiprkqqd-zstd-1.5.0/lib/libzstd.so.1 (0x00007fc8ebbf8000)
	liblz4.so.1 => /nix/store/9bqg4pzpyyrl98bnfjgnppj4ywyvb4bi-lz4-1.9.3/lib/liblz4.so.1 (0x00007fc8ebbc4000)
	libcap.so.2 => /nix/store/372m8f09kas0yv669jyln0iij4qb2lb6-libcap-2.49-lib/lib/libcap.so.2 (0x00007fc8ebbb9000)
	libgcrypt.so.20 => /nix/store/0lv86s29w7pzn896z1r9672ss2frnxs2-libgcrypt-1.9.4/lib/libgcrypt.so.20 (0x00007fc8eba7d000)
	libgraphite2.so.3 => /nix/store/y5ln9c147j7ikpaxbzr010zc706a1plh-graphite2-1.3.14/lib/libgraphite2.so.3 (0x00007fc8eba53000)
	libbz2.so.1 => /nix/store/s3bdv799b9fsgk6rdylf1bwvdnyf7il2-bzip2-1.0.6.0.2/lib/libbz2.so.1 (0x00007fc8eba3e000)
	libicuuc.so.70 => /nix/store/f50xdpib1rcyjxk07qa2sf1l0w7lg2n7-icu4c-70.1/lib/libicuuc.so.70 (0x00007fc8eb83e000)
	libicui18n.so.70 => /nix/store/f50xdpib1rcyjxk07qa2sf1l0w7lg2n7-icu4c-70.1/lib/libicui18n.so.70 (0x00007fc8eb505000)
	libsqlite3.so.0 => /nix/store/hq7f6b5xl6s585j2mk7b7d9lpb2hf04b-sqlite-3.36.0/lib/libsqlite3.so.0 (0x00007fc8eb3c0000)
	libjson-glib-1.0.so.0 => /nix/store/81xh3ihp3wj4piymiyalw9xdd4ffaabl-json-glib-1.6.6/lib/libjson-glib-1.0.so.0 (0x00007fc8eb394000)
	libxml2.so.2 => /nix/store/g7pq4pdfzdsmww4z8zjykfw2ywn8g2vm-libxml2-2.9.12/lib/libxml2.so.2 (0x00007fc8eb226000)
	libdatrie.so.1 => /nix/store/r8vxnw1pinimh2xlnpigxrngifcklpjv-libdatrie-2019-12-20-lib/lib/libdatrie.so.1 (0x00007fc8eb21c000)
	libGLdispatch.so.0 => /nix/store/8s29vfqn2agmqgxl4qba26sw7lf8511v-libglvnd-1.3.4/lib/libGLdispatch.so.0 (0x00007fc8eb161000)
	libGLX.so.0 => /nix/store/8s29vfqn2agmqgxl4qba26sw7lf8511v-libglvnd-1.3.4/lib/libGLX.so.0 (0x00007fc8eb12c000)
	libssp.so.0 => /nix/store/rv5vk9jzy8sifdqkyl9wj8ib8hgwf2xn-gcc-10.3.0-lib/lib/libssp.so.0 (0x00007fc8eb127000)
	libp11-kit.so.0 => /nix/store/3x6dxf4hpqkvdh3afkdx8ll7hdhzl1rm-p11-kit-0.24.0/lib/libp11-kit.so.0 (0x00007fc8eaff0000)
	libunistring.so.2 => /nix/store/lrhl751psj7fwfc009wqy2b62pwccnvf-libunistring-0.9.10/lib/libunistring.so.2 (0x00007fc8eae6d000)
	libtasn1.so.6 => /nix/store/xb9lj04d6zp3zfmagkwwfzwkkh6qjkl4-libtasn1-4.17.0/lib/libtasn1.so.6 (0x00007fc8eae57000)
	libnettle.so.8 => /nix/store/g37n6iszi0cw459fnfr72vwrlwi3g6c6-nettle-3.7.3/lib/libnettle.so.8 (0x00007fc8eae0e000)
	libhogweed.so.6 => /nix/store/g37n6iszi0cw459fnfr72vwrlwi3g6c6-nettle-3.7.3/lib/libhogweed.so.6 (0x00007fc8eadc4000)
	libgmp.so.10 => /nix/store/lfhpr1aq87k3czlgi29ivnh099vqsbhw-gmp-6.2.1/lib/libgmp.so.10 (0x00007fc8ead20000)
	libgpg-error.so.0 => /nix/store/5gz368dgqksqxjag2h718aw6vi88a58c-libgpg-error-1.42/lib/libgpg-error.so.0 (0x00007fc8eacf9000)
	libicudata.so.70 => /nix/store/f50xdpib1rcyjxk07qa2sf1l0w7lg2n7-icu4c-70.1/lib/libicudata.so.70 (0x00007fc8e90dd000)
	libstdc++.so.6 => /nix/store/rv5vk9jzy8sifdqkyl9wj8ib8hgwf2xn-gcc-10.3.0-lib/lib/libstdc++.so.6 (0x00007fc8e8f08000)

```
### Steps To Reproduce
Steps to reproduce the behavior:
1. ...
2. ...
3. ...

### Expected behavior
A clear and concise description of what you expected to happen.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.93, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11.335526.6c4b9f1a2fd, home-manager-21.11, nixos-unstable-22.05pre341453.ac169ec6371"`
 - channels(rbozan): `"home-manager-21.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/158478
