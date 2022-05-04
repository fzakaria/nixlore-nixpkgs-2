From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging] meson: 0.61.2 -> 0.63.0
Date: Wed, 04 May 2022 17:59:26 +0000
Message-ID: <171069.c1117643843@nixpkgs.nixlore.dev>
In-Reply-To: <171069@nixpkgs.nixlore.dev>
References: <171069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171069#issuecomment-1117643843
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Other breakages I see:

egl-wayland (cross)
```
[3/25] Generating wayland-eglstream/wayland-eglstream-protocol.c with a custom command
[4/25] Generating wayland-eglstream/wayland-eglstream-controller-client-protocol.h with a custom command
[5/25] Generating wayland-eglstream/wayland-eglstream-controller-protocol.c with a custom command
[6/25] Generating wayland-drm/wayland-drm-server-protocol.h with a custom command
[7/25] Generating wayland-drm/wayland-drm-protocol.c with a custom command
[8/25] Generating 'src/libnvidia-egl-wayland.so.1.1.9.p/linux-dmabuf-unstable-v1-client-protocol.h'.
[9/25] Generating 'src/libnvidia-egl-wayland.so.1.1.9.p/linux-dmabuf-unstable-v1-protocol.c'.
[10/25] Compiling C object src/libnvidia-egl-wayland.so.1.1.9.p/meson-generated_.._.._wayland-eglstream_wayland-eglstream-protocol.c.o
FAILED: src/libnvidia-egl-wayland.so.1.1.9.p/meson-generated_.._.._wayland-eglstream_wayland-eglstream-protocol.c.o 
aarch64-unknown-linux-gnu-gcc -Isrc/libnvidia-egl-wayland.so.1.1.9.p -Isrc -I../src -I../include -I../wayland-egl -Iwayland-eglstream -Iwayland-drm -I/nix/store/jc2mbi3sn6lmnn5vy8r6dny1q2q3lzgk-eglexternalplatform-aarch64-unknown-linux-gnu-1.1/include -I/nix/store/ql0l7d5vp6fsz8rdmhjgxxdll03cdyd5-wayland-aarch64-unknown-linux-gnu-1.20.0-dev/include -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -std=gnu99 -O0 -Wall -Werror -fvisibility=hidden -DWL_HIDE_DEPRECATED -Wno-pedantic -fPIC -pthread -MD -MQ src/libnvidia-egl-wayland.so.1.1.9.p/meson-generated_.._.._wayland-eglstream_wayland-eglstream-protocol.c.o -MF src/libnvidia-egl-wayland.so.1.1.9.p/meson-generated_.._.._wayland-eglstream_wayland-eglstream-protocol.c.o.d -o src/libnvidia-egl-wayland.so.1.1.9.p/meson-generated_.._.._wayland-eglstream_wayland-eglstream-protocol.c.o -c wayland-eglstream/wayland-eglstream-protocol.c
In file included from /nix/store/90w1xc901w88aa4mwg7ihlrfljv26bz3-aarch64-unknown-linux-gnu-stage-final-gcc-debug-9.3.0/aarch64-unknown-linux-gnu/sys-include/bits/libc-header-start.h:33,
                 from /nix/store/90w1xc901w88aa4mwg7ihlrfljv26bz3-aarch64-unknown-linux-gnu-stage-final-gcc-debug-9.3.0/aarch64-unknown-linux-gnu/sys-include/stdlib.h:25,
                 from wayland-eglstream/wayland-eglstream-protocol.c:25:
/nix/store/90w1xc901w88aa4mwg7ihlrfljv26bz3-aarch64-unknown-linux-gnu-stage-final-gcc-debug-9.3.0/aarch64-unknown-linux-gnu/sys-include/features.h:412:4: error: #warning _FORTIFY_SOURCE requires compiling with optimization (-O) [-Werror=cpp]
  412 | #  warning _FORTIFY_SOURCE requires compiling with optimization (-O)
      |    ^~~~~~~
cc1: all warnings being treated as errors
ninja: build stopped: subcommand failed.
```
wayland-protocols (native & cross)
```
Found ninja-1.10.2 at /nix/store/0jqz0l2ggnjx44k1k3d9754bd7hr9496-ninja-1.10.2/bin/ninja
meson: enabled parallel building
building
build flags: -j8 -l8
[1/277] Generating tests/presentation-time-client.h with a custom command
[2/277] Generating tests/presentation-time-server.h with a custom command
[3/277] Generating tests/presentation-time-code.c with a custom command
[4/277] Generating tests/test-build-pedantic-stable_presentation_time_presentation_time_xml.c with a custom command
[5/277] Compiling C object tests/test-build-pedantic-stable_presentation_time_presentation_time_xml.p/meson-generated_.._test-build-pedantic-stable_presentation_time_presentation_time_xml.c.o
FAILED: tests/test-build-pedantic-stable_presentation_time_presentation_time_xml.p/meson-generated_.._test-build-pedantic-stable_presentation_time_presentation_time_xml.c.o 
gcc -Itests/test-build-pedantic-stable_presentation_time_presentation_time_xml.p -Itests -I../tests -I/nix/store/sb57ajqxzx6z5lcch23ksf376h7gjprd-wayland-1.20.0-dev/include -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -O0 -std=c99 -pedantic -Wall -Werror -MD -MQ tests/test-build-pedantic-stable_presentation_time_presentation_time_xml.p/meson-generated_.._test-build-pedantic-stable_presentation_time_presentation_time_xml.c.o -MF tests/test-build-pedantic-stable_presentation_time_presentation_time_xml.p/meson-generated_.._test-build-pedantic-stable_presentation_time_presentation_time_xml.c.o.d -o tests/test-build-pedantic-stable_presentation_time_presentation_time_xml.p/meson-generated_.._test-build-pedantic-stable_presentation_time_presentation_time_xml.c.o -c tests/test-build-pedantic-stable_presentation_time_presentation_time_xml.c
In file included from /nix/store/slzsc2n9p3kvfxwrinjacxic458b8bii-glibc-2.34-115-dev/include/bits/libc-header-start.h:33,
                 from /nix/store/slzsc2n9p3kvfxwrinjacxic458b8bii-glibc-2.34-115-dev/include/stdint.h:26,
                 from /nix/store/i633yj06994wbb89b88nm5kb4pbm8h4r-gcc-11.3.0/lib/gcc/x86_64-unknown-linux-gnu/11.3.0/include/stdint.h:9,
                 from /build/wayland-protocols-1.25/build/tests/presentation-time-client.h:6,
                 from tests/test-build-pedantic-stable_presentation_time_presentation_time_xml.c:1:
/nix/store/slzsc2n9p3kvfxwrinjacxic458b8bii-glibc-2.34-115-dev/include/features.h:412:4: error: #warning _FORTIFY_SOURCE requires compiling with optimization (-O) [-Werror=cpp]
  412 | #  warning _FORTIFY_SOURCE requires compiling with optimization (-O)
      |    ^~~~~~~
cc1: all warnings being treated as errors
ninja: build stopped: subcommand failed.
```
swaybg (cross)
```
build flags: -j8 -l8
[1/20] Generating 'libclient_protos.a.p/xdg-shell-protocol.c'.
[2/20] Generating 'libclient_protos.a.p/xdg-output-unstable-v1-protocol.c'.
[3/20] Generating 'libclient_protos.a.p/wlr-layer-shell-unstable-v1-protocol.c'.
[4/20] Generating 'libclient_protos.a.p/xdg-shell-client-protocol.h'.
[5/20] Generating 'libclient_protos.a.p/xdg-output-unstable-v1-client-protocol.h'.
[6/20] Generating 'libclient_protos.a.p/wlr-layer-shell-unstable-v1-client-protocol.h'.
[7/20] Compiling C object libclient_protos.a.p/meson-generated_xdg-shell-protocol.c.o
FAILED: libclient_protos.a.p/meson-generated_xdg-shell-protocol.c.o 
aarch64-unknown-linux-gnu-gcc -Ilibclient_protos.a.p -I. -I.. -I/nix/store/ql0l7d5vp6fsz8rdmhjgxxdll03cdyd5-wayland-aarch64-unknown-linux-gnu-1.20.0-dev/include -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -Wextra -Werror -std=c11 -O0 -Wno-unused-parameter -Wno-unused-result -Wundef -Wvla '-DSWAYBG_VERSION="1.1.1"' -DHAVE_GDK_PIXBUF=1 -fPIC -MD -MQ libclient_protos.a.p/meson-generated_xdg-shell-protocol.c.o -MF libclient_protos.a.p/meson-generated_xdg-shell-protocol.c.o.d -o libclient_protos.a.p/meson-generated_xdg-shell-protocol.c.o -c libclient_protos.a.p/xdg-shell-protocol.c
In file included from /nix/store/90w1xc901w88aa4mwg7ihlrfljv26bz3-aarch64-unknown-linux-gnu-stage-final-gcc-debug-9.3.0/aarch64-unknown-linux-gnu/sys-include/bits/libc-header-start.h:33,
                 from /nix/store/90w1xc901w88aa4mwg7ihlrfljv26bz3-aarch64-unknown-linux-gnu-stage-final-gcc-debug-9.3.0/aarch64-unknown-linux-gnu/sys-include/stdlib.h:25,
                 from libclient_protos.a.p/xdg-shell-protocol.c:31:
/nix/store/90w1xc901w88aa4mwg7ihlrfljv26bz3-aarch64-unknown-linux-gnu-stage-final-gcc-debug-9.3.0/aarch64-unknown-linux-gnu/sys-include/features.h:412:4: error: #warning _FORTIFY_SOURCE requires compiling with optimization (-O) [-Werror=cpp]
  412 | #  warning _FORTIFY_SOURCE requires compiling with optimization (-O)
      |    ^~~~~~~
cc1: all warnings being treated as errors
ninja: build stopped: subcommand failed.
```
swaylock (cross)
```
[1/35] Generating 'libclient_protos.a.p/xdg-shell-protocol.c'.
[2/35] Generating 'libclient_protos.a.p/xdg-output-unstable-v1-protocol.c'.
[3/35] Generating 'libclient_protos.a.p/ext-session-lock-v1-protocol.c'.
[4/35] Generating 'libclient_protos.a.p/wlr-layer-shell-unstable-v1-protocol.c'.
[5/35] Generating 'libclient_protos.a.p/wlr-input-inhibitor-unstable-v1-protocol.c'.
[6/35] Generating 'libclient_protos.a.p/xdg-shell-client-protocol.h'.
[7/35] Generating 'libclient_protos.a.p/xdg-output-unstable-v1-client-protocol.h'.
[8/35] Generating 'libclient_protos.a.p/ext-session-lock-v1-client-protocol.h'.
[9/35] Generating 'libclient_protos.a.p/wlr-layer-shell-unstable-v1-client-protocol.h'.
[10/35] Generating 'libclient_protos.a.p/wlr-input-inhibitor-unstable-v1-client-protocol.h'.
[11/35] Compiling C object libclient_protos.a.p/meson-generated_xdg-shell-protocol.c.o
FAILED: libclient_protos.a.p/meson-generated_xdg-shell-protocol.c.o 
aarch64-unknown-linux-gnu-gcc -Ilibclient_protos.a.p -I. -I.. -I/nix/store/ql0l7d5vp6fsz8rdmhjgxxdll03cdyd5-wayland-aarch64-unknown-linux-gnu-1.20.0-dev/include -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -Wextra -Werror -std=c11 -O0 -Wno-unused-parameter -Wno-unused-result -Wundef -Wvla '-DSYSCONFDIR="//nix/store/1rjw97kqqlxyga4yrjlz7dr2q7ksl6da-swaylock-aarch64-unknown-linux-gnu-1.6/etc"' '-DSWAYLOCK_VERSION="1.6"' -fPIC -MD -MQ libclient_protos.a.p/meson-generated_xdg-shell-protocol.c.o -MF libclient_protos.a.p/meson-generated_xdg-shell-protocol.c.o.d -o libclient_protos.a.p/meson-generated_xdg-shell-protocol.c.o -c libclient_protos.a.p/xdg-shell-protocol.c
In file included from /nix/store/90w1xc901w88aa4mwg7ihlrfljv26bz3-aarch64-unknown-linux-gnu-stage-final-gcc-debug-9.3.0/aarch64-unknown-linux-gnu/sys-include/bits/libc-header-start.h:33,
                 from /nix/store/90w1xc901w88aa4mwg7ihlrfljv26bz3-aarch64-unknown-linux-gnu-stage-final-gcc-debug-9.3.0/aarch64-unknown-linux-gnu/sys-include/stdlib.h:25,
                 from libclient_protos.a.p/xdg-shell-protocol.c:31:
/nix/store/90w1xc901w88aa4mwg7ihlrfljv26bz3-aarch64-unknown-linux-gnu-stage-final-gcc-debug-9.3.0/aarch64-unknown-linux-gnu/sys-include/features.h:412:4: error: #warning _FORTIFY_SOURCE requires compiling with optimization (-O) [-Werror=cpp]
  412 | #  warning _FORTIFY_SOURCE requires compiling with optimization (-O)
      |    ^~~~~~~
cc1: all warnings being treated as errors
ninja: build stopped: subcommand failed.
```
Cannot definitely tell that this will be the same on this branch, but that's what I see. Mainly seems to revolve around that optimization flag together with _FORTIFY_SOURCE.

Note that I'm mainly cross-compiling, so I give it a good chance native will see some of the same issues.
