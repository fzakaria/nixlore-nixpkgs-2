From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium{Beta,Dev}: Fix the configuration phase
Date: Tue, 25 Oct 2022 20:57:49 +0000
Message-ID: <197779.c1291134598@nixpkgs.nixlore.dev>
In-Reply-To: <197779@nixpkgs.nixlore.dev>
References: <197779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197779#issuecomment-1291134598
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build phase is still failing -> https://github.com/NixOS/nixpkgs/pull/197791

https://logs.nix.ci/?key=nixos/nixpkgs.197779&attempt_id=949cf8b2-9f9f-4943-84b9-0abb7095deaf:
```
building
ninja: Entering directory `out/Release'
[1920/1920] LINK ./mksnapshot.stampstampassembler.o[K[Kator.oK[Korm_v8.oK[K[K)fault)
ninja: Entering directory `out/Release'
[3/3] LINK ./chrome_sandboxome_sandbox/sandbox.o_linux.o
ninja: Entering directory `out/Release'
[6046/52018] CC obj/third_party/fontconfig/fontconfig/fcxml.om.o[Ki18n/devtools_entrypoint-bundle-copy.stamptrypoint-device_mode_emulation_frame-bundle(//build/toolchain/linux/unbundle:default)[Kesources/optimization_guide_internals.mojom-webui.js
../../third_party/fontconfig/src/src/fcxml.c:3609:6: warning: ignoring return value of function declared with 'warn_unused_result' attribute [-Wunused-result]
            strerror_r (errno_, ebuf, BUFSIZ);
            ^~~~~~~~~~  ~~~~~~~~~~~~~~~~~~~~
1 warning generated.
[50053/52018] LINK ./v8_context_snapshot_generatorrer.arenderer.amp.ainterstitial_page_controller.a[Koolchain/linux/unbundle:default)efault)Kundle:default)nt_videoframe.oK[Ksbui.jswebui.js
FAILED: v8_context_snapshot_generator 
python3 "../../build/toolchain/gcc_link_wrapper.py" --output="./v8_context_snapshot_generator" -- clang++ -fuse-ld=lld -Wl,--fatal-warnings -Wl,--build-id=sha1 -fPIC -Wl,-z,noexecstack -Wl,-z,relro -Wl,-z,now -Wl,--icf=all -Wl,--color-diagnostics -Wl,-mllvm,-instcombine-lower-dbg-declare=0 -flto=thin -Wl,--thinlto-jobs=all -Wl,--thinlto-cache-dir=thinlto-cache -Wl,--thinlto-cache-policy=cache_size=10\%:cache_size_bytes=40g:cache_size_files=100000 -Wl,-mllvm,-import-instr-limit=30 -fwhole-program-vtables -Wl,--no-call-graph-profile-sort -m64 -no-canonical-prefixes -Wl,-O2 -Wl,--gc-sections -rdynamic -Wl,-z,defs -Wl,--as-needed -nostdlib++ -Wl,--lto-O0 -fsanitize=cfi-vcall -fsanitize=cfi-icall -pie -Wl,--disable-new-dtags -Wl,--icf=none -L/nix/store/52c73s4b53szj1wf9ai43ignvgnq8scz-glib-2.74.0/lib -L/nix/store/x0s2qscb27z3l2jqhg9sy5w65iy431rz-nspr-4.35/lib -L/nix/store/4jhl1spbqnmvyil5w53p7w08a0z8z2py-nss-3.79.1/lib64 -L/nix/store/j799nff12ssm1wqrimj06vr8ivfa69mc-libpng-1.6.37/lib -L/nix/store/91cri48yw4ca4bq46i1p5fa440nv0hyr-zlib-1.2.12/lib -L/nix/store/6ajgxfy7hph89f0sk8pyd750illnydzx-libxslt-1.1.37/lib -L/nix/store/sc1mw3b0g9vv9z7hvl8p0qsvsf35fwkf-libxml2-2.10.2/lib -L/nix/store/vd8n3fz0b4szj7ldg8845wilw183wiq3-libwebp-1.2.4/lib -L/nix/store/28zmzr2zvaahaclizkn5dwzxk63m6815-mesa-22.2.1/lib -L/nix/store/5zrxd8pn7a08jl6gix91apr9dky2382v-libglvnd-1.5.0/lib -L/nix/store/0lx6z87br0ajy3fypf2921qy7bcz9p8p-libdrm-2.4.113/lib -L/nix/store/3hlyw1m3hkj5psqvi9mxwsp8wxiby0kq-libxkbcommon-1.4.1/lib -L/nix/store/a3rjrdmvjrcfps3yw4agghv6zy39bvmx-wayland-1.21.0/lib -L/nix/store/3iqybwjdplj9p4ark1shji7dgmvny0h9-dbus-1.14.4-lib/lib -L/nix/store/q1s3dnrnfslqdfigzvk1sjsm6ng1slgh-cairo-1.16.0/lib -L/nix/store/9m0r45p5l7sdg1xm5lfzl18fmj51mlp0-pango-1.50.11/lib -L/nix/store/g7z978dndmlw2ivrdz24bjph8j2k8xlh-harfbuzz-5.2.0/lib -L/nix/store/ydq4g7b6hnazr3lmj3zlxyvxi1vil07z-at-spi2-core-2.46.0/lib -L/nix/store/vx6hzidcflkyayvx5gvdzfh35041a2sf-libpulseaudio-16.1/lib -o "./v8_context_snapshot_generator" -Wl,--start-group @"./v8_context_snapshot_generator.rsp"  -Wl,--end-group  -ldl -lpthread -lrt -lgmodule-2.0 -lgobject-2.0 -lgthread-2.0 -lglib-2.0 -lsmime3 -lnss3 -lnssutil3 -lplds4 -lplc4 -lnspr4 -latomic -lresolv -lgio-2.0 -ljpeg -lpng16 -lz -lxslt -lxml2 -lwebpdemux -lwebpmux -lwebp -lexpat -luuid -lm -lX11 -lXcomposite -lXdamage -lXext -lXfixes -lXrender -lXrandr -lXtst -lgbm -lEGL -ldrm -lxcb -lxkbcommon -lwayland-client -ldbus-1 -lpangocairo-1.0 -lpango-1.0 -lharfbuzz -lcairo -l:libffi_pic.a -latk-1.0 -latk-bridge-2.0 -lasound -lpulse -lwayland-egl -lXi -lpci -latspi
ld.lld: error: unable to find library -l:libffi_pic.a
clang++: error: linker command failed with exit code 1 (use -v to see invocation)
[50054/52018] ACTION //third_party/devtools-frontend/src:compress(//build/toolchain/linux/unbundle:default)
ninja: build stopped: subcommand failed.
error: builder for '/nix/store/i1ik04qi7ni3zqdchjrdg252vjmbki0s-chromium-unwrapped-107.0.5304.62.drv' failed with exit code 1;
       last 10 log lines:
       >             strerror_r (errno_, ebuf, BUFSIZ);
       >             ^~~~~~~~~~  ~~~~~~~~~~~~~~~~~~~~
       > 1 warning generated.
       > [50053/52018] LINK ./v8_context_snapshot_generatorrer.arenderer.amp.ainterstitial_page_controller.a[Koolchain/linux/unbundle:default)efault)Kundle:default)nt_videoframe.oK[Ksbui.jswebui.js
       > FAILED: v8_context_snapshot_generator
       > python3 "../../build/toolchain/gcc_link_wrapper.py" --output="./v8_context_snapshot_generator" -- clang++ -fuse-ld=lld -Wl,--fatal-warnings -Wl,--build-id=sha1 -fPIC -Wl,-z,noexecstack -Wl,-z,relro -Wl,-z,now -Wl,--icf=all -Wl,--color-diagnostics -Wl,-mllvm,-instcombine-lower-dbg-declare=0 -flto=thin -Wl,--thinlto-jobs=all -Wl,--thinlto-cache-dir=thinlto-cache -Wl,--thinlto-cache-policy=cache_size=10\%:cache_size_bytes=40g:cache_size_files=100000 -Wl,-mllvm,-import-instr-limit=30 -fwhole-program-vtables -Wl,--no-call-graph-profile-sort -m64 -no-canonical-prefixes -Wl,-O2 -Wl,--gc-sections -rdynamic -Wl,-z,defs -Wl,--as-needed -nostdlib++ -Wl,--lto-O0 -fsanitize=cfi-vcall -fsanitize=cfi-icall -pie -Wl,--disable-new-dtags -Wl,--icf=none -L/nix/store/52c73s4b53szj1wf9ai43ignvgnq8scz-glib-2.74.0/lib -L/nix/store/x0s2qscb27z3l2jqhg9sy5w65iy431rz-nspr-4.35/lib -L/nix/store/4jhl1spbqnmvyil5w53p7w08a0z8z2py-nss-3.79.1/lib64 -L/nix/store/j799nff12ssm1wqrimj06vr8ivfa69mc-libpng-1.6.37/lib -L/nix/store/91cri48yw4ca4bq46i1p5fa440nv0hyr-zlib-1.2.12/lib -L/nix/store/6ajgxfy7hph89f0sk8pyd750illnydzx-libxslt-1.1.37/lib -L/nix/store/sc1mw3b0g9vv9z7hvl8p0qsvsf35fwkf-libxml2-2.10.2/lib -L/nix/store/vd8n3fz0b4szj7ldg8845wilw183wiq3-libwebp-1.2.4/lib -L/nix/store/28zmzr2zvaahaclizkn5dwzxk63m6815-mesa-22.2.1/lib -L/nix/store/5zrxd8pn7a08jl6gix91apr9dky2382v-libglvnd-1.5.0/lib -L/nix/store/0lx6z87br0ajy3fypf2921qy7bcz9p8p-libdrm-2.4.113/lib -L/nix/store/3hlyw1m3hkj5psqvi9mxwsp8wxiby0kq-libxkbcommon-1.4.1/lib -L/nix/store/a3rjrdmvjrcfps3yw4agghv6zy39bvmx-wayland-1.21.0/lib -L/nix/store/3iqybwjdplj9p4ark1shji7dgmvny0h9-dbus-1.14.4-lib/lib -L/nix/store/q1s3dnrnfslqdfigzvk1sjsm6ng1slgh-cairo-1.16.0/lib -L/nix/store/9m0r45p5l7sdg1xm5lfzl18fmj51mlp0-pango-1.50.11/lib -L/nix/store/g7z978dndmlw2ivrdz24bjph8j2k8xlh-harfbuzz-5.2.0/lib -L/nix/store/ydq4g7b6hnazr3lmj3zlxyvxi1vil07z-at-spi2-core-2.46.0/lib -L/nix/store/vx6hzidcflkyayvx5gvdzfh35041a2sf-libpulseaudio-16.1/lib -o "./v8_context_snapshot_generator" -Wl,--start-group @"./v8_context_snapshot_generator.rsp"  -Wl,--end-group  -ldl -lpthread -lrt -lgmodule-2.0 -lgobject-2.0 -lgthread-2.0 -lglib-2.0 -lsmime3 -lnss3 -lnssutil3 -lplds4 -lplc4 -lnspr4 -latomic -lresolv -lgio-2.0 -ljpeg -lpng16 -lz -lxslt -lxml2 -lwebpdemux -lwebpmux -lwebp -lexpat -luuid -lm -lX11 -lXcomposite -lXdamage -lXext -lXfixes -lXrender -lXrandr -lXtst -lgbm -lEGL -ldrm -lxcb -lxkbcommon -lwayland-client -ldbus-1 -lpangocairo-1.0 -lpango-1.0 -lharfbuzz -lcairo -l:libffi_pic.a -latk-1.0 -latk-bridge-2.0 -lasound -lpulse -lwayland-egl -lXi -lpci -latspi
       > ld.lld: error: unable to find library -l:libffi_pic.a
       > clang++: error: linker command failed with exit code 1 (use -v to see invocation)
       > [50054/52018] ACTION //third_party/devtools-frontend/src:compress(//build/toolchain/linux/unbundle:default)
       > ninja: build stopped: subcommand failed.
       For full logs, run 'nix log /nix/store/i1ik04qi7ni3zqdchjrdg252vjmbki0s-chromium-unwrapped-107.0.5304.62.drv'.
error: 1 dependencies of derivation '/nix/store/ljmqlygdqyfqyry887ya1i5s487mirn0-chromium-beta-107.0.5304.62.drv' failed to build
```
