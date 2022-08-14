From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging Request: GameScope
Date: Sun, 14 Aug 2022 12:28:20 +0000
Message-ID: <162562.c1214361591@nixpkgs.nixlore.dev>
In-Reply-To: <162562@nixpkgs.nixlore.dev>
References: <162562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162562#issuecomment-1214361591
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to use it in Steam by putting `gamescope -e -- %command%` into a game's launch options, but it crashes with a segfault (see logs). I'm running an AMD Zen 3 CPU & RDNA2 GPU w/ RADV.

logs
```
Aug 14 14:13:54 home-pc kernel: .gamescope-wrap[117194]: segfault at 70 ip 000000000043c451 sp 00007ffcbedc8c00 error 4 in .gamescope-wrapped[40a000+58000]
Aug 14 14:13:54 home-pc kernel: Code: 48 c7 83 a0 00 00 00 00 00 00 00 0f 11 43 10 0f 11 43 68 0f 11 43 78 66 89 44 24 05 c6 44 24 07 01 e8 23 f4 fc ff 48 89 43 08 <48> 8b 78 70 48 8d 73 10 e8 c2 de fc ff 48 8b 44 24 08 64 48 2b 04
Aug 14 14:13:54 home-pc systemd[1]: Started Process Core Dump (PID 117202/UID 0).
Aug 14 14:13:54 home-pc systemd-coredump[117203]: [🡕] Process 117194 (.gamescope-wrap) of user 1000 dumped core.
                                                  
                                                  Module /nix/store/sxgs416j8z3x9mj97939syyp8cv6064b-openssl-1.1.1q/lib/libcrypto.so.1.1 with build-id 8a831fbeb38ba6ac8d310e51bed2031840039e44
                                                  Module /nix/store/sxgs416j8z3x9mj97939syyp8cv6064b-openssl-1.1.1q/lib/libssl.so.1.1 with build-id c48e0b92e05b5d092872fafd275b917adb9efebd
                                                  Module /home/felschr/.local/share/Steam/ubuntu12_32/steam-runtime/usr/lib/x86_64-linux-gnu/libxml2.so.2.7.8 with build-id 59d7cde3f02a707378ede641b50062889cbc7230
                                                  Module /nix/store/i0wwbbvl2mpkjns1r59ndxrphhvfc3dw-libelf-0.8.13/lib/libelf.so.0.8.13 without build-id.
                                                  Module /nix/store/h3ligmwrcnc2yl744zsjzwnj90m6xdz5-libdrm-2.4.112/lib/libdrm_amdgpu.so.1.0.0 without build-id.
                                                  Module /nix/store/c5jza96paj5q1g26r7mxqdmm9gdw5hlp-llvm-13.0.1-lib/lib/libLLVM-13.so with build-id 26ea3485bd77c4edc79eb68b1682eede41474235
                                                  Module /nix/store/m8fgyi78gghj6nh5ilv3l4cvn6cg126r-libxshmfence-1.3/lib/libxshmfence.so.1.0.0 without build-id.
                                                  Module /nix/store/zjim3n0dph3zmc6nfbcsldfr3fj4ii19-libxcb-1.14/lib/libxcb-randr.so.0.1.0 without build-id.
                                                  Module /nix/store/zjim3n0dph3zmc6nfbcsldfr3fj4ii19-libxcb-1.14/lib/libxcb-sync.so.1.0.0 without build-id.
                                                  Module /nix/store/z18zgvspmxi88ipmk3f3nicvasfq3199-zlib-1.2.12/lib/libz.so.1.2.12 without build-id.
                                                  Module /home/felschr/.local/share/Steam/ubuntu12_64/steamoverlayvulkanlayer.so with build-id e6b4f2e708967cc6fc8c03575ae7778bb1bf426f
                                                  Module /home/felschr/.local/share/Steam/ubuntu12_64/libVkLayer_steam_fossilize.so with build-id e93e5d2bb7289523ab92a7258e8e306e9c552641
                                                  Module /nix/store/0zs6d6hkmb8z32z2q8f60qv0hx39ql66-dbus-1.14.0-lib/lib/libdbus-1.so.3.32.0 without build-id.
                                                  Module /nix/store/049dqvsq770v5zgnkqd5mfpjwbl3ng6d-libgcrypt-1.10.1/lib/libgcrypt.so.20.4.1 without build-id.
                                                  Module /home/felschr/.local/share/Steam/ubuntu12_32/steam-runtime/usr/lib/x86_64-linux-gnu/libgudev-1.0.so.0.1.1 with build-id 8db97454df9972ce6fdd2fe1a4230f3995d7fec0
                                                  Module /nix/store/5xf8637nb0gwwr773h71d9iv4bm75lmd-libX11-1.7.2/lib/libX11-xcb.so.1.0.0 without build-id.
                                                  Module /nix/store/x5v066skgv1gbl8xvrkd5kq230fg2pfi-glib-2.72.3/lib/libglib-2.0.so.0.7200.3 with build-id 0aad93c7b9bd90ba6bd8da73dbad02294c587bb2
                                                  Module /home/felschr/.local/share/Steam/ubuntu12_32/steam-runtime/usr/lib/x86_64-linux-gnu/libXdmcp.so.6.0.0 with build-id 5a6d0a23511264c4a03c0ad8e88beb3f51e899cb
                                                  Module /nix/store/g93v5klsgqj3wqlmpwf3gm97zmg07wi1-libgpg-error-1.42/lib/libgpg-error.so.0.32.0 without build-id.
                                                  Module /nix/store/zlmf778kv3whqsizzw9mpjbaz7b5hwbl-libudev0-shim-1/lib/libudev.so.0.0.9999 without build-id.
                                                  Module /nix/store/1g2bhd3h665y7z9ph01lwsmi7ymiv995-xz-5.2.5/lib/liblzma.so.5.2.5 without build-id.
                                                  Module /nix/store/x5v066skgv1gbl8xvrkd5kq230fg2pfi-glib-2.72.3/lib/libgobject-2.0.so.0.7200.3 with build-id 66f1dfd19e54143c9d26ff368e12f95fb7f2fcbe
                                                  Module /nix/store/yzycn28101y9v6disd23r86g1q3n4dsj-systemd-251.3/lib/libsystemd.so.0.34.0 without build-id.
                                                  Module /nix/store/0xrc4882jv4773yjq39acvg1sxc8x3sd-expat-2.4.8/lib/libexpat.so.1.8.8 without build-id.
                                                  Module /home/felschr/.local/share/Steam/ubuntu12_32/steam-runtime/usr/lib/x86_64-linux-gnu/libXau.so.6.0.0 with build-id fdb3f2ade4e85c551d0c39a5d963f51a533239b7
                                                  Module /nix/store/l677ivx0lpf5wbqr9dk3dk8rxnfqnqyx-libglvnd-1.4.0/lib/libGLdispatch.so.0.0.0 without build-id.
                                                  Module /nix/store/l677ivx0lpf5wbqr9dk3dk8rxnfqnqyx-libglvnd-1.4.0/lib/libGLX.so.0.0.0 without build-id.
                                                  Module /nix/store/zjim3n0dph3zmc6nfbcsldfr3fj4ii19-libxcb-1.14/lib/libxcb-res.so.0.0.0 without build-id.
                                                  Module /nix/store/zjim3n0dph3zmc6nfbcsldfr3fj4ii19-libxcb-1.14/lib/libxcb-composite.so.0.0.0 without build-id.
                                                  Module /nix/store/cvi2r99z2d4ckdhyx2jrg8yc4csaxhln-wayland-1.21.0/lib/libwayland-client.so.0.21.0 with build-id 6ec660e44c3777f72af1960048940a5a40026b83
                                                  Module /nix/store/zjim3n0dph3zmc6nfbcsldfr3fj4ii19-libxcb-1.14/lib/libxcb-xinput.so.0.1.0 without build-id.
                                                  Module /nix/store/zjim3n0dph3zmc6nfbcsldfr3fj4ii19-libxcb-1.14/lib/libxcb-xfixes.so.0.0.0 without build-id.
                                                  Module /nix/store/zjim3n0dph3zmc6nfbcsldfr3fj4ii19-libxcb-1.14/lib/libxcb-shm.so.0.0.0 without build-id.
                                                  Module /nix/store/zjim3n0dph3zmc6nfbcsldfr3fj4ii19-libxcb-1.14/lib/libxcb-render.so.0.0.0 without build-id.
                                                  Module /nix/store/zjim3n0dph3zmc6nfbcsldfr3fj4ii19-libxcb-1.14/lib/libxcb-present.so.0.0.0 without build-id.
                                                  Module /nix/store/zjim3n0dph3zmc6nfbcsldfr3fj4ii19-libxcb-1.14/lib/libxcb-dri3.so.0.0.0 without build-id.
                                                  Module /nix/store/l677ivx0lpf5wbqr9dk3dk8rxnfqnqyx-libglvnd-1.4.0/lib/libGLESv2.so.2.1.0 without build-id.
                                                  Module /nix/store/l677ivx0lpf5wbqr9dk3dk8rxnfqnqyx-libglvnd-1.4.0/lib/libEGL.so.1.1.0 without build-id.
                                                  Module /nix/store/65l4r68vgaikqjsxm1a1jwgqf76ryvrn-pixman-0.38.4/lib/libpixman-1.so.0.38.4 with build-id a5992cc8d962098f0f1566f39a64e9c4b579be2b
                                                  Module /nix/store/yzycn28101y9v6disd23r86g1q3n4dsj-systemd-251.3/lib/libudev.so.1.7.4 without build-id.
                                                  Module /nix/store/b2ardpnx01rmrrl39f01c5h0nj6pv9wh-mesa-22.1.4/lib/libgbm.so.1.0.0 without build-id.
                                                  Module /nix/store/1gkfsv7hq3qh6hrd005dm35c9f8vb3cm-libXScrnSaver-1.2.3/lib/libXss.so.1.0.0 without build-id.
                                                  Module /nix/store/l12q7ljpbkpyfml50v2bf8nlp8q5cmv5-libXrandr-1.5.2/lib/libXrandr.so.2.2.0 without build-id.
                                                  Module /nix/store/63wnizl0gpn86dphc0lr5qrgqk85rd8n-libXi-1.8/lib/libXi.so.6.1.0 without build-id.
                                                  Module /nix/store/dn5m02d7pscmnzpwp8a0rp9br10sl1b7-libXinerama-1.1.4/lib/libXinerama.so.1.0.0 without build-id.
                                                  Module /nix/store/7mlcmhcwhq1x5j0lrx58b2li24wh0lgl-libXcursor-1.2.0/lib/libXcursor.so.1.0.2 without build-id.
                                                  Module /nix/store/zjim3n0dph3zmc6nfbcsldfr3fj4ii19-libxcb-1.14/lib/libxcb.so.1.1.0 without build-id.
                                                  Module /nix/store/l677ivx0lpf5wbqr9dk3dk8rxnfqnqyx-libglvnd-1.4.0/lib/libGL.so.1.7.0 without build-id.
                                                  Module /nix/store/7fz6dhhriwv6n4kdg05qi8cwf7mfqza9-glibc-2.35-163/lib/librt.so.1 with build-id aa557c03cca754037d7989efbbcdb6b48ef5b15a
                                                  Module /nix/store/7fz6dhhriwv6n4kdg05qi8cwf7mfqza9-glibc-2.35-163/lib/libpthread.so.0 with build-id b59e50cf021fdc872dc49d194c9594fe7ba48906
                                                  Module /nix/store/7fz6dhhriwv6n4kdg05qi8cwf7mfqza9-glibc-2.35-163/lib/libdl.so.2 with build-id e24fc32b3f8cf5d7529a7593115ddf69ea879812
                                                  Module /nix/store/7fz6dhhriwv6n4kdg05qi8cwf7mfqza9-glibc-2.35-163/lib/libc.so.6 with build-id ea820e0850adf983a2ea0bd0002e33f891cbd95d
                                                  Module /nix/store/7fz6dhhriwv6n4kdg05qi8cwf7mfqza9-glibc-2.35-163/lib/libgcc_s.so.1 without build-id.
                                                  Module /nix/store/7fz6dhhriwv6n4kdg05qi8cwf7mfqza9-glibc-2.35-163/lib/libm.so.6 with build-id f158848ecd632c4bedb4dc6389a7d6e889914422
                                                  Module /nix/store/k2a429wpxgfwp4jaacl9iaqw4kxqjaxa-gcc-11.3.0-lib/lib/libstdc++.so.6.0.29 without build-id.
                                                  Module /nix/store/vs9fqz47mgy9pi4d5znz7c8gg962vrs3-pipewire-0.3.56-lib/lib/libpipewire-0.3.so.0.356.0 without build-id.
                                                  Module /nix/store/rl16p9lmr3sq65w0csmn23jk0w5vqgli-libcap-2.63-lib/lib/libcap.so.2.63 without build-id.
                                                  Module /nix/store/s3mqnlv1knwrj51yhfxfy2g8bnrpqkqd-libXtst-1.2.3/lib/libXtst.so.6.1.0 without build-id.
                                                  Module /nix/store/8sm28m48f0s5ciadkd5lldfmclwp3qry-vulkan-loader-1.3.211.0/lib/libvulkan.so.1.3.211 without build-id.
                                                  Module /nix/store/bp7331523c8x6sl4bdjc8l3l2yxhnqjn-SDL2-2.0.22/lib/libSDL2-2.0.so.0.22.0 without build-id.
                                                  Module /nix/store/35d0c097rghpi86dn43yv3px2dx4ddvb-libxkbcommon-1.4.1/lib/libxkbcommon.so.0.0.0 without build-id.
                                                  Module /nix/store/cvi2r99z2d4ckdhyx2jrg8yc4csaxhln-wayland-1.21.0/lib/libwayland-server.so.0.21.0 with build-id 50bc855dd8ec937fbad5592eeccd4ff886de55b4
                                                  Module /nix/store/h3ligmwrcnc2yl744zsjzwnj90m6xdz5-libdrm-2.4.112/lib/libdrm.so.2.4.0 without build-id.
                                                  Module /nix/store/jq1sfakq11mra0hp23ga5yzagz92dhjk-libXxf86vm-1.1.4/lib/libXxf86vm.so.1.0.0 without build-id.
                                                  Module /nix/store/5r9jxa0mrrhhciq6ppx372rd4qgrzzkj-libXext-1.3.4/lib/libXext.so.6.4.0 without build-id.
                                                  Module /nix/store/zi7d3ib6aby73pjy5ynlzdd3z45cbz8x-libXrender-0.9.10/lib/libXrender.so.1.3.0 without build-id.
                                                  Module /nix/store/7a514cn3j0h4k7bip1jv23bfhapyvja0-libXcomposite-0.4.5/lib/libXcomposite.so.1.0.0 without build-id.
                                                  Module /nix/store/k1n144bxqr8bfbbmzykglw4bxsidr0z7-libXfixes-6.0.0/lib/libXfixes.so.3.1.0 without build-id.
                                                  Module /nix/store/idj0d2nk9rwdyy7kcwmavbafxyyf420j-libXdamage-1.1.5/lib/libXdamage.so.1.1.0 without build-id.
                                                  Module /nix/store/5xf8637nb0gwwr773h71d9iv4bm75lmd-libX11-1.7.2/lib/libX11.so.6.4.0 without build-id.
                                                  Module /home/felschr/.local/share/Steam/ubuntu12_64/gameoverlayrenderer.so with build-id 82ee63bc8f1d4d35240f3cd7c8db973cd6d66bc7
                                                  Module linux-vdso.so.1 with build-id 00835eda360814a2ee1a8cba259df5c21379fb1a
                                                  Module libvulkan_radeon.so with build-id be4f43e21455c018549ca84d82579e448afef350
                                                  Module libncursesw.so.6 without build-id.
                                                  Module libvulkan_lvp.so without build-id.
                                                  Module libvulkan_intel.so with build-id 76f6a08bf0808129d51bac2d22910f64bf9c806a
                                                  Module amdvlk64.so without build-id.
                                                  Module libpcre.so.1 without build-id.
                                                  Module liblz4.so.1 without build-id.
                                                  Module libzstd.so.1 without build-id.
                                                  Module libwacom.so.9 without build-id.
                                                  Module libevdev.so.2 without build-id.
                                                  Module libmtdev.so.1 without build-id.
                                                  Module libxcb-errors.so.0 without build-id.
                                                  Module libxcb-icccm.so.4 without build-id.
                                                  Module libseat.so.1 without build-id.
                                                  Module libxcb-render-util.so.0 without build-id.
                                                  Module libinput.so.10 without build-id.
                                                  Module libffi.so.8 without build-id.
                                                  Module ld-linux-x86-64.so.2 with build-id a3d5b12f08868b7c28c4e98ed545a90690dcd7d9
                                                  Module libliftoff.so.0 without build-id.
                                                  Module libwlroots.so.10 without build-id.
                                                  Module libXRes.so.1 without build-id.
                                                  Module .gamescope-wrapped without build-id.
                                                  Stack trace of thread 117194:
                                                  #0  0x000000000043c451 _ZN27gamescope_xwayland_server_tC1EP10wl_display (.gamescope-wrapped + 0x3c451)
                                                  #1  0x000000000043c968 _Z13wlserver_initv (.gamescope-wrapped + 0x3c968)
                                                  #2  0x000000000040d304 main (.gamescope-wrapped + 0xd304)
                                                  #3  0x00007feab0e6224e __libc_start_call_main (/nix/store/7fz6dhhriwv6n4kdg05qi8cwf7mfqza9-glibc-2.35-163/lib/libc.so.6 + 0x2924e)
                                                  #4  0x00007feab0e62309 __libc_start_main@@GLIBC_2.34 (/nix/store/7fz6dhhriwv6n4kdg05qi8cwf7mfqza9-glibc-2.35-163/lib/libc.so.6 + 0x29309)
                                                  #5  0x000000000040e545 _start (.gamescope-wrapped + 0xe545)
                                                  
                                                  Stack trace of thread 117199:
                                                  #0  0x00007feab0ecdf3b malloc_consolidate (/nix/store/7fz6dhhriwv6n4kdg05qi8cwf7mfqza9-glibc-2.35-163/lib/libc.so.6 + 0x94f3b)
                                                  #1  0x00007feab0ed087c _int_malloc (/nix/store/7fz6dhhriwv6n4kdg05qi8cwf7mfqza9-glibc-2.35-163/lib/libc.so.6 + 0x9787c)
                                                  #2  0x00007feab0ed1cf7 __libc_malloc (/nix/store/7fz6dhhriwv6n4kdg05qi8cwf7mfqza9-glibc-2.35-163/lib/libc.so.6 + 0x98cf7)
                                                  #3  0x00007feaa26198d6 radv_compute_pipeline_create (libvulkan_radeon.so + 0xef8d6)
                                                  #4  0x00007feaa2619a1b radv_CreateComputePipelines (libvulkan_radeon.so + 0xefa1b)
                                                  #5  0x00007feaae8971f3 n/a (/home/felschr/.local/share/Steam/ubuntu12_64/libVkLayer_steam_fossilize.so + 0x411f3)
                                                  #6  0x0000000000000000 n/a (n/a + 0x0)
                                                  ELF object binary architecture: AMD x86-64
```
