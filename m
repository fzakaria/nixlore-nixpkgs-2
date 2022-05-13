From: "benwbooth" <benwbooth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wezterm: libEGL.so: libEGL.so: cannot open shared object file: No such file or directory
Date: Fri, 13 May 2022 15:42:06 +0000
Message-ID: <172878.c1126191639@nixpkgs.nixlore.dev>
In-Reply-To: <172878@nixpkgs.nixlore.dev>
References: <172878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172878#issuecomment-1126191639
X-GitHub-Login: benwbooth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The weird thing is it looks like libEGL is in there if I run `ldd`:

```
$ ldd /home/bbooth/.nix-profile/bin/wezterm-gui
	linux-vdso.so.1 (0x00007ffd813a1000)
	/nix/store/pi2h6nky70gww75w05zq1ch9fmycrvvy-libGL-1.4.0/lib/libEGL.so.1 (0x00007f16aa1ee000)
	libssl.so.1.1 => /nix/store/2aprvflf41z1dfma87mzd3md51xm2g71-openssl-1.1.1m/lib/libssl.so.1.1 (0x00007f16aa157000)
	libcrypto.so.1.1 => /nix/store/2aprvflf41z1dfma87mzd3md51xm2g71-openssl-1.1.1m/lib/libcrypto.so.1.1 (0x00007f16a9e67000)
	libdl.so.2 => /nix/store/4s21k8k7p1mfik0b33r2spq5hq7774k1-glibc-2.33-108/lib/libdl.so.2 (0x00007f16a9e62000)
	libxcb-util.so.1 => /nix/store/zvh4j1c2w4q8zlc1xrvxpp242pdmkxs4-xcb-util-0.4.0/lib/libxcb-util.so.1 (0x00007f16a9e5a000)
	libxcb.so.1 => /nix/store/n1h6395818hn30bi5dk31smjwvhwawax-libxcb-1.14/lib/libxcb.so.1 (0x00007f16a9e2e000)
	libxkbcommon.so.0 => /nix/store/xk8lbp1dabz3vm49j22jgmlyqf3gcxw3-libxkbcommon-1.3.1/lib/libxkbcommon.so.0 (0x00007f16a9de8000)
	libxkbcommon-x11.so.0 => /nix/store/xk8lbp1dabz3vm49j22jgmlyqf3gcxw3-libxkbcommon-1.3.1/lib/libxkbcommon-x11.so.0 (0x00007f16a9ddb000)
	libxcb-icccm.so.4 => /nix/store/ysj4pshwqiairh83hrzzhl0bjpsqwbbn-xcb-util-wm-0.4.1/lib/libxcb-icccm.so.4 (0x00007f16a9dd3000)
	libxcb-ewmh.so.2 => /nix/store/ysj4pshwqiairh83hrzzhl0bjpsqwbbn-xcb-util-wm-0.4.1/lib/libxcb-ewmh.so.2 (0x00007f16a9dc3000)
	libxcb-image.so.0 => /nix/store/9z420ar1r47y0bpwi86d8r8h8nachwh2-xcb-util-image-0.4.0/lib/libxcb-image.so.0 (0x00007f16a9dbc000)
	libxcb-keysyms.so.1 => /nix/store/pak2l8pq11wpl6jhpydwalg4rlx92lgc-xcb-util-keysyms-0.4.0/lib/libxcb-keysyms.so.1 (0x00007f16a9db7000)
	libX11-xcb.so.1 => /nix/store/6pdb0rz2w2hsfsy66kwrbz67jd424wv7-libX11-1.7.2/lib/libX11-xcb.so.1 (0x00007f16a9db2000)
	libxcb-render.so.0 => /nix/store/n1h6395818hn30bi5dk31smjwvhwawax-libxcb-1.14/lib/libxcb-render.so.0 (0x00007f16a9da0000)
	libxcb-xkb.so.1 => /nix/store/n1h6395818hn30bi5dk31smjwvhwawax-libxcb-1.14/lib/libxcb-xkb.so.1 (0x00007f16a9d82000)
	libX11.so.6 => /nix/store/6pdb0rz2w2hsfsy66kwrbz67jd424wv7-libX11-1.7.2/lib/libX11.so.6 (0x00007f16a9c3d000)
	libfontconfig.so.1 => /nix/store/wyf7am3d1xpzx6nagqq1j4ha07vlgrw8-fontconfig-2.13.94-lib/lib/libfontconfig.so.1 (0x00007f16a9bf1000)
	libc.so.6 => /nix/store/4s21k8k7p1mfik0b33r2spq5hq7774k1-glibc-2.33-108/lib/libc.so.6 (0x00007f16a9a1b000)
	/nix/store/4s21k8k7p1mfik0b33r2spq5hq7774k1-glibc-2.33-108/lib/ld-linux-x86-64.so.2 => /usr/lib64/ld-linux-x86-64.so.2 (0x00007f16ad476000)
	libwayland-egl.so.1 => /nix/store/pz2wx67gskw438ysws82nwk84whwd63d-wayland-1.20.0/lib/libwayland-egl.so.1 (0x00007f16a9a14000)
	libwayland-client.so.0 => /nix/store/pz2wx67gskw438ysws82nwk84whwd63d-wayland-1.20.0/lib/libwayland-client.so.0 (0x00007f16a9a01000)
	libgcc_s.so.1 => /nix/store/4s21k8k7p1mfik0b33r2spq5hq7774k1-glibc-2.33-108/lib/libgcc_s.so.1 (0x00007f16a99e7000)
	libutil.so.1 => /nix/store/4s21k8k7p1mfik0b33r2spq5hq7774k1-glibc-2.33-108/lib/libutil.so.1 (0x00007f16a99e2000)
	librt.so.1 => /nix/store/4s21k8k7p1mfik0b33r2spq5hq7774k1-glibc-2.33-108/lib/librt.so.1 (0x00007f16a99d7000)
	libpthread.so.0 => /nix/store/4s21k8k7p1mfik0b33r2spq5hq7774k1-glibc-2.33-108/lib/libpthread.so.0 (0x00007f16a99b7000)
	libm.so.6 => /nix/store/4s21k8k7p1mfik0b33r2spq5hq7774k1-glibc-2.33-108/lib/libm.so.6 (0x00007f16a9874000)
	libGLdispatch.so.0 => /nix/store/5lzlfgrc37wqj400b4qgpaa6kc9d2wr1-libglvnd-1.4.0/lib/libGLdispatch.so.0 (0x00007f16a97bb000)
	libXau.so.6 => /nix/store/x14h74lzrxk7j05pgqmba8yicb2bms6f-libXau-1.0.9/lib/libXau.so.6 (0x00007f16a97b6000)
	libXdmcp.so.6 => /nix/store/3ijd7iqmnwqvfyv4k8l5a8qw33agi1br-libXdmcp-1.1.3/lib/libXdmcp.so.6 (0x00007f16a97ae000)
	libxcb-shm.so.0 => /nix/store/n1h6395818hn30bi5dk31smjwvhwawax-libxcb-1.14/lib/libxcb-shm.so.0 (0x00007f16a97a7000)
	libfreetype.so.6 => /nix/store/451fhyz2g9rgk7bd7nxgxjkx015ms0ms-freetype-2.11.1/lib/libfreetype.so.6 (0x00007f16a96e0000)
	libbz2.so.1 => /nix/store/nsgg55q1kh1ala68pas78hzfxsb3bnjk-bzip2-1.0.6.0.2/lib/libbz2.so.1 (0x00007f16a96cd000)
	libpng16.so.16 => /nix/store/vdcdfx068hmwqdd6wvsk5a6djlgrqfw4-libpng-apng-1.6.37/lib/libpng16.so.16 (0x00007f16a9693000)
	libz.so.1 => /nix/store/bqjh8dc6m5plswxrmmn9x4cpxrrw94lv-zlib-1.2.11/lib/libz.so.1 (0x00007f16a9674000)
	libexpat.so.1 => /nix/store/hwzah8ba3p9pwwv9zwdy5ysw8m7sljjw-expat-2.4.4/lib/libexpat.so.1 (0x00007f16a9643000)
	libffi.so.8 => /nix/store/5kmd81rnn4i8a9pd0z6hcv5skyd9hxfd-libffi-3.4.2/lib/libffi.so.8 (0x00007f16a9636000)

```
