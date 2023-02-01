From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium maintenance
Date: Wed, 01 Feb 2023 18:22:23 +0000
Message-ID: <213862.c1412519998@nixpkgs.nixlore.dev>
In-Reply-To: <213862@nixpkgs.nixlore.dev>
References: <213862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213862#issuecomment-1412519998
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Next issue (expected / we already got this in the past when building with the bundled wayland):
```
building
ninja: Entering directory `out/Release'
[1950/1950] LINK ./mksnapshot.stampmksnapshot.stamptamp.stamporm_v8.oK[K[K)fault)
ninja: Entering directory `out/Release'
[3/3] LINK ./chrome_sandboxome_sandbox/sandbox.o_linux.o
ninja: Entering directory `out/Release'
[9956/52365] CC obj/third_party/fontconfig/fontconfig/fcxml.ooKK.oin/linux/unbundle:default)bundle:default)linux/unbundle:default)ault)lt)Kle:default)efault)[Kult)undle:default)imization_guide_internals.mojom-webui.js
../../third_party/fontconfig/src/src/fcxml.c:3609:6: warning: ignoring return value of function declared with 'warn_unused_result' attribute [-Wunused-result]
            strerror_r (errno_, ebuf, BUFSIZ);
            ^~~~~~~~~~  ~~~~~~~~~~~~~~~~~~~~
1 warning generated.
[17177/52365] CXX obj/third_party/dawn/src/dawn/native/sources/ShaderModule.o[K[K.o[K.otrinary-minmax.stampoolchain/linux/unbundle:default)default)ault)
../../third_party/dawn/src/dawn/native/ShaderModule.cpp:532:21: warning: unused variable 'id2Scalar' [-Wunused-variable]
        const auto& id2Scalar = inspector->GetOverrideDefaultValues();
                    ^
1 warning generated.
[18132/52365] SOLINK ./libvk_swiftshader.sor/src/WSI/WSI.stampfaceKHR.otiopus/audio_encoder_multi_channel_opus.oautogen.ootocol.odle:default)
FAILED: libvk_swiftshader.so libvk_swiftshader.so.TOC
python3 "../../build/toolchain/gcc_solink_wrapper.py" --readelf="readelf" --nm="nm"  --sofile="./libvk_swiftshader.so" --tocfile="./libvk_swiftshader.so.TOC" --output="./libvk_swiftshader.so" -- clang++ -shared -Wl,-soname="libvk_swiftshader.so" -Wl,-Bsymbolic -Wl,--version-script=../../third_party/swiftshader/src/Vulkan/vk_swiftshader.lds -fuse-ld=lld -Wl,--fatal-warnings -Wl,--build-id=sha1 -fPIC -Wl,-z,noexecstack -Wl,-z,relro -Wl,-z,now -Wl,--icf=all -Wl,--color-diagnostics -Wl,-mllvm,-instcombine-lower-dbg-declare=0 -flto=thin -Wl,--thinlto-jobs=all -Wl,--thinlto-cache-dir=thinlto-cache -Wl,--thinlto-cache-policy=cache_size=10\%:cache_size_bytes=40g:cache_size_files=100000 -Wl,-mllvm,-import-instr-limit=30 -fwhole-program-vtables -Wl,--undefined-version -Wl,--no-call-graph-profile-sort -m64 -no-canonical-prefixes -Wl,-O2 -Wl,--gc-sections -rdynamic -Wl,-z,defs -Wl,--as-needed -nostdlib++ -Wl,--lto-O0 -fsanitize=cfi-vcall -fsanitize=cfi-icall -o "./libvk_swiftshader.so" @"./libvk_swiftshader.so.rsp"
ld.lld: error: unable to find library -l:libffi_pic.a
clang++: error: linker command failed with exit code 1 (use -v to see invocation)
[18135/52365] CXX obj/third_party/webrtc/api/crypto/options/crypto_options.oltiopus/audio_encoder_multi_channel_opus.o
ninja: build stopped: subcommand failed.
error: builder for '/nix/store/5rccszwvkdxvxc63ry8xba8wn6ambh1p-chromium-unwrapped-110.0.5481.52.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/innzdg1hhqaxjakialpbsdxmmya1ha3h-chromium-beta-110.0.5481.52.drv' failed to build
```
