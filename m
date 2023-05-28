From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ffmpeg-full build fails with enableLto
Date: Sun, 28 May 2023 14:59:07 +0000
Message-ID: <139168.c1566167061@nixpkgs.nixlore.dev>
In-Reply-To: <139168@nixpkgs.nixlore.dev>
References: <139168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139168#issuecomment-1566167061
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the exact error:
```
/nix/store/22p5nv7fbxhm06mfkwwnibv1nsz06x4b-binutils-2.40/bin/ld: /build/ccP1uzrs.ltrans0.ltrans.o: in function `main':
<artificial>:(.text.startup+0xbe): undefined reference to `ff_draw_init'
/nix/store/22p5nv7fbxhm06mfkwwnibv1nsz06x4b-binutils-2.40/bin/ld: <artificial>:(.text.startup+0xe7): undefined reference to `ff_draw_color'
collect2: error: ld returned 1 exit status
make: *** [ffbuild/library.mak:118: libavfilter/tests/drawutils] Error 1
make: *** Waiting for unfinished jobs....
/nix/store/22p5nv7fbxhm06mfkwwnibv1nsz06x4b-binutils-2.40/bin/ld: /build/cc1sFvXD.ltrans0.ltrans.o: in function `print_formats_internal':
<artificial>:(.text+0x8a): undefined reference to `avfilter_pad_get_name'
/nix/store/22p5nv7fbxhm06mfkwwnibv1nsz06x4b-binutils-2.40/bin/ld: /build/cc1sFvXD.ltrans0.ltrans.o: in function `main':
<artificial>:(.text.startup+0x45): undefined reference to `avfilter_graph_alloc'
/nix/store/22p5nv7fbxhm06mfkwwnibv1nsz06x4b-binutils-2.40/bin/ld: <artificial>:(.text.startup+0x5a): undefined reference to `avfilter_get_by_name'
/nix/store/22p5nv7fbxhm06mfkwwnibv1nsz06x4b-binutils-2.40/bin/ld: <artificial>:(.text.startup+0x7f): undefined reference to `avfilter_graph_alloc_filter'
/nix/store/22p5nv7fbxhm06mfkwwnibv1nsz06x4b-binutils-2.40/bin/ld: <artificial>:(.text.startup+0x96): undefined reference to `avfilter_init_str'
/nix/store/22p5nv7fbxhm06mfkwwnibv1nsz06x4b-binutils-2.40/bin/ld: <artificial>:(.text.startup+0xce): undefined reference to `avfilter_pad_get_type'
/nix/store/22p5nv7fbxhm06mfkwwnibv1nsz06x4b-binutils-2.40/bin/ld: <artificial>:(.text.startup+0x116): undefined reference to `avfilter_pad_get_type'
/nix/store/22p5nv7fbxhm06mfkwwnibv1nsz06x4b-binutils-2.40/bin/ld: <artificial>:(.text.startup+0x184): undefined reference to `avfilter_free'
/nix/store/22p5nv7fbxhm06mfkwwnibv1nsz06x4b-binutils-2.40/bin/ld: <artificial>:(.text.startup+0x18c): undefined reference to `avfilter_graph_free'
/nix/store/22p5nv7fbxhm06mfkwwnibv1nsz06x4b-binutils-2.40/bin/ld: <artificial>:(.text.startup+0x1ea): undefined reference to `ff_default_query_formats'
collect2: error: ld returned 1 exit status
make: *** [ffbuild/library.mak:118: libavfilter/tests/filtfmts] Error 1
/nix/store/22p5nv7fbxhm06mfkwwnibv1nsz06x4b-binutils-2.40/bin/ld: /build/ccA40MXL.ltrans0.ltrans.o: in function `test':
<artificial>:(.text+0x133): undefined reference to `ff_dnn_execute_layer_dense'
collect2: error: ld returned 1 exit status
make: *** [ffbuild/library.mak:118: libavfilter/tests/dnn-layer-dense] Error 1
/nix/store/22p5nv7fbxhm06mfkwwnibv1nsz06x4b-binutils-2.40/bin/ld: /build/ccPC7grU.ltrans0.ltrans.o: in function `test_with_same':
<artificial>:(.text+0xbd): undefined reference to `ff_dnn_execute_layer_avg_pool'
/nix/store/22p5nv7fbxhm06mfkwwnibv1nsz06x4b-binutils-2.40/bin/ld: /build/ccPC7grU.ltrans0.ltrans.o: in function `test_with_valid':
<artificial>:(.text+0x40c): undefined reference to `ff_dnn_execute_layer_avg_pool'
collect2: error: ld returned 1 exit status
make: *** [ffbuild/library.mak:118: libavfilter/tests/dnn-layer-avgpool] Error 1
/nix/store/22p5nv7fbxhm06mfkwwnibv1nsz06x4b-binutils-2.40/bin/ld: /build/ccgt59yU.ltrans0.ltrans.o: in function `test':
<artificial>:(.text+0x404): undefined reference to `ff_dnn_execute_layer_depth2space'
collect2: error: ld returned 1 exit status
make: *** [ffbuild/library.mak:118: libavfilter/tests/dnn-layer-depth2space] Error 1
/nix/store/22p5nv7fbxhm06mfkwwnibv1nsz06x4b-binutils-2.40/bin/ld: /build/ccPOJdEj.ltrans0.ltrans.o: in function `test':
<artificial>:(.text+0xd2): undefined reference to `ff_dnn_execute_layer_math_unary'
/nix/store/22p5nv7fbxhm06mfkwwnibv1nsz06x4b-binutils-2.40/bin/ld: /build/ccHvYR2G.ltrans0.ltrans.o: in function `test_with_same_dilate':
<artificial>:(.text+0x4ee): undefined reference to `ff_dnn_execute_layer_conv2d'
/nix/store/22p5nv7fbxhm06mfkwwnibv1nsz06x4b-binutils-2.40/bin/ld: /build/ccHvYR2G.ltrans0.ltrans.o: in function `test_with_valid':
<artificial>:(.text+0x957): undefined reference to `ff_dnn_execute_layer_conv2d'
collect2: error: ld returned 1 exit status
make: *** [ffbuild/library.mak:118: libavfilter/tests/dnn-layer-mathunary] Error 1
collect2: error: ld returned 1 exit status
make: *** [ffbuild/library.mak:118: libavfilter/tests/dnn-layer-conv2d] Error 1
/nix/store/22p5nv7fbxhm06mfkwwnibv1nsz06x4b-binutils-2.40/bin/ld: /build/ccFVOlki.ltrans0.ltrans.o: in function `test':
<artificial>:(.text+0xa4): undefined reference to `ff_dnn_execute_layer_maximum'
collect2: error: ld returned 1 exit status
make: *** [ffbuild/library.mak:118: libavfilter/tests/dnn-layer-maximum] Error 1
/nix/store/22p5nv7fbxhm06mfkwwnibv1nsz06x4b-binutils-2.40/bin/ld: /build/ccnzhgxD.ltrans0.ltrans.o: in function `test_no_broadcast':
<artificial>:(.text+0xfd): undefined reference to `ff_dnn_execute_layer_math_binary'
/nix/store/22p5nv7fbxhm06mfkwwnibv1nsz06x4b-binutils-2.40/bin/ld: /build/ccnzhgxD.ltrans0.ltrans.o: in function `test_broadcast_input0':
<artificial>:(.text+0x64a): undefined reference to `ff_dnn_execute_layer_math_binary'
/nix/store/22p5nv7fbxhm06mfkwwnibv1nsz06x4b-binutils-2.40/bin/ld: /build/ccnzhgxD.ltrans0.ltrans.o: in function `test_broadcast_input1':
<artificial>:(.text+0xdba): undefined reference to `ff_dnn_execute_layer_math_binary'
collect2: error: ld returned 1 exit status
make: *** [ffbuild/library.mak:118: libavfilter/tests/dnn-layer-mathbinary] Error 1
/nix/store/22p5nv7fbxhm06mfkwwnibv1nsz06x4b-binutils-2.40/bin/ld: /build/ccqWGwsc.ltrans0.ltrans.o: in function `main':
<artificial>:(.text.startup+0xb9): undefined reference to `ff_nlmeans_init_x86'
collect2: error: ld returned 1 exit status
make: *** [ffbuild/library.mak:118: libavfilter/tests/integral] Error 1
/nix/store/22p5nv7fbxhm06mfkwwnibv1nsz06x4b-binutils-2.40/bin/ld: /build/ccnRb5wm.ltrans0.ltrans.o: in function `test_with_mode_symmetric':
<artificial>:(.text+0x267): undefined reference to `ff_dnn_execute_layer_pad'
/nix/store/22p5nv7fbxhm06mfkwwnibv1nsz06x4b-binutils-2.40/bin/ld: /build/ccnRb5wm.ltrans0.ltrans.o: in function `test_with_mode_reflect':
<artificial>:(.text+0x511): undefined reference to `ff_dnn_execute_layer_pad'
/nix/store/22p5nv7fbxhm06mfkwwnibv1nsz06x4b-binutils-2.40/bin/ld: /build/ccnRb5wm.ltrans0.ltrans.o: in function `test_with_mode_constant':
<artificial>:(.text+0x78e): undefined reference to `ff_dnn_execute_layer_pad'
collect2: error: ld returned 1 exit status
make: *** [ffbuild/library.mak:118: libavfilter/tests/dnn-layer-pad] Error 1
```
Since it doesn't work and, judging by this issue, hasn't for a while, let's just remove that flag.
