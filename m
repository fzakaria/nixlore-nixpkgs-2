From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obconf: Re-init at unstable-2015-02-13
Date: Thu, 03 Feb 2022 00:10:54 +0000
Message-ID: <157868.c1028477207@nixpkgs.nixlore.dev>
In-Reply-To: <157868@nixpkgs.nixlore.dev>
References: <157868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157868#issuecomment-1028477207
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(On non-NixOS) I am getting a core dump on start:

```
       Message: Process 1149531 (.obconf-wrapped) of user 1000 dumped core.
                
                Module linux-vdso.so.1 with build-id e938c32a922c9e53cdae6451064e9c70c778ea77
                Module libnss_files.so.2 with build-id cde3042e970afb77b44340960d8dba1f6de22e53
                Module im-wayland.so with build-id 11239a3208e4fb960ef9597992074837459bcc60
                Module libgpg-error.so.0 without build-id.
                Module libgcrypt.so.20 without build-id.
                Module libcap.so.2 without build-id.
                Module liblz4.so.1 without build-id.
                Module libzstd.so.1 without build-id.
                Module liblzma.so.5 without build-id.
                Module libgcc_s.so.1 without build-id.
                Module libstdc++.so.6 without build-id.
                Module libicudata.so.70 without build-id.
                Module libsystemd.so.0 without build-id.
                Module libblkid.so.1 with build-id 29e11917f93668f60a7ddcec2afce2ab6ee85a68
                Module libGLX.so.0 without build-id.
                Module libGLdispatch.so.0 without build-id.
                Module libjson-glib-1.0.so.0 without build-id.
                Module libsqlite3.so.0 with build-id ca783e9837870e52c5679ea9b288fb7b4ce6494b
                Module libicui18n.so.70 without build-id.
                Module libicuuc.so.70 without build-id.
                Module libatspi.so.0 without build-id.
                Module libdbus-1.so.3 without build-id.
                Module libdatrie.so.1 without build-id.
                Module libXdmcp.so.6 without build-id.
                Module libXau.so.6 without build-id.
                Module ld-linux-x86-64.so.2 with build-id 11d55e5adc108ea0a64b634ee3895302b7ecf4e0
                Module libresolv.so.2 with build-id ec71254df373bc2cfa25d556a3c63ecf4cebd263
                Module libselinux.so.1 without build-id.
                Module libmount.so.1 with build-id 4bb75ad80b6707f14aa78885c75c8d85ff303c49
                Module libjpeg.so.62 without build-id.
                Module libGL.so.1 without build-id.
                Module libxcb-render.so.0 without build-id.
                Module libEGL.so.1 without build-id.
                Module libpixman-1.so.0 with build-id fe2ec5e32d2ce832555411be0eb0d957c28613f5
                Module libXcomposite.so.1 without build-id.
                Module libXcursor.so.1 without build-id.
                Module libwayland-egl.so.1 with build-id f121d6556864bfab4ede83174edd633e5817ee55
                Module libwayland-cursor.so.0 with build-id 3ff6aee3cb62147f579175e8bdd1b191497f8686
                Module libwayland-client.so.0 with build-id e91374233f252313518974fd6550720aa161a2e3
                Module libxkbcommon.so.0 without build-id.
                Module librt.so.1 with build-id 2f4cb111158546a6442e72583fcda040af897bee
                Module libXfixes.so.3 without build-id.
                Module libtracker-sparql-3.0.so.0 without build-id.
                Module libatk-bridge-2.0.so.0 without build-id.
                Module libXi.so.6 without build-id.
                Module libepoxy.so.0 without build-id.
                Module libgmodule-2.0.so.0 with build-id b449f3ac0c3d04e01588c311db84b4cbd80f5a3d
                Module libxcb-util.so.1 without build-id.
                Module libpcre.so.1 without build-id.
                Module libxcb-shm.so.0 without build-id.
                Module libX11-xcb.so.1 without build-id.
                Module libexpat.so.1 without build-id.
                Module libgraphite2.so.3 without build-id.
                Module libffi.so.8 without build-id.
                Module libthai.so.0 without build-id.
                Module libfribidi.so.0 without build-id.
                Module libm.so.6 with build-id 1a10110ccac0375f1840157bb8edc83ad90f6c98
                Module libdl.so.2 with build-id dee77fcb691ea06674943249df5384351b1f34d6
                Module libxcb.so.1 without build-id.
                Module libuuid.so.1 with build-id 9ebdf9e0fb771527597bfed11de017947dfb0090
                Module libpthread.so.0 with build-id def48aa2ff9e0b58184fe33ed85f0c202e126cdd
                Module libpng16.so.16 without build-id.
                Module libbz2.so.1 without build-id.
                Module libXext.so.6 without build-id.
                Module libXrandr.so.2 without build-id.
                Module libXrender.so.1 without build-id.
                Module libXinerama.so.1 without build-id.
                Module libc.so.6 with build-id 799f1a35c1303285af3912017e844c368a0da8d2
                Module libgio-2.0.so.0 with build-id d0aa07970502247f3024e352a843e68db9e9acb2
                Module libgdk_pixbuf-2.0.so.0 with build-id fb24361d08c36ea5c20d5874bc017ff377a23de1
                Module libcairo.so.2 with build-id af8027c3d290a18f2dae1cde4ea8092485a9f9c8
                Module libcairo-gobject.so.2 with build-id fe62ea4a8516986c8cc3420f0c0be73ceeddecd3
                Module libatk-1.0.so.0 without build-id.
                Module libpangocairo-1.0.so.0 without build-id.
                Module libz.so.1 without build-id.
                Module libgdk-3.so.0 with build-id 3c5071189b8e00aba90b0967ac28903ba589c58a
                Module libgtk-3.so.0 with build-id 4a458895542a54cc93f96effffbddc8d064162db
                Module libstartup-notification-1.so.0 without build-id.
                Module libxml2.so.2 without build-id.
                Module libglib-2.0.so.0 with build-id d999c7716ce90243eaf86188de07f0ab6edcb0bc
                Module libobt.so.2 without build-id.
                Module libImlib2.so.1 without build-id.
                Module libfreetype.so.6 without build-id.
                Module libXft.so.2 without build-id.
                Module libfontconfig.so.1 without build-id.
                Module libharfbuzz.so.0 without build-id.
                Module libgobject-2.0.so.0 with build-id 12b778e6f31b0961a563dbd9f9b6b248deb2750e
                Module libpango-1.0.so.0 without build-id.
                Module libpangoft2-1.0.so.0 without build-id.
                Module libpangoxft-1.0.so.0 without build-id.
                Module libX11.so.6 without build-id.
                Module libICE.so.6 without build-id.
                Module libSM.so.6 without build-id.
                Module libobrender.so.32 without build-id.
                Module .obconf-wrapped without build-id.
                Stack trace of thread 1149531:
                #0  0x00007fc883763ac9 RrInstanceNew (libobrender.so.32 + 0xcac9)
                #1  0x000000000040807a main (.obconf-wrapped + 0x807a)
                #2  0x00007fc882159790 __libc_start_main (libc.so.6 + 0x27790)
                #3  0x000000000040865a _start (.obconf-wrapped + 0x865a)
                
                Stack trace of thread 1149532:
                #0  0x00007fc882222c89 __poll (libc.so.6 + 0xf0c89)
                #1  0x00007fc883162d4e g_main_context_iterate.constprop.0 (libglib-2.0.so.0 + 0x56d4e)
                #2  0x00007fc883162e6f g_main_context_iteration (libglib-2.0.so.0 + 0x56e6f)
                #3  0x00007fc883162ec1 glib_worker_main (libglib-2.0.so.0 + 0x56ec1)
                #4  0x00007fc88318ce0d g_thread_proxy (libglib-2.0.so.0 + 0x80e0d)
                #5  0x00007fc882095d40 start_thread (libpthread.so.0 + 0x8d40)
                #6  0x00007fc88222e03f __clone (libc.so.6 + 0xfc03f)
                
                Stack trace of thread 1149533:
                #0  0x00007fc882227ac9 syscall (libc.so.6 + 0xf5ac9)
                #1  0x00007fc8831b64b2 g_cond_wait_until (libglib-2.0.so.0 + 0xaa4b2)
                #2  0x00007fc883131621 g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x25621)
                #3  0x00007fc88318d82a g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x8182a)
                #4  0x00007fc88318ce0d g_thread_proxy (libglib-2.0.so.0 + 0x80e0d)
                #5  0x00007fc882095d40 start_thread (libpthread.so.0 + 0x8d40)
                #6  0x00007fc88222e03f __clone (libc.so.6 + 0xfc03f)
                
                Stack trace of thread 1149534:
                #0  0x00007fc882222c89 __poll (libc.so.6 + 0xf0c89)
                #1  0x00007fc883162d4e g_main_context_iterate.constprop.0 (libglib-2.0.so.0 + 0x56d4e)
                #2  0x00007fc8831630ab g_main_loop_run (libglib-2.0.so.0 + 0x570ab)
                #3  0x00007fc882423da6 gdbus_shared_thread_func (libgio-2.0.so.0 + 0x11bda6)
                #4  0x00007fc88318ce0d g_thread_proxy (libglib-2.0.so.0 + 0x80e0d)
                #5  0x00007fc882095d40 start_thread (libpthread.so.0 + 0x8d40)
                #6  0x00007fc88222e03f __clone (libc.so.6 + 0xfc03f)
                ELF object binary architecture: AMD x86-64
```
