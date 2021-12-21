From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] freeimage: unstable-2020-07-04 -> unstable-2021-11-01
Date: Tue, 21 Dec 2021 20:36:08 +0000
Message-ID: <151592.c999077747@nixpkgs.nixlore.dev>
In-Reply-To: <151592@nixpkgs.nixlore.dev>
References: <151592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151592#issuecomment-999077747
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On macos 10.15:

```
builder for '/nix/store/4nvm2qiir0k6qbvym04vvayj7m8rz0fa-gegl-0.4.32.drv' failed with exit code 1; last 10 log lines:
  clang-7: warning: -lm: 'linker' input unused [-Wunused-command-line-argument]
  [432/735] Compiling C object operations/external/raw-load.dylib.p/raw-load.c.o
  FAILED: operations/external/raw-load.dylib.p/raw-load.c.o 
  clang -Ioperations/external/raw-load.dylib.p -Ioperations/external -I../operations/external -I. -I.. -Igegl -I../gegl -Igegl/buffer -I../gegl/buffer -Igegl/graph -I../gegl/graph -Igegl/module -I../gegl/module -Igegl/opencl -I../gegl/opencl -Igegl/operation -I../gegl/operation -Igegl/process -I../gegl/process -Igegl/property-types -I../gegl/property-types -Igegl/ctx -I../gegl/ctx -I/nix/store/kmpqkci0mkssppcy3v4fx9kyqszk4mym-babl-0.1.88-dev/include/babl-0.1 -I/nix/store/yj922jnfm4p4mhx645slls316653bhis-glib-2.70.1-dev/include -I/nix/store/yj922jnfm4p4mhx645slls316653bhis-glib-2.70.1-dev/include/glib-2.0 -I/nix/store/gwism9abmrb9sxx74md6d5k3769ya1hb-glib-2.70.1/lib/glib-2.0/include -I/nix/store/yj922jnfm4p4mhx645slls316653bhis-glib-2.70.1-dev/include/gio-unix-2.0 -I/nix/store/hrhmj48qyka7fxb1zy3ryfikkvgrwsag-lcms2-2.12-dev/include -I/nix/store/0mmliqcljpvjalrdkzv2zjx38nfkiyqy-libraw-unstable-2021-12-03-dev/include/libraw -I/nix/store/0mmliqcljpvjalrdkzv2zjx38nfkiyqy-libraw-unstable-2021-12-03-dev/include -Xclang -fcolor-diagnostics -pipe -Wall -Winvalid-pch -std=gnu11 -MD -MQ operations/external/raw-load.dylib.p/raw-load.c.o -MF operations/external/raw-load.dylib.p/raw-load.c.o.d -o operations/external/raw-load.dylib.p/raw-load.c.o -c ../operations/external/raw-load.c
  clang-7: warning: -lm: 'linker' input unused [-Wunused-command-line-argument]
  ../operations/external/raw-load.c:117:29: error: no member named 'shot_select' in 'libraw_output_params_t'
            p->LibRaw->params.shot_select = o->image_num;
            ~~~~~~~~~~~~~~~~~ ^
  1 error generated.
  ninja: build stopped: subcommand failed.
```

Edit: similar on nixos x86_64:

```
builder for '/nix/store/2v6vx8lglksfk5gc311hf4w5q472yfx6-gegl-0.4.32.drv' failed with exit code 1; last 10 log lines:
        |                      ~~~~~~~~~~~~~~~^~~~
  [435/735] Compiling C object operations/external/raw-load.so.p/raw-load.c.o[Kn-cblas.c.o[KK
  FAILED: operations/external/raw-load.so.p/raw-load.c.o 
  gcc -Ioperations/external/raw-load.so.p -Ioperations/external -I../operations/external -I. -I.. -Igegl -I../gegl -Igegl/buffer -I../gegl/buffer -Igegl/graph -I../gegl/graph -Igegl/module -I../gegl/module -Igegl/opencl -I../gegl/opencl -Igegl/operation -I../gegl/operation -Igegl/process -I../gegl/process -Igegl/property-types -I../gegl/property-types -Igegl/ctx -I../gegl/ctx -I/nix/store/vacwi3viwrxjd2gdwa6j7nnl4fl1zmcq-babl-0.1.88-dev/include/babl-0.1 -I/nix/store/xx643xl761fryig8f2pljhhnhdn27k4p-glib-2.70.1-dev/include -I/nix/store/xx643xl761fryig8f2pljhhnhdn27k4p-glib-2.70.1-dev/include/glib-2.0 -I/nix/store/ldibnigsg44q3wp6v8ikn8kq08lf675c-glib-2.70.1/lib/glib-2.0/include -I/nix/store/xx643xl761fryig8f2pljhhnhdn27k4p-glib-2.70.1-dev/include/gio-unix-2.0 -I/nix/store/k06v85xxx5y6g2k2v71vqgvnim0bidyj-lcms2-2.12-dev/include -I/nix/store/yffrxs9fzwrbbmbhf4mc6l1z9wfspvsb-libraw-unstable-2021-12-03-dev/include/libraw -I/nix/store/yffrxs9fzwrbbmbhf4mc6l1z9wfspvsb-libraw-unstable-2021-12-03-dev/include -fdiagnostics-color=always -pipe -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -std=gnu11 -DHAVE_CONFIG_H -Winit-self -Wmissing-declarations -Wpointer-arith -Wno-deprecated-declarations -Wmissing-prototypes -Wold-style-definition -fPIC -MD -MQ operations/external/raw-load.so.p/raw-load.c.o -MF operations/external/raw-load.so.p/raw-load.c.o.d -o operations/external/raw-load.so.p/raw-load.c.o -c ../operations/external/raw-load.c
  ../operations/external/raw-load.c: In function 'prepare':
  ../operations/external/raw-load.c:117:28: error: 'libraw_output_params_t' has no member named 'shot_select'
    117 |           p->LibRaw->params.shot_select = o->image_num;
        |                            ^
  [442/735] Compiling C++ object operations/external/exr-load.so.p/exr-load.cpp.oc.oe.c.o
  ninja: build stopped: subcommand failed.
```
